"""Direct path and integer-set checks for the mixed route argument."""
from itertools import combinations, product
from collections import Counter


def paths(g, u, v):
    def walk(x, seen):
        if x == v:
            # Edges on the internal path plus the outgoing link.
            yield len(seen)
        else:
            for y in g[x] - seen:
                yield from walk(y, seen | {y})
    return set(walk(u, {u}))


def join(g, i, j):
    assert i != j and j not in g[i]
    g[i].add(j)
    g[j].add(i)


def ring(n):
    return [{(i-1) % n, (i+1) % n} for i in range(n)]


def heptagons():
    checked = Counter()
    for ab, cd in combinations(combinations(range(7), 2), 2):
        g = ring(7)
        if len(set(ab+cd)) != 4 or any(j in g[i] for i,j in [ab,cd]):
            continue
        for i,j in [ab,cd]:
            join(g,i,j)
        if any(len(g[i] & g[j]) >= 2 for i,j in combinations(range(7), 2)):
            checked['square'] += 1
            continue
        p = [i for i in range(7) if len(g[i]) == 2]
        for x in p:
            c = [paths(g,x,y) for y in p if x != y]
            assert all({4,5,6,7} <= t for t in c)
            assert any({3,4,5,6,7} <= t for t in c)
        checked['flexible'] += 1
    print(checked)



def example():
    g = ring(9)
    join(g,0,4)
    ports = iter([1,3,6,2,7,5,8])
    for k in range(3):
        b = len(g)
        h = ring(7)
        join(h,0,2)
        join(h,3,5)
        g.extend({b+j for j in row} for row in h)
        for j in ([1,4,6] if k==0 else [1,4]):
            join(g,next(ports),b+j)
    join(g,22,29)
    assert len(g)==30 and all(len(row)==3 for row in g)
    assert not any(len(g[i]&g[j])>1 for i,j in combinations(range(30),2))
    def walk(p):
        if len(p)==8:
            return p if p[0] in g[p[-1]] else None
        for v in sorted(g[p[-1]]-set(p)):
            ans=walk(p+[v])
            if ans:return ans
    cycle=next(c for v in range(30) if (c:=walk([v])))
    print('Example C8',cycle)


def nonagons():
    chords=[(i,(i+4)%9) for i in range(9)]
    good=0
    for k in range(5):
        for edges in combinations(chords,k):
            taken=set(sum(edges,()))
            if 0 in taken or len(taken)<2*k:continue
            g=ring(9)
            for i,j in edges:join(g,i,j)
            if any(paths(g,i,j)&{4,8} for i,j in edges):continue
            good+=1
            b={1,8}|{(2*i)%9 for i in (1,8) if i in taken}
            assert b-taken
            if edges:
                for t in b-taken:
                    assert any(c<=paths(g,0,t) for c in ({2,5,9},{2,6,9},{3,6,7,8}))
    print('Locally admissible nonagons',good)


def plus(s,w):
    return frozenset(x+int(d) for x in s for d in w)


def arithmetic():
    powers={4,8,16,32,64,128,256}
    A=['38','47','259','269','456789']
    B=['29','3678']
    missed=set()
    for parity in range(2):
        layer={(frozenset({0}),0)}
        for n in range(10):
            for s,k in layer:
                base=s
                for e in range(k+2):
                    t=base
                    for g in range(5):
                        for c in ['29','38','47','56','4567']:
                            if not e+g and (c!='4567' or not n):continue
                            if not powers & plus(t,c):
                                missed.add((tuple(sorted(s)),e,g,c))
                        t=plus(t,'34567')
                    base=plus(base,'4567')
            layer={(plus(s,w),k+(w=='29')) for s,k in layer for w in (B if (n+parity)%2 else A)}
    assert missed=={((0,),1,0,'56'),((2,9),1,0,'56'),((2,9),0,1,'56')}
    print('Remaining exceptions',sorted(missed))
    def D(x):return min(x%9,-x%9)
    def base(d):return plus(range(4,8),[d+1,10-d])
    for d in (2,3,4):
        s=base(d)|plus(base(d-1),'56')|plus(base(D(d+1)),'56')
        assert set(range(d+5,25-d))<=s
    for d in (1,2,3):
        s=base(d)|plus(base(4-d),'29')|plus(base(D(4+d)),'29')
        assert set(range(d+5,23+d))-{20 if d==3 else 0}<=s


if __name__=='__main__':
    star = ring(3)+[set() for _ in range(4)]
    for i in range(3):
        join(star,i,i+3)
        join(star,i+3,6)
    assert all(paths(star,i,j)=={3,4,5,6,7} for i,j in combinations([3,4,5],2))
    heptagons()
    nonagons()
    example()
    arithmetic()
