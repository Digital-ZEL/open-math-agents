"""Exact expectations on small decorated cores, and arithmetic boundary tests."""
from itertools import combinations, product
from fractions import Fraction as F

def check(n,E):
    V=set(range(n))
    deg=[sum(i in e for e in E) for i in V]
    if min(deg)<3:return 0
    W={e:2+(e[0]+3*e[1])%4 for e in E}
    A={i:1+i%3 for i in V}
    edges=[]
    for i in V:
        for j in range(1,A[i]):edges.append((i,('leaf',i,j)))
    for (i,j),w in W.items():
        path=[i]+[(i,j,k) for k in range(w)]+[j]
        edges.extend(zip(path,path[1:]))
    X=B=X2=0
    for bits in product((0,1), repeat=n):
        S={i for i in V if bits[i]}
        weight=2**len(S)*5**(n-len(S))
        cut=S|{('leaf',i,j) for i in S for j in range(1,A[i])}
        for (i,j),w in W.items():
            if i in S or j in S:cut.update((i,j,k) for k in range(w))
        outside={b if a in cut else a for a,b in edges if (a in cut)!=(b in cut)}
        assert outside=={j for j in V-S if any(j in e and S.intersection(e) for e in E)}
        X+=weight*len(cut)
        X2+=weight*len(cut)**2
        B+=weight*len(outside)
    q=F(5,7)
    assert F(X,7**n)==(1-q)*sum(A.values())+(1-q*q)*sum(W.values())
    assert F(B,7**n)==sum(q*(1-q**d) for d in deg)<=F(2180,7203)*len(E)
    assert F(X2,7**n)-F(X,7**n)**2<=sum((A[i]+sum(W[e] for e in E if i in e))**2 for i in V)
    return 1

count=0
for n in range(4,7):
    pairs=list(combinations(range(n),2))
    for bits in product((0,1),repeat=len(pairs)):
        E=[e for e,b in zip(pairs,bits) if b]
        count+=check(n,E)
print('decorated cores',count)
q=F(5,7)
assert q*(1-q**2)>2*F(1090,7203)  # degree two breaks the estimate
assert 1-F(7,10)**2>F(1,2)  # selecting with probability 0.30 exceeds mass budget
for d in range(3,1001):
    assert q*(1-q**d)<=d*F(1090,7203)
for m in [2**i for i in range(32)]:
    k=(3528*(3*m-1)-1+2179)//2180
    assert 4*m<=k and 97*max(m-3,0)<=20*k
    if m==4: assert k==18
    assert (k<=17)==(m<4)
print('degree bounds and cutoffs passed')
