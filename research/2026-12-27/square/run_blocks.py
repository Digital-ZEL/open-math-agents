"""Resume a prefix scan as independent fixed-size blocks. Stop at the supplied UTC deadline."""
import argparse, concurrent.futures, subprocess, json, time, datetime, pathlib, hashlib, os
p=argparse.ArgumentParser()
p.add_argument('name', choices=('direct','reverse'))
p.add_argument('through',type=int,help='last included input, a multiple of block size')
p.add_argument('--start',type=int,default=1)
p.add_argument('--block',type=int,default=100_000_000)
p.add_argument('--jobs',type=int,default=1)
p.add_argument('--until',help='ISO UTC deadline, e.g. 2026-12-27T19:12:00+00:00')
p.add_argument('--out',default='runs')
a=p.parse_args()
if not (a.jobs in range(1,5) and a.block>0 and a.through%a.block==0 and (a.start-1)%a.block==0 and 1<=a.start<=a.through):p.error('bad bounds')
end=datetime.datetime.fromisoformat(a.until).timestamp() if a.until else float('inf')
exe=pathlib.Path(a.name).resolve()
source=pathlib.Path(a.name+'.cpp')
d=pathlib.Path(a.out)/a.name
d.mkdir(parents=True,exist_ok=True)
def digest(x):return hashlib.sha256(x.read_bytes()).hexdigest()
info=dict(source=digest(source),binary=digest(exe),block=a.block)
meta=d/'version.json'
if meta.exists():
 if json.loads(meta.read_text())!=info: raise RuntimeError('source changed, use new output')
else:meta.write_text(json.dumps(info)+'\n')
def one(i):
 lo=1+i*a.block; hi=lo+a.block-1
 out=d/f'{i:06d}.csv'
 if out.exists():return
 if time.time()+8>end:return
 t=time.time()
 r=subprocess.run([str(exe),str(lo),str(hi)],capture_output=True,text=True,timeout=min(180,max(1,end-time.time())))
 if r.returncode:
  print('BLOCK FAILURE',i,r.returncode,r.stderr,flush=True)
  raise RuntimeError('block failed')
 x=list(map(int,r.stdout.strip().split(',')))
 if len(x)!=9 or x[:2]!=[lo,hi] or x[2]!=(hi+1)//2-lo//2-int(lo<=1<=hi)-int(lo<=11<=hi):raise ValueError(i)
 tmp=out.with_suffix('.tmp')
 tmp.write_text(r.stdout)
 tmp.replace(out)
 if i%20==0: print(datetime.datetime.now(datetime.timezone.utc).isoformat(),i,hi,'seconds',round(time.time()-t,3),flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
 for i in range((a.start-1)//a.block,a.through//a.block,a.jobs):
  if time.time()+8>end:break
  list(pool.map(one,range(i,min(a.through//a.block,i+a.jobs))))
print('Ended',a.name,'successfully computed tiles',len(list(d.glob('*.csv'))))
