from escape import *
def make(t,E):
 n=9 if t in 'TN' else 7
 g=[{(i+1)%n,(i-1)%n} for i in range(n)]+[{n+(i+1)%9,n+(i-1)%9} for i in range(9)]
 for i,j in {'P':[],'T':[(0,4)],'D':[(0,2)],'H':[(0,2),(3,5)],'N':[(0,4),(2,6)]}[t]+[(n,n+4)]+list(E):
  g[i].add(j);g[j].add(i)
 return g
from regions import paths as lengths
def cases(t):
 n=len(make(t,()))-9
 seen=set()
 def grow(E):
  if E in seen:return
  seen.add(E)
  g=make(t,E)
  A=[i for i,r in enumerate(g) if len(r)==2]
  if len(E)>=2:
   yield E,A,{(i,j):tuple(sorted(lengths(g,i,j))) for i in A for j in A if i!=j}
  for i in A:
   for j in A:
    if i<n<=j and (t!='P' or E or i==0) and not lengths(g,i,j)&{4,8,16}:
     yield from grow(tuple(sorted(E+((i,j),))))
 yield from grow(())
