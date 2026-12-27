"""Check local receipts against their actual source and, optionally, replay in Lean."""
from pathlib import Path
import hashlib,shutil,json,re,subprocess,tempfile,os,sys
root=Path(__file__).resolve().parent
folders=[root/'earlier'/'lean',root/'cube',root/'square']
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def require(t,*why):
    if not t:raise ValueError(why)
def check_records():
    seen=set();results=[];modules=[]
    for folder in folders:
        for p in sorted(folder.glob('*.receipt.json')):
            m=folder/(p.name.split('.')[0]+'.json')
            rec=read(p)['reviewed_replay']
            man=read(m)
            require(rec['verdict']=='pass' and not rec['unexpected_axioms'],p)
            require(set(rec['axioms'])<={'Quot.sound','Classical.choice','propext'},p)
            require(rec['manifest_sha256']==sha(m) and rec['theorem']==man['theorem'],p)
            require(rec['statement_sha256']==man['statement_sha256']==hashlib.sha256(rec['statement'].encode()).hexdigest(),p)
            require([{'name':x['name'],'sha256':x['sha256']} for x in rec['modules']]==man['modules'],p)
            for x in man['modules']:
                src=folder/(x['name']+'.lean')
                require(sha(src)==x['sha256'],src)
                if src.stem not in seen:
                    modules.append(src)
                    seen.add(src.stem)
            results.append(rec)
    require(len(results)==16,'unexpected number of reviewed theorem records',len(results))
    for p in (root/'catalog'/'records').glob('*.preflight'):
        rec=read(p);f=root/'catalog'/rec['candidate']
        require(rec['ok'] and rec['verdict']['verdict']=='accepted' and sha(f)==rec['sha256'],p)
    for p in (root/'earlier').glob('*/records/*.preflight.json'):
        rec=read(p);f=p.parents[1]/rec['candidate']
        require(rec['ok'] and rec['verdict']['verdict']=='accepted' and sha(f)==rec['sha256'],p)
    for path,d in [('versions.json',{'initial/direct':'direct','initial/reverse':'reverse','extended/direct':'extended/direct','extended/reverse':'extended/reverse'}),
                   ('h2_versions.json',{'escape':'escape/escape','classify':'classify/check'})]:
        meta=read(root/'square'/'ledger'/path)
        for name,src in d.items():
            require(sha(root/'square'/(src+'.cpp'))==meta[name]['source'],'changed scanner',src)
    print(len(results),'reviewed records match',len(modules),'unique Lean modules.',flush=True)
    return modules,results
def replay(modules,results):
    with tempfile.TemporaryDirectory() as tmp:
        d=Path(tmp)
        env=os.environ.copy()
        env['LEAN_PATH']=str(d)+os.pathsep+env['LEAN_PATH']
        def run(*args,echo=True):
            p=subprocess.run(args,cwd=d,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if p.returncode or echo:print(p.stdout,flush=True,end='')
            p.check_returncode()
            return p.stdout
        modules=modules+[root/'earlier'/'lean'/'Boundaries.lean']
        for p in modules:
            shutil.copyfile(p,d/p.name)
            print('Compiling',p.stem,flush=True)
            run('lean',p.name,'-o',p.stem+'.olean')
            msg=run('leanchecker','-v',p.stem)
            require(('replaying '+p.stem) in msg,'missing replay',p.stem)
        names=[r['theorem'] for r in results]+['FourTerms.characterize','NextSquare.run_bound',
            'NextSquare.first_cool','NextSquare.landing','NextSquare.Areas.tail_mass','NumberCube.lower','NumberCube.Free.min_support','NumberCube.Free.Rigid.nonnegative']
        (d/'VerifyAll.lean').write_text(''.join('import '+m.stem+'\n' for m in modules)
            +''.join('#check '+n+'\n#print axioms '+n+'\n' for n in names))
        out=run('lean','VerifyAll.lean')
        for n in names:
            match=re.search("'"+re.escape(n)+"' depends on axioms: "+r"\[([^\]]*)\]",out)
            require(match and set(match[1].split(', ')) <= {'propext','Classical.choice','Quot.sound'},n)
        for rec in results:
            require(rec['statement'] in out,rec['theorem'],'statement drift')
        print(len(names),'conclusions audited. Clean Lean replay passed.')
def examples():
    for f in ['earlier/verify_examples.py','cube/verify.py','cube/even.py','square/ledger.py','square/h2checks.py','square/areas.py']:
        subprocess.run([sys.executable,str(root/f)],check=True)
    s=root/'square'/'ledger'
    require(read(s/'h2.json')['through']==read(s/'summary.json')['through'],'different endpoints')
if __name__=='__main__':
    require(__debug__,'enable assertions')
    mods,recs=check_records()
    if sys.argv[1:]==['--lean']:replay(mods,recs)
    else:examples()
