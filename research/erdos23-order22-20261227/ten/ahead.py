"""Independent enumeration from nauty graph6 with row-by-row maximization."""
import ast,os,subprocess as sp
from pathlib import Path
def decode(g):
 assert g[0]==74
 adj=[set() for _ in range(11)]
 bits=''.join(format(x-63,'06b') for x in g[1:])
 for i in range(11):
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
 return rec([],set(range(11)))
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
def fits(rows,n):
 if not allowed(rows,n,True):return False
 for k in (10,11):
  t=n-k
  cap=20-n; f=0; deg=[0]*k
  for i,row in enumerate(rows[:k]):
   if i and not row[0]:cap=min(cap,i-1)
   f=max(f,row.index(1) if any(row) else i)
   for j,b in enumerate(row):
    deg[i]+=b;deg[j]+=b
  v=sum(deg)
  u=sum(min(cap-d,t) for d in deg[f:])
  w=sum(min(cap-d,t-1) for d in deg[f:])
  if v+u+t*cap<36 or v+2*max(u,w+(t*t)//4)<36:return False
 return True
def inspect(g):
 r=canonical(decode(g))
 return masks(r),fits(r,13),fits(r,14)
if __name__=='__main__':
 from concurrent.futures import ProcessPoolExecutor
 import sys
 if not __debug__:raise RuntimeError
 graphs=sp.check_output([os.environ.get('GENG','nauty-geng'),'-qt','11']).splitlines()
 print('input',len(graphs),flush=True)
 with ProcessPoolExecutor(max_workers=int(sys.argv[1])) as pool:
  data=list(pool.map(inspect,graphs,chunksize=64))
 assert len({m for m,_,_ in data})==len(graphs)
 for n in (13,14):
  parents=set(map(int,Path(f'remaining{n}.txt').read_text().split()))
  leaves=sorted(x[0] for x in data if x[n-12])
  used={m%2**45 for m in leaves}
  assert used<=parents,(n,len(used-parents))
  dead=sorted(parents-used)
  print(n,len(leaves),len(used),len(dead),flush=True)
  Path(f'dead{n}.actual').write_text(''.join(str(x)+'\n' for x in dead))
  Path(f'eleven{n}.actual').write_text(''.join(str(x)+'\n' for x in leaves))
