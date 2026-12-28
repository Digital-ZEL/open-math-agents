import ast
from pathlib import Path
if not __debug__:raise RuntimeError
def check(n,m):
 adj=[set() for i in range(10)]
 for i in range(10):
  for j in range(i):
   if m>>(i*(i-1)//2+j)&1:adj[i].add(j);adj[j].add(i)
 t=n-10
 cap=max(map(len,adj))
 # Compute an upper bound separately for no unseen edge and some unseen edge.
 available=[cap-len(adj[j]) for j in range(10)
  if all(any(v<=j for v in adj[i]) for i in range(j+1,10))]
 none=sum(min(t,c) for c in available)
 some=sum(min(t-1,c) for c in available)+(t*t)//4
 return m.bit_count()+max(none,some)>=18
for n in [13,14]:
 first=set(map(int,Path(f'kept{n}.actual').read_text().split()))
 expected=ast.literal_eval(Path(f'expected{n}.txt').read_text())
 rows=[s.split() for s in Path(f'final{n}.actual').read_text().splitlines()]
 assert [int(m) for m,_ in rows]==expected
 accepted=[]
 for m,b in rows:
  m=int(m)
  assert b==str(m in first and check(n,m)).lower(),(m,b)
  if b=='true':accepted.append(m)
 Path(f'remaining{n}.actual').write_text(''.join(str(m)+'\n' for m in accepted))
 print(n,len(first),len(accepted),'remaining parents',len({m%(1<<36) for m in accepted}))
