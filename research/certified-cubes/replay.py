"""Verify the archived proof records and optionally repeat all Lean checks."""
from pathlib import Path
from hashlib import sha256
import json,sys,os,subprocess,tempfile,shutil
root=Path(__file__).resolve().parent
def read(p):return json.loads(p.read_text())
def digest(p):return sha256(p.read_bytes()).hexdigest()
allowed={'propext','Quot.sound','Classical.choice'}
def records():
    modules={}; proofs={}
    for file in sorted(root.glob('*.receipt.json')):
        receipt=read(file)
        r=receipt['reviewed_replay']
        p=root/(file.name.split('.')[0]+'.json')
        m=read(p)
        assert r['manifest_sha256']==digest(p)
        assert r['verdict']=='pass' and receipt['indexed'] and not r['unexpected_axioms']
        assert r['theorem']==m['theorem'] and r['theorem'] not in proofs and set(r['axioms'])<=allowed
        assert m['statement_sha256']==r['statement_sha256']==sha256(r['statement'].encode()).hexdigest()
        assert m['modules']==[{'name':x['name'],'sha256':x['sha256']} for x in r['modules']]
        for x in m['modules']:
            name=x['name']
            assert x['sha256']==digest(root/(name+'.lean'))
            assert name.isidentifier()
            modules[name]=True
        proofs[r['theorem']]=r['statement']
        print('Math Harness',receipt['library_id'],r['theorem'])
    assert 'NumberCube.Affine.optimum' in proofs and 'NumberCube.odd_parameters' in proofs and len(proofs)==17
    assert {'NumberCube.sharp_all','NumberCube.integer_optimum','NumberCube.any_start'} <= proofs.keys()
    return list(modules),proofs

def replay(proofs):
    # Use this order to respect all local imports, even for separately checked tables.
    names=(root/'modules.txt').read_text().split()
    assert len(set(names))==len(names)==52
    assert set(names)|{'MinimalNumberCubes'}=={p.stem for p in root.glob('*.lean')}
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
            shutil.copy(root/(name+'.lean'),work)
            run('lean','-DautoImplicit=false',name+'.lean','-o',name+'.olean')
            assert 'replaying '+name in run('leanchecker','-v',name)
        from concurrent.futures import wait, FIRST_COMPLETED
        needs={k:{line.split()[1] for line in (root/(k+'.lean')).read_text().splitlines()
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
    for line in (root/'SHA256SUMS').read_text().splitlines():
        h,name=line.split('  ',1)
        assert h==digest(root/name),name
    mods,results=records()
    print(len(results),'receipts matched. Checking numerical examples.',flush=True)
    from generate import output
    from formulas import lean
    from odd import build
    for n in range(3,46,2):assert (root/f'Case{n}.lean').read_text()==output(n)
    assert (root/'Families.lean').read_text()==lean()
    from tilegen import make
    from bundle import combine
    assert (root/'TilesFinite.lean').read_text()==make()
    assert (root/'MinimalNumberCubes.lean').read_bytes()==combine().encode()
    atlas=(root/'Atlas.html').read_text()
    data=json.loads(atlas.split('const odd=',1)[1].split(';',1)[0])
    assert set(data)=={str(n) for n in range(3,65,2)}
    for k,v in data.items():
        n=int(k)
        assert v==[[x*n*n+y*n+z,w] for (x,y,z),w in build(n)]
    print('All packed tables, affine parameters and atlas examples agree with the generators.',flush=True)
    for script in ['validate.py','audit.py','all_even.py']:
        subprocess.run([sys.executable,'-B',str(root/script)],cwd=root,check=True)
    subprocess.run([sys.executable,'-B',str(root/'shifted.py'),'--test'],cwd=root,check=True)
    if sys.argv[1:]==['--lean']:replay(results)
    else:assert not sys.argv[1:]
