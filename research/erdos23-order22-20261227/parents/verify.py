"""Cross-check the external keys, archived counterexamples and integer totals."""
from pathlib import Path
import json
if not __debug__:raise RuntimeError
def read(path):return [tuple(map(int,s.split())) for s in Path(path).read_text().splitlines()]
rows=read('margins.actual')
keys=[m for m,*_ in rows]
assert sorted(keys)==[m for m, in read('masks.out')] and len(set(keys))==3045
bad=read('negative.actual')
assert len(bad)==23 and len(set(t[0] for t in bad))==23
lookup={r[0]:r[3] for r in rows}
assert all(r[3]<=0<lookup[r[0]] for r in bad)
assert min(lookup.values())==1
assert sum(v==1 for v in lookup.values())==138
def sumcheck(xs,total):
 assert sum(xs)==total
 return ' + '.join(str(sum(xs[i:i+256])) for i in range(0,len(xs),256))+' = '+str(total)
goal=' ∧ '.join([sumcheck([r[2] for r in rows],786708),sumcheck([r[1] for r in rows],32711),'3045 = 87 + 2958','3045 = 3022 + 23'])
Path('goal.json').write_text(json.dumps({'goal':goal})+'\n')
# Explain each failure using a maximal independent superset.
from ast import literal_eval
witnesses={r[0]:r[4] for r in bad}
extensions={}
for p in Path('.').glob('Group??.lean'):
 for s in p.read_text().splitlines():
  if not s.startswith('('):continue
  m,(_,_,maxes)=literal_eval(s.rstrip(',]').replace('⟨','(').replace('⟩',')'))
  if m in witnesses:
   supersets=[t for t in maxes if t&witnesses[m]==witnesses[m]]
   assert len(supersets)==1 and supersets[0].bit_count()==8
   extensions[m]=supersets[0]
assert extensions.keys()==witnesses.keys() and extensions[505460759067657291]==4350
