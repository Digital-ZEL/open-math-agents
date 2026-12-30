"""Stage one. Both orientations at a terminal are equivalent by reflection."""
from ctypes import CDLL,c_int
from collections import Counter
from itertools import product
cycle=CDLL('./mixed.so').witness
verified=Counter()
rule=[(1,1),(1,2),(2,1),(3,4),(1,1),(2,3)]
def distance(i,t):return rule[i%6][t==9]
def allowed(e,r):
 links={};adj={}
 for x,y in e:
  x,y=sorted((x,y))
  a,b=x//9,y//9
  adj.setdefault(a,set()).add(b)
  adj.setdefault(b,set()).add(a)
  links.setdefault((a,b),[]).append((x,y))
 marked=set()
 for (a,b),L in links.items():
  if len(L)>2:return False
  if len(L)<2:continue
  if len(adj[a]&adj[b])>1:return False
  for c in adj[a]&adj[b]:
   tri={(a,b),tuple(sorted((a,c))),tuple(sorted((b,c)))}
   if marked&tri:return False
   marked.update(tri)
   if any(len(links[tuple(sorted((i,c)))])==2 for i in (a,b)):return False
 return True

def legal(edges,rims):
 flat=sum(edges,())
 if len(set(flat))!=len(flat):return False
 if not allowed(edges,rims):return False
 assert len(rims)<=12 and all(0<=v<9*len(rims) and v%9<rims[v//9] for v in flat)
 path=(c_int*32)()
 n=cycle(sum(1<<j for j,t in enumerate(rims) if t==9),len(edges),(c_int*len(flat))(*flat),path)
 if not n:return True
 assert n in (4,8,16,32)
 w=path[:n]
 assert len(set(w))==n
 for x,y in zip(w,w[1:]+w[:1]):
  assert 0<=x<9*len(rims) and x%9<rims[x//9]
  if x//9==y//9:assert abs(x-y) in (1,rims[x//9]-1)
  else:assert (x,y) in edges or (y,x) in edges
 verified[n]+=1
 return False
def options(z,r,i):
 return [z//9*9+(z%9+h*distance(i,r[z//9]))%r[z//9] for h in [1,-1]]
def ends(x,e,r,ks):
 for u,v in e:
  if x in (u,v):
   y=u+v-x
   if y//9 in ks:yield y,e
   return
 for k in ks:
  if x//9==k:continue
  for y in range(k*9,k*9+r[k]):
   f=e+[(x,y)]
   if legal(f,r):yield y,f
def run():
 counts=Counter()
 patterns=[]
 from paired import safe
 def visit(rims,i):
  n=len(rims)
  def d(k):return distance(i+k,rims[k])
  E=[(9*k,9*k+9+d(k+1)) for k in range(n-1)]
  def free(k):
   for x in range(1,rims[k]):
    if not k or x!=d(k):yield 9*k+x
  def pairs(j,port):
   for t in (7,9):
    a=distance(i+n,t)
    types=rims+(t,)*(j-n+1)
    # Equal destinations and links to the predecessor are both possible.
    for k in range(n):
     for u in free(k):
      L=[(port,j*9),(j*9+a,u)]
      if not legal(E+L,types):continue
      for h in range(k,n):
       for v in free(h):
        R=L+[(j*9+t-a,v)]
        if legal(E+R,types):yield R,t
  counts['chains']+=1
  for L,t in pairs(n,9*(n-1)):
   counts['pairs']+=1
   assert n>=2
   u=9*(n-1)+2*d(n-1)
   def keep(kind,r,F):
    if all(min(x,y)>=9 for x,y in F[n-1:]):return
    assert n>=3
    if kind=='new':
     phase=(i+n)%6
     dest=sorted(sorted(y//9 for x,y in F if x//9==z and y//9<n) for z in (n,n+1))
     if phase==0:
      assert n==4 and r==(9,9,7,9,7,7) and dest==[[0,0],[1,1]]
     else:
      assert phase in (1,2,3) and n==3 and r[1:3]==(9,7)
      assert dest in ([[0,0],[1,1]],[[0,0],[1,2]])
    patterns.append((kind,i,r,F,n))
   def reenter(y,F):
    p,q=options(y,rims+(t,),i+n)
    for _,g in ends(p,F,rims+(t,),range(n)):
     for _,h in ends(q,g,rims+(t,),range(n)):
      keep('reentry',rims+(t,),h)
   if u in sum(L,()):
    counts['used']+=1
    z=next(x for x,y in L if y==u)
    if t==9 and (i+n)%6==5:
     assert z%9 in (3,6) and distance(i+n-1,rims[-1])==1
     if min(L[1][1],L[2][1])<9:
      safe(rims+(t,),E+L,n-1,n,0,z%9)
     counts['extra']+=1
    else:reenter(z,E+L)
    continue
   for v in range(9*n,9*n+t):
    F=E+L+[(u,v)]
    if legal(F,rims+(t,)):reenter(v,F)
   for k in range(n-1):
    for v in free(k):
     F=E+L+[(u,v)]
     if legal(F,rims+(t,)):keep('back',rims+(t,),F)
   for R,s in pairs(n+1,u):
    F=E+L+R
    if legal(F,rims+(t,s)):keep('new',rims+(t,s),F)
 for n in range(1,7):
  for i in range(6):
   for r in product((7,9),repeat=n):visit(r,i)
 print(counts,len(patterns))
 print(Counter(k for k,*_ in patterns))
 return patterns
if __name__=='__main__':run()
