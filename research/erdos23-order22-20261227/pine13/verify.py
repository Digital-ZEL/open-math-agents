import hashlib,json
from pathlib import Path
if not __debug__:raise RuntimeError
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def check(name,tag='Review'):
 path=Path(name+'Gate.json')
 g=json.loads(path.read_text())
 r=json.loads(Path(name+tag+'.json').read_text())
 d=r.get('reviewed_replay',r)
 assert r['indexed'] is True and type(r['library_id']) is int
 assert set(d['axioms'])<={'propext','Classical.choice','Quot.sound'}
 assert len(d['modules'])==len(g['modules'])==1
 assert d['modules'][0]==dict(g['modules'][0],replay='replaying '+g['modules'][0]['name'])
 assert d['verdict']=='pass' and not d['unexpected_axioms']
 assert d['manifest_sha256']==digest(path) and d['theorem']==g['theorem']
 assert d['statement_sha256']==g['statement_sha256']==hashlib.sha256(d['statement'].encode()).hexdigest()
 for m in g['modules']:
  filename=m['name']
  assert m['sha256']==digest(Path(filename+'.lean'))
 return g['statement_sha256']
for name in ['Wide', 'Cover', 'Final', 'Reuse', 'Walk']:
 check(name)
assert json.loads(Path('counts.json').read_text())['status']=='pass'
assert json.loads(Path('counts.json').read_text())['inputs']==[digest(Path(k+'.json')) for k in ('goal','proof')]
expected={'PineUnion.exclusions': ['3887', 'Nodup', 'RangeTree.Peak'], 'PineCoverage.coverage': ['3951', 'Nodup', 'PineCoverage.covered'], 'Pine22.remaining': ['Outside.Ready PineCoverage.covered', 'Outside.Ready CrownUnion.large'], 'Refined.reuse': ['Outside.Ready', 'Refined.Ready'], 'Refined22.remaining': ['Refined.Ready PineCoverage.covered', 'Refined.Ready CrownUnion.large']}
for name in expected:
 hits=[json.loads(p.read_text())['reviewed_replay'] for p in Path('.').glob('*Review.json')]
 found=[r for r in hits if r['theorem']==name]
 assert len(found)==1 and all(x in found[0]['statement'] for x in expected[name])
