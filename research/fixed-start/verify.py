"""Verify the archived proof records and optionally repeat all Lean checks."""
from pathlib import Path
from hashlib import sha256
import json,sys,os,subprocess,tempfile,shutil
from combine import base,root,modules,combine
def source(name):
    return (root if name in modules+['BoundariesFixed'] else base)/(name+'.lean')
def read(p):return json.loads(p.read_text())
def digest(p):return sha256(p.read_bytes()).hexdigest()
allowed={'propext','Quot.sound','Classical.choice'}
def records():
    modules={}; proofs={}
    for file in sorted([*root.glob('*.receipt.json'), *base.glob('*.receipt.json')]):
        receipt=read(file)
        r=receipt['reviewed_replay']
        p=file.parent/(file.name.split('.')[0]+'.json')
        m=read(p)
        assert r['manifest_sha256']==digest(p)
        assert r['verdict']=='pass' and receipt['indexed'] and not r['unexpected_axioms']
        assert r['theorem']==m['theorem'] and r['theorem'] not in proofs and set(r['axioms'])<=allowed
        assert m['statement_sha256']==r['statement_sha256']==sha256(r['statement'].encode()).hexdigest()
        assert m['modules']==[{'name':x['name'],'sha256':x['sha256']} for x in r['modules']]
        for x in m['modules']:
            name=x['name']
            assert x['sha256']==digest(source(name))
            assert name.isidentifier()
            modules[name]=True
        proofs[r['theorem']]=r['statement']
        print('Math Harness',receipt['library_id'],r['theorem'])
    assert 'NumberCube.Affine.optimum' in proofs and 'NumberCube.odd_parameters' in proofs and len(proofs)==24
    assert {'NumberCube.two_minimum','NumberCube.overlap_start','NumberCube.endpoint_limits','NumberCube.sharp_all','NumberCube.integer_optimum','NumberCube.any_start'} <= proofs.keys()
    return list(modules),proofs

def replay(proofs):
    # Use this order to respect all local imports, even for separately checked tables.
    names=(base/'modules.txt').read_text().split()+modules+['BoundariesFixed']
    assert len(set(names))==len(names)==61
    assert set(names)|{'MinimalNumberCubes','FixedStart'}=={p.stem for d in [root,base] for p in d.glob('*.lean')}
    with tempfile.TemporaryDirectory() as temp:
        work=Path(temp)
        env=os.environ.copy()
        env['LEAN_PATH']=os.pathsep.join([temp]+[str(Path(p).resolve()) for p in os.environ['LEAN_PATH'].split(os.pathsep) if p and not (Path(p)/'AllOrders.olean').exists()])
        def run(*args):
            p=subprocess.run(args,cwd=work,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if p.returncode:print(p.stdout)
            p.check_returncode()
            return p.stdout
        assert 'version 4.33.1,' in run('lean','--version')
        from concurrent.futures import ThreadPoolExecutor
        def verify_module(name):
            print('Checking',name,flush=True)
            shutil.copy(source(name),work)
            run('lean','-DautoImplicit=false',name+'.lean','-o',name+'.olean')
            assert 'replaying '+name in run('leanchecker','-v',name)
        from concurrent.futures import wait, FIRST_COMPLETED
        needs={k:{line.split()[1] for line in source(k).read_text().splitlines()
                  if line.startswith('import ') and not line.startswith('import Mathlib.')} for k in names}
        examples=[k for k in names if k.startswith('Case')]
        ready=set()
        queue=[k for k in names if k not in examples]+examples[::-1]
        running={}
        with ThreadPoolExecutor(max_workers=3) as pool:
            while queue or running:
                for k in queue[:]:
                    if len(running)==3:break
                    if needs[k]<=ready:
                        running[pool.submit(verify_module,k)]=k
                        queue.remove(k)
                assert running,queue
                for job in wait(running,return_when=FIRST_COMPLETED).done:
                    job.result()
                    ready.add(running.pop(job))
        assert ready==set(names)
        extra=['NumberCube.Joining.supply']+['NumberCube.Sparse.verified'+k[4:] for k in examples]+['NumberCube.Free.min_support']
        extra+=['NumberCube.'+k for k in ['sharp_large_odd','admissible','minimum','odd_avoids_zero']]
        extra+=['NumberCube.'+k for k in ['Free.attained','start_limit','two_bounds','exclude_three','reflect_interval']]
        audit=''.join('import '+name+'\n' for name in names)
        for key in [*proofs,*extra]:audit+='#check '+key+'\n#print axioms '+key+'\n'
        (work/'Audit.lean').write_text(audit)
        out=run('lean','Audit.lean')
        for k,v in proofs.items():assert v in out,k
        for k in [*proofs,*extra]:
            axioms=out.split("'"+k+"' depends on axioms: [",1)[1].split(']',1)[0]
            assert set(axioms.split(', '))<=allowed,k
            print(k,axioms)
        print('Fresh kernel replay complete.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable Python assertions.')
    for d in (base,root):
        for line in (d/'SHA256SUMS').read_text().splitlines():
            h,name=line.split('  ',1)
            assert h==digest(d/name),name
    _,proofs=records()
    assert (root/'FixedStart.lean').read_bytes()==combine().encode()
    print(len(proofs),'receipts and combined source matched.',flush=True)
    import search2
    search2.verify(search2.witnesses())
    from generate_fixed import test
    test()
    if sys.argv[1:]==['--lean']:replay(proofs)
    else:assert not sys.argv[1:]
