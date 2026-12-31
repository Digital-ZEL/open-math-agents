"""Small exact checks for the incidence LP and the parity argument."""
from fractions import Fraction as F
from itertools import combinations, product

def basis(cols):
    # Solve a square basis with RHS (0,...,0,1).
    n=len(cols)
    a=[list(map(F,row))+[F(i==n-1)] for i,row in enumerate(zip(*cols))]
    for i in range(n):
        p=next((j for j in range(i,n) if a[j][i]),None)
        if p is None:return None
        a[i],a[p]=a[p],a[i]
        a[i]=[v/a[i][i] for v in a[i]]
        for j in range(n):
            if j!=i:a[j]=[x-a[j][i]*y for x,y in zip(a[j],a[i])]
    return [row[-1] for row in a]

def optimum(records):
    d=len(records[0])
    cols=[tuple(x)+(1,) for x in records]+[
        tuple(s*int(i==j) for i in range(d))+(0,) for j in range(d) for s in (-1,1)]
    best=None
    for I in combinations(range(len(cols)),d+1):
        sol=basis([cols[i] for i in I])
        if sol is None or min(sol)<0:continue
        val=sum((x for i,x in zip(I,sol) if i>=len(records)),F(0))
        assert val.denominator<=6**(d+1)
        if best is None or val<best:best=val
    return best

def lp_tests():
    # Stars have positive sign, edges negative. One type alone cannot
    # cancel a mandatory stub of the other type.
    assert optimum([(3,0),(0,3),(-1,-1)])==0
    assert optimum([(3,0),(-1,-1)])==F(3,4)
    stars=[(x,n-x) for n in (3,4,5) for x in range(n+1)]
    edges=[(-x,x-2) for x in range(3)]
    count=0
    for A,B in combinations(stars,2):
        for E in edges:
            z=optimum([A,B,E])
            # Independent criterion: the first-coordinate proportion
            # of E must be between the two star proportions.
            lo,hi=sorted(F(s[0],sum(s)) for s in (A,B))
            assert (z==0)==(lo<=F(E[0],sum(E))<=hi)
            assert z==0 or z>=F(1,216)
            count+=1
    print('two-star supports',count)

def toy(g,i):
    # Three paths between two stars with one hub access per path.
    # This tests splicing and residues, not minimum degree.
    graph={}
    def add(x,y):
        graph.setdefault(x,set()).add(y)
        graph.setdefault(y,set()).add(x)
    for j in range(3):
        path=['x']+[(j,t) for t in range(1,g)]+['y']
        for x,y in zip(path,path[1:]):add(x,y)
        add('hub',path[i])
    lengths=set()
    def dfs(x,S):
        for y in graph[x]:
            if y=='hub' and len(S)>=3:lengths.add(len(S))
            if y not in S:dfs(y,S|{y})
    dfs('hub',{'hub'})
    assert lengths=={2+2*i,2+2*(g-i),2+2*g}
    return {x for x in lengths if x&(x-1)==0}

def residues():
    assert toy(96,31)=={64}
    assert toy(96,1)=={4}
    assert 4 not in {pow(2,j,192) for j in range(6,50)}
    assert {pow(2,j,192) for j in range(6,50)}=={64,128}
    tests=0
    for g in (12,24,48,96,160,192,384):
        for n in range(1,8):
            for bits in product((0,1),repeat=n+1):
                d=sum(x^y for x,y in zip(bits,bits[1:]))
                assert (d*g)%(2*g)==g*(bits[0]^bits[-1])
                for base in (0,1):
                    assert (d*g)%(2*g) in {(base*g)%(2*g),((base+1)*g)%(2*g)}
                tests+=1
    print('parity paths',tests,'toy power sets',toy(96,31),toy(96,1))

lp_tests()
residues()
