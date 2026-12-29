"""Why the new test requires exact prefix equality."""
import json
from itertools import combinations
if not __debug__:raise RuntimeError('Enable assertions')
n,m,s,t,c,v,p,q=json.load(open('rows.json'))[0]
assert [n,m,s,t,c,v,p,q]==[13,4277382612043,62,1985,25,6,1,2]
E={(i,j) for j in range(11) for i in range(j) if m>>(j*(j-1)//2+i)&1}
assert len(E)==25
F=E|{(0,10),(6,10)}
assert E<F and len(F)==27
assert max(sum(x in e for e in F) for x in range(n))<8
assert all(not set(combinations(triple,2))<=F for triple in combinations(range(n),3))
J={0,6,7,8,9,11,12}
assert not any(set(e)<=J for e in F)
def bill(S):
 side={i for i in range(n) if S>>i&1}
 cost=sum((i in side)==(j in side) for i,j in F)
 price=min(len(side&J),1+len(J-side))
 return cost+8*price
assert p*bill(s)+q*bill(t)==18*(p+q)==54
print('Containment alone fails for these weights at equality 54')
