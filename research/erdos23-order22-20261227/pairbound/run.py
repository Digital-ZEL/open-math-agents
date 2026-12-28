from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import os,sys,subprocess as sp
def build(m):
 pre=['python3',os.environ['SMALL']] if os.getenv('SMALL') else []
 with open(m+'.log','w') as out:
  for cmd in [['lean','-DautoImplicit=false','-o',m+'.olean',m+'.lean'],['leanchecker','-v',m]]:
   sp.run(pre+cmd,stdout=out,stderr=sp.STDOUT,check=True)
 print(m,flush=True)
with ThreadPoolExecutor(int(os.getenv('JOBS','3'))) as pool:
 list(pool.map(build,Path('parts.txt').read_text().split()))
