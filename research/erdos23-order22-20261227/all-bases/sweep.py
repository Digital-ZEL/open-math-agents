from pathlib import Path as P
import subprocess as sp,concurrent.futures as cf,sys,hashlib
def work(i):
    f=P(f'parts/{i:03}')
    n,d=f.with_suffix('.count').read_text().split()
    g=f.with_suffix('.g6')
    assert hashlib.sha256(g.read_bytes()).hexdigest()==d
    with g.open('rb') as src:
        a=sp.run(['./run'],stdin=src,capture_output=True,check=True)
    l=a.stderr.decode().splitlines()
    _,count,bad,terms=l[-1].split()
    assert n==count and int(bad)==len(a.stdout.splitlines())
    assert l[-2].startswith('leaves ')
    f.with_suffix('.left').write_bytes(a.stdout)
    f.with_suffix('.log').write_bytes(a.stderr)
    print(i,n,bad,terms,l[-2].split()[1],flush=True)
if not __debug__:raise RuntimeError
with cf.ThreadPoolExecutor(int(sys.argv[1])) as e:list(e.map(work,range(500)))
