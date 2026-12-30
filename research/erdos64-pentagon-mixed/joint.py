"""The two extra exits cannot both have exceptional returns."""
from first import legal, distance, product, Counter
bad=[]
for a in (7,9):
 for u in [1,*range(3,a)]:
  for rims in product((7,9),repeat=3):
   costs={x+y for h,k in [(0,0),(2,3)] for x in (1+abs(u-h),1+a-abs(u-h)) for y in (5-k,6+k)}
   for j,t in enumerate(rims):
    d=distance(j,t)
    costs={x+y for x in costs for y in (1+d,t+1-d)}
   if not costs&{4,8,16,32,64,128}:
    assert sum(1<<x for x in costs)==2323574034432
    bad.append((a,u,rims))
assert bad==[(9,4,(7,9,9))]
r=(9,9,7,9,9)
E=[(0,9),(2,12),(13,18),(19,27),(29,36),(37,4)]
assert legal(E,r)
C=Counter()
def go(j,R,e,u,used):
 if j==5:
  f=e if (u,7) in e or (7,u) in e else e+[(u,7)]
  C['final']+=1
  assert not legal(f,R)
  return
 t=r[j]
 for k in range(2,len(R)+1):
  if k in used or k<len(R) and R[k]!=t:continue
  for z in range(t) if k<len(R) else [0]:
   y=k*9+z
   f=e if (u,y) in e or (y,u) in e else e+[(u,y)]
   S=R if k<len(R) else R+(t,)
   if not legal(f,S):continue
   for h in [1,-1] if k<len(R) else [1]:
    go(j+1,S,f,9*k+(z+h*distance(j-2,t))%t,used|{k})
go(2,r,E,17,set())
print(bad,C)
