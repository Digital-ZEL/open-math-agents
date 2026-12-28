import sys,os,concurrent.futures as cf,subprocess as sp
from pathlib import Path as P
def go(args):
 n,i,m=args
 d=P(str(n));d.mkdir(exist_ok=True)
 f=d/f'{i:03}'
 with f.with_suffix('.gen').open('wb') as g:
    with sp.Popen([os.environ.get('GENG','nauty-geng'),'-t',str(n),str(i)+'/'+str(m)],stdout=sp.PIPE,stderr=g) as src:
        proc=sp.run(['./wide'],stdin=src.stdout,capture_output=True,check=True)
        assert src.wait()==0
 lines=f.with_suffix('.gen').read_text().splitlines()
 assert f'class={i}/{m}' in lines[0] and lines[-1].startswith('>Z ')
 stats=proc.stderr.decode().splitlines()
 split=next(l.split()[1:] for l in stats if l.startswith('split '))
 assert split[0]==lines[-1].split()[1]
 _,ct,bad,terms=stats[-1].split()
 assert ct==split[-1] and int(bad)==len(proc.stdout.splitlines())
 f.with_suffix('.log').write_bytes(proc.stderr)
 f.with_suffix('.left').write_bytes(proc.stdout)
 print(n,i,*split,bad,terms,stats[-2].split()[1],flush=True)
if not __debug__:raise RuntimeError
with cf.ThreadPoolExecutor(int(sys.argv[1])) as q:
 list(q.map(go,[(n,i,m) for n,m in ((13,20),(14,250)) for i in range(m)]))
