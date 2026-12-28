"""Independent enumeration from nauty graph6 with row-by-row maximization."""
import ast,os,subprocess as sp
from pathlib import Path
def decode(g):
 assert g[0]==73
 adj=[set() for _ in range(10)]
 bits=''.join(format(x-63,'06b') for x in g[1:])
 for i in range(10):
  for j in range(i):
   if bits[i*(i-1)//2+j]=='1':
    adj[i].add(j);adj[j].add(i)
 return adj
def canonical(adj):
 def rec(order,rest):
  if not rest:return ()
  options={}
  for x in rest:
   row=tuple(int(y in adj[x]) for y in order)
   options.setdefault(row,{})[frozenset(adj[x])]=x
  row=max(options)
  return (row,)+max(rec(order+[x],rest-{x}) for x in options[row].values())
 return rec([],set(range(10)))
def masks(rows):
 return sum(b<<i for i,b in enumerate(sum(rows,())))
def allowed(rows,n,tail):
 cap=20-n
 deg=[0]*len(rows)
 empty=False
 edges=0
 for i,row in enumerate(rows):
  if not any(row):
   if empty and edges<18:return False
   if tail and edges+(n-i)**2//4<18:return False
   empty=True
  else:empty=False
  if i and not row[0]:cap=min(cap,i-1)
  for j,v in enumerate(row):
   deg[i]+=v;deg[j]+=v;edges+=v
  if max(deg)>cap or n*cap<36 or edges+(n-i-1)*cap<18 or edges>n+14:return False
 return True
if not __debug__:raise RuntimeError
graphs=sp.check_output([os.environ.get('GENG','nauty-geng'),'-qt','10']).splitlines()
classes=[canonical(decode(g)) for g in graphs]
assert len(set(classes))==len(graphs)
for n in (13,14):
 parents=set(ast.literal_eval(Path('../nine/tail'+str(n)+'.out').read_text())[1][1])
 leaves=sorted(masks(r) for r in classes if allowed(r,n,True))
 Path(f"expected{n}.txt").write_text(str(leaves)+"\n")
 used={m%2**36 for m in leaves}
 assert used<=parents
 dead=sorted(parents-used)
 print(n,len(leaves),len(used),len(dead),dead[:3],flush=True)
 Path('dead'+str(n)+'.txt').write_text(str(dead)+'\n')
