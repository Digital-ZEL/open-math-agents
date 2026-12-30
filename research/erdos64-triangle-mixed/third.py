from second_switch import *
def go(i,r,e,n):
 j=n-3
 phase=(i+n)%6
 d=distance(i+j,r[j])
 x=j*9+2*d
 P=list(range(j+1))
 for y,f in ends(x,e,r,P):yield 'early',r,f
 for a,R,f in outside(x,r,e,j,[]):
  b,c=options(a,R,phase-2)
  for _,g in ends(b,f,R,P):
   for _,h in ends(c,g,R,P):yield 'one',R,h
  for b,c in [(b,c),(c,b)]:
   for z,S,g in outside(b,R,f,j,[a//9]):
    p,q=options(z,S,phase-1)
    for _,h in ends(p,g,S,P+[a//9]):
     for _,l in ends(q,h,S,P+[a//9]):yield 'two',S,l
    if phase==1:targets=[9*j+4] if (S[a//9],S[z//9])==(9,7) else []
    else:
     targets=[9*j+1] if r[j]==7 else []
     if S[a//9]==9:targets+=list(range(9*j-8,9*j-9+r[j-1]))
    for u in targets:
     if (c,u) in g or (u,c) in g or legal(g+[(c,u)],S):yield 'long',S,g+[(c,u)]
