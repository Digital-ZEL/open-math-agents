"""Replay disjoint parent slices against identical full destination tables."""
from pathlib import Path
import concurrent.futures,sys,subprocess
if not __debug__:raise ValueError
jobs=int(sys.argv[1])
assert 1<=jobs<=20
stream=iter(Path('ten.txt').read_bytes().splitlines(keepends=True))
data=[]
for layer in range(10):
 n,m=map(int,next(stream).split())
 table=b''.join(next(stream) for _ in range(m))
 rows=[next(stream) for _ in range(n)]
 data.append((rows,table,m))
assert next(stream,None) is None
def run(i):
 b=bytearray()
 for rows,table,m in data:
  subset=rows[i::jobs]
  b.extend(f'{len(subset)} {m}\n'.encode()+table+b''.join(subset))
 result=subprocess.run(['lean','--run',sys.argv[2]],input=b,stdout=subprocess.PIPE,check=True)
 return [list(map(int,l.split())) for l in result.stdout.splitlines()]
with concurrent.futures.ThreadPoolExecutor(jobs) as pool:
 runs=list(pool.map(run,range(jobs)))
assert all(len(run)==10 for run in runs)
for i,(rows,_,m) in enumerate(data):
 for j,r in enumerate(runs):
  assert r[i][0]==i and r[i][1]==len(rows[j::jobs]) and r[i][3]==m
 print(i,len(rows),sum(r[i][2] for r in runs),m)
