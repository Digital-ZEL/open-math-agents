"""Verify file hashes, regenerate the case statements, check indexed receipts."""
import hashlib,json,subprocess,sys,tempfile,shutil
from pathlib import Path as P
if not __debug__:raise RuntimeError('enable assertions')
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def verify():
    lines=P('sources.sha256').read_text().splitlines()
    files={n:h for h,n in (line.split() for line in lines)}
    assert len(lines)==len(files) and all(P(n).name==n and digest(P(n))==h for n,h in files.items()),'source mismatch'
    with tempfile.TemporaryDirectory() as path:
        root=P(path)
        for name in ['rejected','ordered.txt','capacity.txt','meet.txt','simplify.py','audit_order.py','make.py','corners.py','direct.py','combine.py']:
            shutil.copyfile(name,root/name)
        for f in ['make.py','corners.py','direct.py','combine.py']:
            subprocess.run([sys.executable,'-B',f],cwd=root,check=True)
        subprocess.run([sys.executable,'-B','simplify.py','RowMeet04.lean'],cwd=root,check=True)
        generated=list(root.glob('*.lean'))
        assert len(generated)==48
        for p in generated:assert p.read_bytes()==P(p.name).read_bytes(),p
    a,b,c,d=[set(map(int,open(f))) for f in ('rejected','ordered.txt','capacity.txt','meet.txt')]
    from erdos23_ordered import classify
    for subset,route in [(c-a,'OrderedBound'),(d-c-a,'OrderedMeet'),(b-a-c-d,'direct check')]:
        for x in subset:assert classify(x)['route']==route
    assert len(b-a)==176
    assert json.loads(P('counts.json').read_text())['status']=='pass'
    for key in ['Bound','Meet','Cases']:
        gate=P(key+'Gate.json')
        g=json.loads(gate.read_text())
        r=json.loads(P(key+'Review.json').read_text())
        v=r['reviewed_replay']
        assert r['indexed'] and v['verdict']=='pass' and not v['unexpected_axioms']
        assert set(v['axioms'])<={'propext','Classical.choice','Quot.sound'}
        assert v['theorem']==g['theorem'] and v['manifest_sha256']==digest(gate)
        assert hashlib.sha256(v['statement'].encode()).hexdigest()==g['statement_sha256']
        for m in g['modules']:assert digest(P(m['name']+'.lean'))==m['sha256']
    print('Order 14, depth 12. Verified 176 masks and three review receipts.')
if __name__=='__main__':verify()
