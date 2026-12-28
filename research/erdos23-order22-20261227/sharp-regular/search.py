"""Run with Python 3.10+, NetworkX 3.7, and g++ supporting C++17."""
from pathlib import Path as P
from concurrent.futures import ThreadPoolExecutor
import tempfile,subprocess as sp,sys,os,shutil
if not __debug__:raise RuntimeError('Enable assertions')
root=P(__file__).resolve().parent
with tempfile.TemporaryDirectory() as d:
    t=P(d)
    for f in ('bases.py','atlas.py'):
        shutil.copy(root/f,t/f)
        sp.run([sys.executable,f],cwd=t,check=True)
    for program,data,expected in [('plain','bases','primary'),('alternative','atlas','secondary')]:
        sp.run(['g++','-std=c++17','-Wall','-Wextra','-O3','-march=native',root/(program+'.cpp'),'-o',t/program],check=True)
        inp=(t/(data+'.txt')).read_bytes()
        def check(m):
            r=sp.run([t/program,str(m)],input=inp,capture_output=True,check=True)
            return r.stdout.decode().splitlines()[-1],r.stderr
        with ThreadPoolExecutor(max_workers=int(os.environ.get('JOBS','6'))) as pool:
            results=list(pool.map(check,range(4,17)))
        lines=''.join(row+'\n' for row,b in results)
        assert lines==(root/(expected+'.txt')).read_text()
        assert b''.join(b for _,b in results)==((root/'records.txt').read_bytes() if program=='plain' else b'')
        print(program, 'verified',flush=True)
        print('column sums',list(map(sum,zip(*(map(int,v.split()) for v in lines.splitlines()))))[1:],flush=True)
