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
    for k in range(3):
        b = len(g)
        h = ring(7)
        join(h,0,2)
        join(h,3,5)
        g.extend({b+j for j in row} for row in h)
        for i,j in enumerate([1,4,6]):
            join(g,k+3*i,b+j)
    assert len(g) == 30 and all(len(row)==3 for row in g)
    def walk(p):
        if len(p) == 8:
            return p if p[0] in g[p[-1]] else None
        for v in sorted(g[p[-1]] - set(p)):
            result = walk(p+[v])
            if result:
                return result
    cycle = next(c for v in range(30) if (c:=walk([v])))
    print('C8:',cycle)


def hit(w):
    totals = {0}
    for word in w:
        totals = {x+int(d) for x in totals for d in word}
    return any(t >= 4 and t & (t-1) == 0 for t in totals)


def arithmetic():
    misses=set()
    for n in range(6):
        for parity in [0,1]:
            for w in product(*[('29',) if (j+parity)%2 else ('38','47') for j in range(n)]):
                for e,g,y in product(range(n+2),range(6),['29','38','47','56','4567']):
                    if e+g==0 and (not n or y!='4567'):
                        continue
                    if not hit(w+('4567',)*e+('34567',)*g+(y,)):
                        misses.add((w,e,g,y))
    assert misses=={((),1,0,'56'),(('29',),1,0,'56'),(('29',),0,1,'56'),(('47',),2,0,'56')}
    print('Exceptions:',sorted(misses))
    for i in ('47','56'):
        assert hit(['4567','56',i])
    for i in ('29','38'):
        assert hit([i,'29','4567','4567','56'])
    assert hit(['4567','29'])


if __name__=='__main__':
    heptagons()
    example()
    arithmetic()
