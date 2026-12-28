from pathlib import Path as P
import os,subprocess as sp,concurrent.futures as cf,sys,hashlib
p=P('parts');p.mkdir(exist_ok=True)
def run(i):
 f=p/f'{i:03}'
 if f.with_suffix('.count').exists():return
 with f.with_suffix('.g6').open('wb') as o:
    a=sp.run([os.environ.get('GENG','nauty-geng'),'-tD6','14','28:28',str(i)+'/500'],stdout=o,stderr=sp.PIPE,check=True)
 l=a.stderr.decode().splitlines()
 assert l[-1].startswith('>Z ') and f'class={i}/500' in l[0]
 n=int(l[-1].split()[1])
 assert n*18==f.with_suffix('.g6').stat().st_size
 s=hashlib.sha256(f.with_suffix('.g6').read_bytes()).hexdigest()
 f.with_suffix('.tmp').write_text(f'{n} {s}\n')
 f.with_suffix('.tmp').rename(f.with_suffix('.count'))
 print(i,n,flush=True)
if not __debug__:raise RuntimeError('enable assertions')
with cf.ThreadPoolExecutor(int(sys.argv[1])) as ex:list(ex.map(run,range(500)))
