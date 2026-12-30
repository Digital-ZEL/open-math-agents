"""Cover every ternary size vector by checked relabelings of exact witnesses."""
from itertools import product
from math import lcm
from flex import search
from rotate import H
if not __debug__:raise RuntimeError('enable assertions')
perms=[[(k*i+r)%13 for i in range(13)] for k in [1,5,8,12] for r in range(13)]
for p in perms:
    assert sorted(p)==list(range(13))
    assert {tuple(sorted((p[i],p[j]))) for i,j in H}==set(H)
seen=bytearray(3**13)
count=0
for num,m in enumerate(product(range(3),repeat=13)):
    if seen[num]:continue
    w=search(m,{(i,j):m[i]*m[j] for i,j in H})
    assert w is not None,m
    # Clear denominators and check every unordered pair via a separate adjacency predicate.
    den=lcm(*(v.denominator for v in w))
    y=[int(v*a*den) for v,a in zip(w,m)]
    assert all(0<=v<=1 for v in w) and all(v*a*den==z for v,a,z in zip(w,m,y))
    assert 2*sum(y)==sum(m)*den
    assert 50*sum(y[i]*y[j] for i in range(13) for j in range(i) if i-j in (1,5,8,12))<=(sum(m)*den)**2
    count+=1
    for p in perms:
        idx=0
        for i in p:idx=3*idx+m[i]
        seen[idx]=1
    assert seen[num]
assert all(seen)
print(count,'representatives,',sum(seen),'ternary vectors verified')
