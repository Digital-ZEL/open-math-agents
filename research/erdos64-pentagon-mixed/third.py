from first import legal, distance, Counter
from itertools import permutations
C=Counter()
def visit(i,r,e):
 n=len(r)-1
 j=n-3
 x=j*9+4
 def targets(x,r,e,ks):
  for k in ks:
   if k==x//9:continue
   for y in range(k*9,k*9+r[k]):
    if (x,y) in e or (y,x) in e:yield y,r,e;continue
    f=e+[(x,y)]
    if legal(f,r):yield y,r,f
 def outside(x,r,e,used):
  yield from targets(x,r,e,set(range(j+1,len(r)))-set(used))
  if not any(x in link for link in e):
   for t in (7,9):yield len(r)*9,r+(t,),e+[(x,len(r)*9)]
 def exits(z,R,p):return [z//9*9+(z%9+h*distance(p,R[z//9]))%R[z//9] for h in [1,-1]]
 P=list(range(j+1))
 assert not any(targets(x,r,e,range(j)))
 for a,R,f in outside(x,r,e,[]):
  C['A']+=1
  for b,c in permutations(exits(a,R,0)):
   for _,_,g in targets(b,R,f,P):
    assert not any(targets(c,R,g,P))
  for b in exits(a,R,0):
   for z,S,g in outside(b,R,f,[a//9]):
    C['B']+=1
    p,q=exits(z,S,1)
    for _,_,h in targets(p,S,g,P+[a//9]):
     assert not any(targets(q,S,h,P+[a//9]))
    if (R[a//9],S[z//9])!=(7,9):continue
    # If another longest route is reached, its normalized C has contact 1.
    c=next(u for u in exits(a,R,0) if u!=b)
    if not legal(g+[(c,9*j+1)],S):continue
    raise AssertionError('A replacement suffix survived')
