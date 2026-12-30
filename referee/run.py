import sys,subprocess as sp,statistics as st,csv,pathlib,os,hashlib
from pathlib import Path
os.sched_setaffinity(0,{4})
sp.run(['sha256sum','--quiet','-c','referee.sha256'],check=True)
d=Path('experiments/EXP-HC-01')
mode=sys.argv[1]
assert mode in ('aa','pairs')
tags=['base'] if mode=='aa' else ['base','candidate']
def sha(tag):
    return hashlib.sha256(Path('build/'+tag).read_bytes()).hexdigest()
for tag in tags: sp.run(['sha256sum','-c','build/'+tag+'.passed'],check=True)
if mode=='pairs':
    assert sha('base')!=sha('candidate')
    assert {r['sha'] for r in csv.DictReader((d/'aa.csv').open())}=={sha('base')}
rows={}
with (d/(mode+'.csv')).open('x') as f:
    w=csv.writer(f)
    w.writerow(['rep','variant','row','count','ns','checksum','sha'])
    for rep in range(1,8):
        for tag in tags:
            for n in (2,3,17):
                name,count,ns,total=sp.check_output(['build/'+tag,str(n)],text=True).strip().split(',')
                w.writerow([rep,tag,name,count,ns,total,sha(tag)])
                f.flush()
