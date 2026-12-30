"""Isolate simultaneous arithmetic exceptions before adding the route context."""
from first import *
bad=[]
for a in (7,9):
 for u in [1,*range(3,a)]:
  for m in (2,3):
   for rims in product((7,9),repeat=m):
    costs={x+y for h,k in [(0,0),(2,3)] for x in (1+abs(u-h),1+a-abs(u-h)) for y in (5-k,6+k)}
    for j,t in enumerate(rims):
     d=distance(j,t)
     costs={x+y for x in costs for y in (1+d,t+1-d)}
    if not costs&{4,8,16,32,64,128}:
     assert a==9
     bad.append((u,rims))
assert bad==[(4,(7,9,9)),(6,(7,9)),(7,(7,9))]
for v,t in bad:
 for w,other in bad:
  r=(9,9)+t
  e=[(0,9),(2,12),(13,18)]+[(9*(j+2)+distance(j,l),9*(j+3) if j+1<len(t) else v) for j,l in enumerate(t)]
  assert legal(e,r)
  C=Counter()
  def go(j,R,e,u,used):
   if j==len(other):
    y=(2-w)%9
    f=e if (u,y) in e or (y,u) in e else e+[(u,y)]
    C['final']+=1
    if legal(f,R):
     assert (v,w) in [(6,7),(7,6)] and len(R)==6
     C['miss']+=1
    return
   l=other[j]
   for k in range(2,len(R)+1):
    if k in used or k<len(R) and R[k]!=l:continue
    for z in range(l) if k<len(R) else [0]:
     y=k*9+z
     f=e if (u,y) in e or (y,u) in e else e+[(u,y)]
     S=R if k<len(R) else R+(l,)
     if not legal(f,S):continue
     for h in [1,-1] if k<len(R) else [1]:
      go(j+1,S,f,9*k+(z+h*distance(j,l))%l,used|{k})
  go(0,r,e,17,set())
  print(v,w,C)
