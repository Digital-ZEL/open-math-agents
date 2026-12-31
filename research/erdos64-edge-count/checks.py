"""Small tests for counting endpoint pairs and finding a frequency gap."""
from itertools import combinations,product
from math import gcd

def boundary(g,S):
    return set().union(*(g[i] for i in S))-S

def components(g,S):
    S=set(S)
    while S:
        q=[S.pop()]
        for i in q:
            new=g[i]&S
            S-=new
            q.extend(new)
        yield set(q)

def small_tests():
    # K6 core, two extra branch vertices originally with three neighbours.
    # A lost incident edge can turn one into a two-boundary side.
    core=set(range(6))
    V=set(range(8))
    count=sep=bad=0
    for A,B in product(combinations(core,3),repeat=2):
        for a,b in product(A,B):
            g={i:core-{i} for i in core}
            for i,P,x in [(6,A,a),(7,B,b)]:
                g[i]=set(P)-{x}
                for j in g[i]:g[j].add(i)
            F={6,7,a,b}
            sides=[set(u) for n in [1,2] for u in combinations(V,n)
                   if len(boundary(g,set(u)))==2]
            marked=[s for s in sides if s&F and not any(s<t for t in sides)]
            inside=set().union(*marked)
            pairs=[boundary(g,s) for s in marked]
            # For every small side, either endpoint in the side or
            # both endpoints in its boundary must cause exclusion.
            for s in sides:
                for i in V:
                    for j in g[i]:
                        if i>=j:continue
                        ends={i,j}
                        if not (ends&s or ends==boundary(g,s)):continue
                        sep+=1
                        assert ends&inside or ends in pairs
                        if not ends&inside:bad+=1
            count+=1
    assert bad>0
    print('graphs, separator checks, missed without pair rule',count,sep,bad)

def star_test(d):
    # Wheel plus a vertex with neighbours hub,0,1. Delete its edge
    # to 1. Its remaining boundary is hub,0.
    hub=d
    g={i:{(i-1)%d,(i+1)%d,hub} for i in range(d)}
    g[hub]=set(range(d))
    g[d+1]={hub,0}
    for i in (hub,0):g[i].add(d+1)
    assert boundary(g,{d+1})=={hub,0}
    assert len(list(components(g,set(g)-{hub,0})))==2
    spokes=[{hub,i} for i in range(d)]
    assert sum(e=={hub,0} for e in spokes)==1
    assert all(hub in e for e in spokes)
    print('spokes, lost by marking hub, lost by pair rule',d,d,1)

def gaps():
    trials=0
    for counts in product(range(5),repeat=7):
        if max(counts)<4:continue
        gs=[gcd(*(i for i,c in enumerate(counts,1) if c>=j))
            for j in range(1,5)]
        assert any(x==y for x,y in zip(gs,gs[1:]))
        for j,(x,y) in enumerate(zip(gs,gs[1:]),1):
            assert y%x==0
            if x==y:assert all(i%x==0 for i,c in enumerate(counts,1) if c>=j)
        trials+=1
    assert [1,2,4,8]==[gcd(*(2**i for i in range(j,4))) for j in range(4)]
    print('frequency profiles',trials)

small_tests()
star_test(1000)
gaps()
