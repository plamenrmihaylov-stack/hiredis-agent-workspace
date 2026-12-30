import csv,statistics as st
from pathlib import Path
d=Path('experiments/EXP-HC-01')
values={};check={}
for mode in ['aa','pairs']:
    if not (d/(mode+'.csv')).exists():break
    for r in csv.DictReader((d/(mode+'.csv')).open()):
        name=r['row']
        if check.setdefault(name,r['checksum'])!=r['checksum']:raise ValueError('checksum mismatch')
        values.setdefault((mode,r['variant'],name),[]).append(1000*int(r['count'])/int(r['ns']))
if any(len(v)!=7 for v in values.values()):raise ValueError('incomplete')
ok=True
for name in ['GET','SET','MSET']:
    a=values['aa','base',name]
    floor=100*(max(a)-min(a))/st.median(a)
    print(f'{name} A/A {st.median(a):.3f} M/s floor {floor:.2f}%')
    if ('pairs','base',name) in values:
        b,c=[st.median(values['pairs',t,name]) for t in ('base','candidate')]
        diff=100*(c/b-1)
        print(f'  {b:.3f} -> {c:.3f} M/s {diff:+.2f}%')
        ok &= (diff>=2 and diff>floor if name=='MSET' else diff>=-1-floor)
if (d/'pairs.csv').exists(): print('Timing gate', 'PASS' if ok else 'REJECT')
