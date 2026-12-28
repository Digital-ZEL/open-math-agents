"""Independent enumeration from nauty graph6 with row-by-row maximization."""
import ast,os,subprocess as sp
from pathlib import Path
def decode(g):
 assert g[0]==72
 adj=[set() for _ in range(9)]
 bits=''.join(format(x-63,'06b') for x in g[1:])
 for i in range(9):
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
 return rec([],set(range(9)))
def masks(rows):
 return sum(b<<i for i,b in enumerate(sum(rows,())))
def allowed(rows,n,tail):
 cap=20-n
 deg=[0]*9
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
def check():
 if not __debug__:raise RuntimeError('Assertions required')
 data=sp.check_output([os.environ.get('GENG','nauty-geng'),'-qt','9']).splitlines()
 classes=[canonical(decode(g)) for g in data]
 assert len(set(classes))==len(data)
 assert sorted(map(masks,classes))==ast.literal_eval(Path('nine.txt').read_text())
 print('unrestricted',len(data))
 for n in (13,14):
  for tail in (False,True):
   rows=[r for r in classes if allowed(r,n,tail)]
   expected=sorted(map(masks,rows))
   file=Path(('tail' if tail else 'nine')+str(n)+'.out')
   if not file.exists() or not file.stat().st_size:raise ValueError(file)
   parents,(size,actual)=ast.literal_eval(file.read_text())
   assert size==len(actual)==len(expected) and actual==expected,(n,tail,size,len(expected))
   assert sorted(actual[1:]+actual[1:2])!=expected
   print(n,'separated' if tail else 'original',parents,size,'matched; duplicate rejected')
if __name__=='__main__':check()
