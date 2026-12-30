from switches import *
from verify import N,free,paths
def check(E):
 data=sum(E,())
 if len(set(data))!=len(data):return False
 return not cycle(7+8*int((27,31) in E),len(E),(c_int*len(data))(*data))
opts=[(i,j) for (i,j),z in M.items() if z==X[1]]
nn=[(i,j) for i in free(N[2]) for j in free(N[2]) if i!=j and sorted(paths(N[2],i,j))==[2,6,7,9]]
print(nn,opts)
def alt(i,j):return next(x for x in exits(B,i) if x!=j)
def traps(e,v):
 for t,x in [(P,0),(D,1),(D,3),(D,4)]+[(B,i) for i in [1,2,5,6]]:
  l,r=exits(t,x) if t!=P else (1,6)
  for i,j in product(list(T)+[9+y for y in T],repeat=2):
   E=e+[(v,27+x),(27+l,9+i),(27+r,9+j)]+{B:[(27,31)],P:[],D:[(27,29)]}[t]
   if check(E):yield E
C=Counter()
for (u,v),(i,j),(x,y) in product(nn,opts,opts):
 e=[(0,4),(2,6),(9,13),(18,22),(u,9+i),(9+j,18+x),(18+y,v)]
 if not check(e):continue
 C['base']+=1
 w=18+alt(x,y)
 for z in T:
  assert not check(e+[(w,9+z)])
 assert not any(traps(e,w))
print(C)
assert C==Counter(base=72)
