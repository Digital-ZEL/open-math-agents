from pathlib import Path as P
from collections import defaultdict
import hashlib,json
if not __debug__:raise RuntimeError
def nums(name):return list(map(int,P(name).read_text().split()))
roots=nums('roots.out')
parents=nums('parents.out')
expected=nums('terminal.actual')
assert len(roots)==len(set(roots))==64 and len(parents)==len(set(parents))==2318
assert set(m%(1<<55) for m in parents)==set(roots)
assert len(expected)==len(set(expected))==66072
assert hashlib.sha256(P('terminal.actual').read_bytes()).hexdigest()=='5db938c18de68adebf07b667785fc54329d2a9fd7a4d85c2c76ae179a8ffdd8d'
assert hashlib.sha256(P('margins.actual').read_bytes()).hexdigest()=='d87d08300e4db258dc9b5b47348d67b606b86d66268e9196cb3ef63a7a7b8d3a'
prior=set(nums('../parents/masks.out'))
assert len(prior)==3045
byRoot=defaultdict(list)
data=[list(map(int,line.split())) for line in P('margins.actual').read_text().splitlines()]
assert sorted(m for m,*_ in data)==expected and set(m for m,*_ in data[63027:])==prior
assert {m%(1<<66) for m,*_ in data[:63027]}<=set(nums('new.out'))
for m,c,a,d,t in data:
 assert d>0 and c>0 and a>0
 byRoot[m%(1<<55)].append((m,c,a,d))
counts=[];output=[]
for r in roots:
 group=byRoot[r]
 count=sum((p%(1<<55))==r for p in parents)
 counts.append((r,count,len(group)))
 output.append([r,count,len(group),sum(m in prior for m,*_ in group),sum(row[1] for row in group),sum(row[2] for row in group),sum(row[3]==1 for row in group)])
assert counts==[tuple(map(int,l.split())) for l in P('runs.out').read_text().splitlines()]
P('summary.actual').write_text(''.join(' '.join(map(str,l))+'\n' for l in output))
def claim(i,total):
 v=[r[i] for r in output]
 assert sum(v)==total
 return ' + '.join(str(sum(v[j:j+8])) for j in range(0,64,8))+' = '+str(total)
goal=' ∧ '.join([claim(i,n) for i,n in enumerate([2318,66072,3045,616695,18733395,3105],1)]+['2318 = 79 + 2239','66072 = 3045 + 63027'])
P('goal.json').write_text(json.dumps({'goal':goal})+'\n')
print('distinct parents with terminals',len({m%(1<<66) for m in expected}))
