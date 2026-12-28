import os,subprocess as sp,concurrent.futures as cf,sys
from pathlib import Path as P
def make(args):
 n,i=args
 d=P(str(n));d.mkdir(exist_ok=True)
 name=d/f'{i:03}'
 with name.with_suffix('.g6').open('wb') as o:
    a=sp.run([os.environ.get('GENG','nauty-geng'),'-tD'+str(20-n),str(n),str(15+n)+':45',str(i)+'/100'],stdout=o,stderr=sp.PIPE,check=True)
 t=a.stderr.decode().splitlines()
 assert f'class={i}/100' in t[0] and f"e={n+15}-42" in t[0] and t[-1].startswith('>Z ')
 cnt=int(t[-1].split()[1])
 assert name.with_suffix('.g6').stat().st_size==cnt*(15 if n==13 else 18)
 with name.with_suffix('.g6').open('rb') as x:
    z=sp.run(['./run'],stdin=x,capture_output=True,check=True)
 row=z.stderr.decode().splitlines()[-1]
 assert row.startswith(f'summary {cnt} ')
 name.with_suffix('.log').write_bytes(a.stderr+z.stderr)
 name.with_suffix('.left').write_bytes(z.stdout)
 print(n,i,row,flush=True)
with cf.ThreadPoolExecutor(int(sys.argv[1])) as e:list(e.map(make,[(n,i) for n in (13,14) for i in range(100)]))
