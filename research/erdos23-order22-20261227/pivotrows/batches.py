from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path
import os,sys,subprocess as sp
def build(m):
 pre=['python3',os.environ['SMALL']] if os.getenv('SMALL') else []
 with open(m+'.log','w') as out:
  for cmd in [['lean','-s65536','-DautoImplicit=false','-o',m+'.olean',m+'.lean'],['leanchecker','-v',m]]:
   sp.run(pre+cmd,stdout=out,stderr=sp.STDOUT,check=True)
 assert 'replaying '+m in Path(m+'.log').read_text().splitlines()
 print(m,flush=True)
names=sum((Path(f+'.txt').read_text().split() for f in ('parts','needed','tight')),[])
if len(sys.argv)>1:names=sys.argv[1:]
bad=[]
with ThreadPoolExecutor(int(os.getenv('JOBS','3'))) as pool:
 jobs={pool.submit(build,m):m for m in names}
 for j in as_completed(jobs):
  if j.exception():
   bad.append(jobs[j])
   print('failed',jobs[j],j.exception(),file=sys.stderr,flush=True)
if bad:sys.exit(1)
