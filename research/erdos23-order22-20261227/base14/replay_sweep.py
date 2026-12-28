from pathlib import Path as P
import os,sys,subprocess as sp,hashlib,concurrent.futures as cf,json,time
if not __debug__:raise RuntimeError('enable assertions')
root=P('parts')
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def go(i):
 k=f'{i:03}'
 def file(ext):return root/(k+'.'+ext)
 out=file('json')
 if out.exists():return
 n,d=file('count').read_text().split()
 n=int(n)
 assert sha(file('g6'))==d
 exe='run'
 started=time.time()
 with file('g6').open('rb') as inp,file('left').open('wb') as left,file('log').open('wb') as log:
    sp.run(['./'+exe],stdin=inp,stdout=left,stderr=log,check=True)
 lines=file('log').read_text().splitlines()
 assert lines[-1].startswith('summary ') and lines[-2].startswith('leaves ')
 m,f,t=map(int,lines[-1].split()[1:])
 hist=[list(map(int,r.split())) for r in lines[:-2] if 'processed' not in r]
 assert m==n and len(file('left').read_text().splitlines())==f and n==sum(c for v,c in hist)+f and t==sum(c*v for v,c in hist)
 assert all(v>0 for v,c in hist)
 r=dict(i=i,graphs=n,exceptions=f,terms=t,checks=int(lines[-2].split()[1]),sha256=d,left=sha(file('left')),engine=exe)
 file('new').write_text(json.dumps(r)+'\n')
 file('new').rename(out)
 print(k,n,f,round(time.time()-started),exe,flush=True)
while len(list(root.glob('*.count')))<500:time.sleep(2)
keys=sorted(range(500),key=lambda i:-int((root/f'{i:03}.count').read_text().split()[0]))
with cf.ThreadPoolExecutor(int(sys.argv[1])) as ex:list(ex.map(go,keys))
