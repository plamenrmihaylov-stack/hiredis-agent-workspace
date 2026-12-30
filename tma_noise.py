"""Screen topdown-profiler Linux exports for bad windows and unusual slot shares."""
import argparse
from collections import defaultdict
import hashlib
import json
import math
from pathlib import Path
from statistics import median

ROOTS = ('Frontend_Bound', 'Bad_Speculation', 'Backend_Bound', 'Retiring')


def number(x):
    return type(x) in (int, float) and math.isfinite(x)


def analyze(doc, tolerance=1.0, minimum=2.0):
    if doc.get('format') != 'topdown-run' or doc.get('version') != 1:
        raise ValueError('expected topdown-run v1')
    if not all(number(x) and x >= 0 for x in (tolerance, minimum)):
        raise ValueError('invalid percentage-point thresholds')
    run = doc['run']
    result = dict(run_id=run['run_id'], producer=doc.get('producer'),
                  system_wide=run['system_wide'], tolerance_pp=tolerance,
                  minimum_jump_pp=minimum, errors=[], warnings=[], series=[])
    windows = defaultdict(dict)
    for s in doc['samples']:
        cpu, t = s.get('cpu'), s['timestamp']
        if not number(t) or (cpu is not None and type(cpu) is not int):
            raise ValueError('invalid CPU or timestamp')
        window = windows[cpu, t]
        name = s['metric_name']
        if name.split('.')[0] not in ROOTS:
            continue
        value = s['value']
        key = dict(cpu=cpu, timestamp=t, metric=name)
        if name in window:
            result['errors'].append(dict(**key, issue='duplicate'))
        if not number(value) or not 0 <= value <= 100 or s.get('unit','%').lower().strip() not in ('%', '% slots', '%slots'):
            result['errors'].append(dict(**key, issue='invalid percentage or unit'))
            continue
        if s.get('status'):
            result['warnings'].append(dict(**key, issue='inspect collector status marker'))
        window[name] = value
    if not windows:
        result['errors'].append(dict(issue='no samples'))
    series = defaultdict(list)
    for (cpu, t), row in windows.items():
        missing = sorted(set(ROOTS) - row.keys())
        if missing:
            result['errors'].append(dict(cpu=cpu, timestamp=t, missing=missing))
            continue
        total = sum(row[k] for k in ROOTS)
        if abs(total - 100) > tolerance:
            result['errors'].append(dict(cpu=cpu, timestamp=t, invalid_total=total))
        for name, value in row.items():
            series[cpu, name].append((t, value))
    result['windows'] = len(windows)
    if result['errors']:
        result['status'] = 'invalid'
        return result
    for (cpu, name), points in series.items():
        values = [v for _,v in points]
        center = median(values)
        mad = median(abs(x-center) for x in values)
        limit = max(minimum, 3 * 1.4826 * mad)
        spikes = [dict(timestamp=t, delta_pp=v-center) for t,v in sorted(points)
                  if len(values) >= 5 and abs(v-center) > limit]
        result['series'].append(dict(cpu=cpu, metric=name, count=len(values),
            median_percent=center, mad_pp=mad, range_pp=max(values)-min(values),
            flag_above_pp=limit, spikes=spikes))
        if len(values) < 5:
            result['warnings'].append(dict(cpu=cpu, metric=name, issue='fewer than five windows'))
    result['status'] = 'review' if result['warnings'] or any(s['spikes'] for s in result['series']) else 'ok'
    return result


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('export', type=Path)
    ap.add_argument('--total-tolerance', type=float, default=1.0)
    ap.add_argument('--minimum-jump', type=float, default=2.0)
    args = ap.parse_args()
    try:
        raw = args.export.read_bytes()
        report = analyze(json.loads(raw), args.total_tolerance, args.minimum_jump)
    except (OSError, ValueError, TypeError, KeyError, AttributeError) as e:
        ap.error(str(e))
    report['sha256'] = hashlib.sha256(raw).hexdigest()
    print(json.dumps(report, indent=2, allow_nan=False))
    return {'ok':0, 'review':1, 'invalid':2}[report['status']]


if __name__ == '__main__':
    raise SystemExit(main())
