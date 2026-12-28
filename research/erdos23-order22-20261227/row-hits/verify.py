"""Rebuild the two enumerations and optionally replay the Lean sources."""
import os,sys,subprocess as sp,tempfile,hashlib,json,shutil
from pathlib import Path as P
if not __debug__:raise RuntimeError('Enable assertions')
root=P(__file__).resolve().parent
def digest(b):return hashlib.sha256(b).hexdigest()
def run(*args,inp=None):
    return sp.run(args,cwd=t,input=inp,stdout=sp.PIPE,check=True,env=env).stdout
with tempfile.TemporaryDirectory() as folder:
    t=P(folder)
    env=dict(os.environ,LEAN_NUM_THREADS='1')
    env['LEAN_PATH']=os.pathsep.join([folder]+[str(P(p).resolve()) for p in os.environ.get('LEAN_PATH','').split(os.pathsep) if p])
    for key in ['Hit','Translate']:
        r=json.loads((root/(key+'Receipt.json')).read_bytes())
        m,=r['modules']
        name=m['name']
        src=name+'.lean'
        assert r['verdict']=='pass' and not r['unexpected_axioms']
        assert digest((root/src).read_bytes())==m['sha256']
        if '--lean' in sys.argv:
            assert run('lean','--version').startswith(b'Lean (version 4.33.1,')
            shutil.copy(root/src,t/src)
            assert b'sorry' not in run('lean','-DautoImplicit=false','-o',name+'.olean',src)
            assert m['replay'] in run('leanchecker','-v',name).decode().splitlines()
            th=r['theorem']
            view=f'import {name}\n#check {th}\n#print axioms {th}\n'
            s,a=run('lean','--stdin',inp=view.encode()).decode().split("'"+th+"' depends on axioms: ")
            assert s.strip()==r['statement'] and digest(s.strip().encode())==r['statement_sha256']
            assert set(a.strip().strip('[]').split(', '))==set(r['axioms'])=={'Classical.choice','Quot.sound','propext'}
            print('Replayed',th,flush=True)
    run(sys.executable,root/'bases.py')
    run('g++','-std=c++17','-O3',root/'hits.cpp','-o','hits')
    a=run(t/'hits',inp=(t/'bases.txt').read_bytes()).decode()
    assert a.splitlines()[-1]=='11 41 27 398 528 15214 0'
    print(a)
    b=run(sys.executable,root/'eleven.py').decode()
    import ast
    assert ast.literal_eval(b)==dict(bases=128,subset=21,splits=70,pairs=63871,aggregate_survivors=144)
    print(b)
