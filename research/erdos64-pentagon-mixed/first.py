"""Stage one. Both orientations at a terminal are equivalent by reflection."""
from ctypes import CDLL,c_int
from collections import Counter
from itertools import product
cycle=CDLL('./mixed.so').witness
path=(c_int*32)()
verified=Counter()
rule=[(1,1),(1,2),(2,1),(3,4),(1,1),(2,3)]
def distance(i,t):return rule[i%6][t==9]
def allowed(e,lim):
 adj={};twice=set()
 for x,y in e:
  a,b=sorted((x//9,y//9))
  if b in adj.setdefault(a,set()):
   if (a,b) in twice:return False
   twice.add((a,b))
  adj[a].add(b);adj.setdefault(b,set()).add(a)
 for a,b in twice:
  s={a}
  for _ in range(lim-1):
   s=s.union(*(adj[k]-({b} if k==a else set()) for k in s))
   if b in s:return False
 return True

def legal(edges,rims):
 flat=sum(edges,())
 if len(set(flat))!=len(flat):return False
 if not allowed(edges,4):return False
 assert len(rims)<=12 and all(0<=v<9*len(rims) and v%9<rims[v//9] for v in flat)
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
def run():
 counts=Counter()
 patterns=[]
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
   if u in sum(L,()):
    counts['used']+=1
    j=next(x-9*n for x,y in L if y==u)
    if t==9 and (i+n)%6==5:
     assert j in (3,6) and distance(i+n-1,rims[-1])==1
     counts['extra']+=1
    else:
     # Re-enter at j. The other ordinary exit is twice j modulo t.
     other=n*9+2*j%t
     assert other not in sum(L,())
     for k in range(n):
      for v in free(k):
       assert not legal(E+L+[(other,v)],rims+(t,))
    continue
   for v in range(9*n,9*n+t):
    assert not legal(E+L+[(u,v)],rims+(t,))
   for k in range(n-1):
    for v in free(k):
     if legal(E+L+[(u,v)],rims+(t,)):
      counts['back']+=1
      if min(v,L[1][1],L[2][1])<9:
       assert n>=3

       patterns.append((i,rims+(t,),L,u,v))
   for R,s in pairs(n+1,u):
    assert not legal(E+L+R,rims+(t,s))
 for n in range(1,7):
  for i in range(6):
   for r in product((7,9),repeat=n):visit(r,i)
 print(counts,len(patterns))
 assert len(patterns)==102
 return patterns
if __name__=='__main__':run()
