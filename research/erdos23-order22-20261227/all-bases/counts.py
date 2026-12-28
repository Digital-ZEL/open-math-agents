from pathlib import Path as P
import json
r=json.loads(P('partitions.json').read_text())
rows=[r['whole'+str(n)]['totals'] for n in (13,14)]
extra=[r[k]['totals'] for k in ('upper13','band28','upper14')]
proofs=[]
def claim(terms):
 s=sum(terms)
 proofs.append('('+' + '.join(map(str,terms))+' = '+str(s)+')')
 return s
for n,z in zip([13,14],rows):
 assert claim(z[1:6])==z[0]
 print(n,z[0])
total=claim([z[0] for z in rows])
trivial=claim([z[1] for z in rows])
prior=claim([z[2] for z in rows])
added=claim([z[0] for z in extra]+[z[5] for z in rows])
special=claim([z[1] for z in extra]+[z[6] for z in rows])
ordinary=claim([z[0]-z[1] for z in extra]+[z[5]-z[6] for z in rows])
assert claim([prior,added,trivial])==total
assert claim([ordinary,special])==added
checks=claim([z[3] for z in extra]+[z[8] for z in rows])
generals=[json.loads(P(p).read_text().splitlines()[j]) for p,j in [('checks.log',0),('higher/dense/checks.log',0),('higher/dense/checks.log',1),('wide/checks.log',0)]]
assert claim([g['records'] for g in generals])==special
more=claim([g['inequalities'] for g in generals])
unit=claim([g['unit_margins'] for g in generals])
amount=claim([checks,more])
allheavy=claim([special,87,22313])
full=claim([added,prior])
out={k:globals()[k] for k in 'total trivial prior added special ordinary checks more unit amount allheavy full'.split()}
print(out)
P('counts.json').write_text(json.dumps(out,indent=2)+'\n')
P('counts.goal.json').write_text(json.dumps({'goal':' ∧ '.join(proofs)})+'\n')
P('counts.proof.json').write_text('{"proof":"by decide"}\n')
