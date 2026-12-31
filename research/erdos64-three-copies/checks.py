"""Finite checks of the three-copy argument. Run with Python 3."""
from itertools import combinations, product
from math import gcd

def paths(adj,start,end):
    def walk(path):
        if path[-1]==end:
            yield path
        else:
            for v in adj[path[-1]]-set(path):
                yield from walk(path+[v])
    yield from walk([start])

def cycles(adj):
    for x in adj:
        for a,b in combinations(adj[x],2):
            if min(a,b)<=x:continue
            sub={i:{j for j in adj[i] if j>x} for i in adj if i>x}
            for p in paths(sub,a,b):
                yield [x]+p

def clone_check():
    # x=0, y=1, hub=2. Enumerate connected sides on 2 or 3 internal
    # vertices. Duplicate each admissible side three times.
    cases=hits=both=one=0
    for r in (2,3):
        I=list(range(3,r+3))
        edges=[e for e in combinations(range(3+r),2) if e[1]>=3]
        for mask in range(1<<len(edges)):
            A={i:set() for i in range(3+r)}
            for i,(a,b) in enumerate(edges):
                if mask>>i&1:A[a].add(b);A[b].add(a)
            if not all(A[i] for i in range(3)):continue
            if sum(len(A[i]&set(I)) for i in I)<2*(r-1):continue
            W={len(p)-1 for p in paths(A,0,1) if 2 not in p}
            if W!={3}:continue
            cases+=1
            B={i:set() for i in range(3+3*r)}
            for t in range(3):
                for u in I:
                    for v in A[u]:
                        a,b=u+t*r,v+t*r if v>=3 else v
                        B[a].add(b);B[b].add(a)
            assert min(len(B[i]) for i in range(3))>=3
            for C in cycles(B):
                n=len(C)
                if n&(n-1) or len({(i-3)//r for i in C if i>=3})<=1:continue
                hits+=1
                assert 2 in C
                i=C.index(2)
                C=C[i:]+C[:i]
                poles=[j for j,x in enumerate(C) if x in (0,1)]
                assert poles
                if len(poles)==2:
                    assert poles[1]-poles[0] in W
                    both+=1
                else:one+=1
                assert poles[0]+n-poles[-1]+(3 if len(poles)==2 else 0)==n
    assert one and both
    print('pieces, crossing powers, one pole, both poles',cases,hits,one,both)

def arithmetic():
    cases=0
    for g in range(3,101):
        if g%4==0 or g&(g-1)==0:continue
        odd=g//gcd(2,g)
        period=next(t for t in range(1,odd+1) if pow(2,t,odd)==1)
        for e in range(2,10):
            assert pow(2,e+period,2*g)==pow(2,e,2*g)
        for w,j,l in combinations(range(g,10*g,g),3):
            for t in range(4):
                c=2*g*t
                x,y=l-j,j-w
                assert (2*x+c)%(2*g)==(2*y+c)%(2*g)==0
                assert (x+y+c+(2*j-l)-w)%(2*g)==0
                cases+=1
    for legs in product(range(10),repeat=3):
        assert any((x+y)%2==0 for x,y in combinations(legs,2))
    assert {pow(2,e,48) for e in range(4,100)}=={16,32}
    assert 4 not in {16,32}
    print('transfer checks, parity triples',cases,1000)
clone_check()
arithmetic()
