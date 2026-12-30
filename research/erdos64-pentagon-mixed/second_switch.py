from first import run, legal, distance, Counter, product, verified
import third
rows=run()
back=set()
C=Counter()
def analyze(i,r,L,u,v,pre):
 n=len(r)-1
 # pad missing part of prefix
 t=len(pre); r=pre+r; i-=t;n+=t
 D=lambda j,x:distance(i+j,x)
 d=lambda j:D(j,r[j])
 E=[(9*k,9*(k+1)+d(k+1)) for k in range(n-1)]+[(x+9*t,y+9*t) for x,y in L+[(u,v)]]
 if not legal(E,r):return
 a=(n-2)*9+2*d(n-2)
 def targets(x,e,r,upto):
  for z in range(9*upto):
   if z%9>=r[z//9] or x//9==z//9:continue
   link=(x,z) if not (z,x) in e else (z,x)
   if link in e:yield e,z
   elif legal(e+[link],r):yield e+[link],z
 def nextcell(x,e,r,upto):
  for f,z in targets(x,e,r,len(r)):
   if z//9<upto:continue
   yield f,z,r
  for m in [7,9]:
   z=len(r)*9
   if legal(e+[(x,z)],r+(m,)):yield e+[(x,z)],z,r+(m,)
 def turns(z,r,j):
  return [z//9*9+(z%9+h*D(j,r[z//9]))%r[z//9] for h in [1,-1]]
 for f,z in targets(a,E,r,n-2):
  assert n>=4 and (i+n)%6==2 and r[-4:]==(7,7,9,7)
  # D,C,A,B,Z with C at n-3.
  assert u+9*t==9*(n-1)+4 and v+9*t==9*(n-2)+6
  assert z==9*(n-3)+3
  assert L[1][1]//9+t==n-4 and L[2][1]+9*t==9*(n-1)+7
  C['back']+=1
  assert all(x>=9*(n-4) and y>=9*(n-4) for x,y in f[n-4:])
  back.add((4,r[-5:],tuple((x-9*(n-4),y-9*(n-4)) for x,y in f[n-4:])))
 for f,z,R in nextcell(a,E,r,n-1):
  C['first']+=1
  for l,b1 in enumerate(turns(z,R,n-1)):
   b2=turns(z,R,n-1)[1-l]
   for g,ret in targets(b1,f,R,n-1):
    for h,ret2 in targets(b2,g,R,n-1):
     raise AssertionError((h,R))
    for h,y,S in nextcell(b2,g,R,n-1):
     if y//9==z//9:continue
     c1,c2=turns(y,S,n)
     for h1,r1 in targets(c1,h,S,len(S)):
      if r1//9>=n-1 and r1//9!=z//9:continue
      for h2,r2 in targets(c2,h1,S,len(S)):
       if r2//9>=n-1 and r2//9!=z//9:continue
       # The original prefix already has the exceptional pair of links.
       assert n>=4 and (i+n-1)%6==5
       assert r[n-1]==9
       assert u+9*t==9*(n-1)+6 and v+9*t==9*(n-2)+2
       C['exception']+=1
for row in rows:
 for k in range(9-len(row[1])):
  for pre in product((7,9),repeat=k):analyze(*row,pre)
print(C)

print(verified)
assert len(back)==4 and C==Counter(first=2540,exception=72,back=60)
for i,r,f in back:
 for k in range(5):
  for pre in product((7,9),repeat=k):
   R=pre+r
   E=[(9*j,9*(j+1)+distance(i-k+j+1,R[j+1])) for j in range(k)]+[(x+9*k,y+9*k) for x,y in f]
   if legal(E,R):third.visit(i-k,R,E)
print(third.C)
assert third.C==Counter(A=248,B=992)
