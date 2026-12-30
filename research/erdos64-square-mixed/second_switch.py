from first import *
from paired import safe,checks
def outside(x,r,e,j,used):
 for y,f in ends(x,e,r,set(range(j+1,len(r)))-set(used)):
  yield y,r,f
 if all(x not in p for p in e):
  for t in (7,9):yield 9*len(r),r+(t,),e+[(x,9*len(r))]
def switches(i,r,e,n):
 j=n-2
 x=9*j+2*distance(i+j,r[j])
 P=list(range(j+1))
 for y,f in ends(x,e,r,P):yield 'early',r,f
 for y,R,f in outside(x,r,e,j,[]):
  a,b=options(y,R,i+j+1)
  for u,g in ends(a,f,R,P):
   for v,h in ends(b,g,R,P):yield 'both',R,h
  for c,d in [(a,b),(b,a)]:
   for u,g in ends(c,f,R,P):
    for z,S,h in outside(d,R,g,j,[y//9]):
     p,q=options(z,S,i+n)
     for v,l in ends(p,h,S,P+[y//9]):
      for w,m in ends(q,l,S,P+[y//9]):yield 'full',S,m
  # Both exits leading to the same replacement terminal.
  if (i+n)%6 in (1,5):
   for z,S,g in outside(a,R,f,j,[y//9]):
    for v,l in ends(b,g,S,[z//9]):
     p,q=options(z,S,i+n)
     for _,m in ends(p,l,S,P+[y//9]):
      for _,F in ends(q,m,S,P+[y//9]):yield 'same',S,F
  if (i+n)%6==0 and R[y//9]==9 and n>=4 and r[n-4:n-1]==(9,9,7):
   for z,S,h in outside(a,R,f,j,[y//9]):
    if S[z//9]!=7:continue
    for v,T,l in outside(b,S,h,j,[y//9,z//9]):
     if T[v//9]!=7:continue
     for k,k2 in [(n-4,n-3),(n-3,n-4)]:
      for p,g in ends(options(z,T,0)[0],l,T,[k]):
       for q,m in ends(options(z,T,0)[1],g,T,[k]):
        for u,w in ends(options(v,T,0)[0],m,T,[k2]):
         for t,F in ends(options(v,T,0)[1],w,T,[k2]):yield 'new',T,F
def allrows(initial):
 for kind,i,r,e,n in initial:
  for h in range(8-n):
   for pre in product((7,9),repeat=h):
    R=pre+r
    E=[(9*k,9*(k+1)+distance(i-h+k+1,R[k+1])) for k in range(h)]+[(x+9*h,y+9*h) for x,y in e]
    if legal(E,R):yield kind,i-h,R,E,n+h

def main():
 initial=run()
 assert all((i+n)%6 in (1,5) for k,i,r,e,n in initial if k=='reentry')
 C=Counter()
 back=set()
 for kind,i,r,e,n in allrows(initial):
  C['trials']+=1
  for k,R,f in switches(i,r,e,n):
   # Each minimal suffix is also examined without extra prefix cells.
   if min(x for link in f[n:] for x in link)>=9:continue
   C[k,(i+n)%6]+=1
   if k=='full' and (i+n)%6==0:
    assert r[n-1]==9
    safe(r,e,n-2,n-1,3,6)
   elif k=='early' and (i+n)%6==1:
    assert r[n-2]==9
    safe(R,f,n-3,n-2,3,6)
   elif k=='early' and (i+n)%6==2:
    assert n>=4 and r[n-3]==7 and f[-1]==(9*(n-2)+2,9*(n-3)+3)
    back.add((i,R,tuple(f),n))
   else:raise AssertionError((kind,i,r,e,n,k,R,f))
 print(C,checks,len(back),flush=True)
 assert len(back)==8 and C==Counter({"trials":6588,("full",0):32,("early",1):4,("early",2):8})
 from third import go
 for i,r,e,n in back:
  for h in range(9-n):
   for pre in product((7,9),repeat=h):
    R=pre+r
    E=[(9*k,9*(k+1)+distance(i-h+k+1,R[k+1])) for k in range(h)]+[(x+9*h,y+9*h) for x,y in e]
    if legal(E,R):
     C['third']+=1
     assert not any(go(i-h,R,E,n+h))
 print(C,verified)
if __name__=='__main__':main()
