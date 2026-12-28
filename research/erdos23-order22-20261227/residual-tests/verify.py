"""Verify the witness transcription, replay receipts and optionally the standalone Lean modules."""
from pathlib import Path as P
import sys,os,subprocess as sp,hashlib,json,tempfile,shutil
from collections import Counter
from witness import decode,generate
if not __debug__:raise RuntimeError('Enable assertions')
root=P(__file__).resolve().parent
def digest(b):return hashlib.sha256(b).hexdigest()
def contents(f):return (root/f).read_bytes()
def read(f):return json.loads(contents(f))
def run(*args,inp=None):
    return sp.run(args,cwd=t,env=env,input=inp,stdout=sp.PIPE,check=True).stdout
def check_witness(f,c,o,module):
    lines=contents(f).decode().splitlines()
    costs=[tuple(map(int,s.split())) for s in contents(c).decode().splitlines()]
    assert generate(lines,costs).replace('TailCuts',module).encode()==contents(module+'.lean')
    opt=[tuple(map(int,s.split())) for s in contents(o).decode().splitlines()]
    for line,(s,b),(mask,best) in zip(lines,costs,opt,strict=True):
        n,E,N=decode(line)
        assert 0<=mask<1<<22
        assert sum((mask>>i&1)==(mask>>j&1) for i,j in E)==best<=b<=17
    print(module,len(lines),'witnesses, losses',dict(Counter(v for _,v in costs)),flush=True)
def receipt(key):
    r=read(key+'Review.json')['reviewed_replay']
    g=read(key+'Gate.json')
    assert r['verdict']=='pass' and not r['unexpected_axioms']
    assert r['manifest_sha256']==digest(contents(key+'Gate.json'))
    m,=g['modules']
    src=m['name']+'.lean'
    assert digest(contents(src))==m['sha256']
    assert r['modules']==[dict(m,replay='replaying '+m['name'])]
    assert g['statement_sha256']==r['statement_sha256']==digest(r['statement'].encode())
    assert g['theorem']==r['theorem']
    if '--lean' not in sys.argv or key=='Join':return
    global t,env
    with tempfile.TemporaryDirectory() as d:
        t=P(d)
        env=dict(os.environ,LEAN_NUM_THREADS='1')
        env['LEAN_PATH']=os.pathsep.join([d]+[str(P(p).resolve()) for p in os.environ.get('LEAN_PATH','').split(os.pathsep) if p])
        assert run('lean','--version').startswith(b'Lean (version 4.33.1,')
        name=m['name']
        shutil.copy(root/src,t/src)
        assert b'sorry' not in run('lean','-DautoImplicit=false','-o',name+'.olean',src)
        assert 'replaying '+name in run('leanchecker','-v',name).decode().splitlines()
        th=r['theorem']
        view=f'import {name}\n#check {th}\n#print axioms {th}\n'
        s,a=run('lean','--stdin',inp=view.encode()).decode().split("'"+th+"' depends on axioms: ")
        assert s.strip()==r['statement'] and set(a.strip().strip('[]').split(', '))==set(r['axioms'])
        assert set(r['axioms'])<=set(['Classical.choice','propext','Quot.sound'])
        print('Replayed',th,flush=True)
if __name__=='__main__':
    check_witness('families.txt','costs.txt','optimal.txt','TailCuts')
    assert read("totals.receipt.json")["status"]=="pass"
    assert read("totals.receipt.json")["inputs"]==[digest(contents(n)) for n in ("totals.goal.json","proof.json")]
    from validate import validate
    validate()
    check_witness('extra.txt','extra-costs.txt','extra-optimal.txt','ExtraCuts')
    for key in ['Join','Gap','Tail','Extra']:receipt(key)
