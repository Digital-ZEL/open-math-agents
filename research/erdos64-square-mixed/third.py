from first import *
from second_switch import outside
def go(i,r,e,n):
 j=n-3
 x=j*9+4
 P=list(range(j+1))
 for y,f in ends(x,e,r,P):yield 'early',r,f
 for a,R,f in outside(x,r,e,j,[]):
  b,c=options(a,R,0)
  for _,g in ends(b,f,R,P):
   for _,h in ends(c,g,R,P):yield 'one',R,h
  for b,c in [(b,c),(c,b)]:
   for z,S,g in outside(b,R,f,j,[a//9]):
    p,q=options(z,S,1)
    for _,h in ends(p,g,S,P+[a//9]):
     for _,l in ends(q,h,S,P+[a//9]):yield 'two',S,l
    if (c,9*j+1) in g or (9*j+1,c) in g or legal(g+[(c,9*j+1)],S):yield 'long',S,g
