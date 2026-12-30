"""Run with uv run --offline --no-project --with topdown-profiler==0.3.3 python pmu.py"""
import csv,datetime,hashlib,json,os,pathlib,shutil,subprocess,sys,uuid
from importlib.metadata import version
from topdown.collector.toplev import ToplevOptions,ToplevRunner
from topdown.collector.csv_parser import parse_output,sample_scope_labels
from topdown.transfer import validate_document
from tma_noise import analyze
P=pathlib.Path
def run():
    os.umask(0o077)
    os.sched_setaffinity(0,{4})
    subprocess.run(['bash','verify.sh'],check=True)
    assert version('topdown-profiler')=='0.3.3'
    d=P('experiments/EXP-HC-01')
    records=list(csv.DictReader((d/'pairs.csv').open()))
    for v in ['base','candidate']:
        sha=hashlib.sha256(P('build',v).read_bytes()).hexdigest()
        if {r['sha'] for r in records if r['variant']==v}!={sha}:sys.exit('Timed binary mismatch')
    now=lambda:datetime.datetime.now(datetime.timezone.utc)
    out=d/'hardware'/now().strftime('%Y%m%dT%H%M%SZ')
    out.mkdir(parents=True)
    print(out)
    cmd=['perf','stat','-x,','-C','4','-e','cycles:u,instructions:u','--','python3','-c','sum(range(1000000))']
    probe=subprocess.run(cmd,capture_output=True,text=True)
    (out/'probe.txt').write_text(probe.stderr)
    if probe.returncode or not list(P('/sys/bus/event_source/devices').glob('cpu*')):
        print('Hardware unavailable. Retain PARK.')
        return 3
    group=None
    for kind in ('core','atom'):
        mask=P('/sys/bus/event_source/devices/cpu_'+kind+'/cpus')
        if mask.exists():
            for part in mask.read_text().strip().split(','):
                nums=list(map(int,part.split('-')))
                if nums[0]<=4<=nums[-1]:group=kind
    if not group and not P('/sys/bus/event_source/devices/cpu').exists():sys.exit('Unknown CPU4 PMU')
    tool=shutil.which('toplev.py')
    if not tool:sys.exit('Missing pmu-tools toplev.py')
    opts=ToplevOptions(level=2,interval_ms=1000,cpu_type=group,extra_args=['-C','4'])
    prefix=ToplevRunner(tool,opts).build_command()
    if '-a' in prefix or prefix.count('-C')!=1 or prefix[prefix.index('-C')+1]!='4':sys.exit('Scope mismatch')
    for v in ['base','candidate']:
        binary='build/'+v
        expected=next(r['checksum'] for r in records if r['variant']==v and r['row']=='MSET')
        cmd=prefix+['--','taskset','-c','4','bash','-ec','for i in {1..240}; do "$1" 17; done','_',binary]
        start=now()
        result=subprocess.run(cmd,text=True,capture_output=True,timeout=240)
        end=now()
        (out/(v+'.csv')).write_text(result.stderr)
        lines=result.stdout.splitlines()
        if result.returncode or len(lines)!=240 or any(x.split(',')[-1]!=expected for x in lines):sys.exit('Check collector output')
        samples=parse_output(result.stderr)
        if not samples or any(x.cpu not in (4,None) or x.timestamp is None for x in samples):sys.exit('Invalid CPU or time')
        labels=sample_scope_labels(samples,group)
        labels.update(experiment='EXP-HC-01',variant=v,row='MSET',scope='cpu-wide',logical_cpu='4',binary=hashlib.sha256(P(binary).read_bytes()).hexdigest())
        doc=dict(format='topdown-run',version=1,producer=dict(name='topdown-profiler',version='0.3.3'),
            run=dict(run_id=str(uuid.uuid4()),process_name='hiredis',level=2,system_wide=True,started_at=start.isoformat(),ended_at=end.isoformat(),duration_seconds=(end-start).total_seconds(),labels=labels),
            samples=[{k:getattr(s,k) for k in ('timestamp','cpu','metric_name','value','unit','status')} for s in samples])
        validate_document(doc)
        (out/(v+'.json')).write_text(json.dumps(doc,allow_nan=False))
        report=analyze(doc)
        (out/(v+'-quality.json')).write_text(json.dumps(report,allow_nan=False))
        print(v,report['status'])
    print('Review quality and attribution before any verdict change.')
if __name__=='__main__':sys.exit(run())
