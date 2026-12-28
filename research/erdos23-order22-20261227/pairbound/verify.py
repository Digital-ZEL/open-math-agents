import hashlib,json
from pathlib import Path
if not __debug__:raise RuntimeError
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def check(name,tag='Review'):
 path=Path(name+'Gate.json')
 g=json.loads(path.read_text())
 r=json.loads(Path(name+tag+'.json').read_text())
 d=r.get('reviewed_replay',r)
 assert d['verdict']=='pass' and not d['unexpected_axioms']
 assert d['manifest_sha256']==digest(path) and d['theorem']==g['theorem']
 assert d['statement_sha256']==g['statement_sha256']==hashlib.sha256(d['statement'].encode()).hexdigest()
 for m in g['modules']:
  filename='PairCapacity' if m['name']=='Joint' else m['name']
  assert m['sha256']==digest(Path(filename+'.lean'))
 return g['statement_sha256']
assert check('Initial')==check('JointCap','Replay')
assert check('Certified')==check('Certified','Replay')
check('Reduced')
assert json.loads(Path('counts.json').read_text())['status']=='pass'
