"""Exhaustive ordered-region checks. Standard library, assertions enabled."""
from itertools import combinations
from collections import Counter

def regions(n):
    t=n-1
    edges=[(i,j) for i,j in combinations(range(n),2) if (i,j)!=(0,t)]
    counts=Counter()
    for mask in range(1<<len(edges)):
        before=[[] for _ in range(n)]
        after=[[] for _ in range(n)]
        for i,(x,y) in enumerate(edges):
            if mask>>i&1:
                before[y].append(x)
                after[x].append(y)
        if any(not before[i] or not after[i] or
               (t not in after[i] and len(before[i])+len(after[i])<3)
               for i in range(1,t)):
            continue
        v=next((i for i in range(1,t) if len(before[i])>=2),None)
        if v is None:
            continue
        u=before[v][-1]
        assert u>0 and len(before[u])==1
        y=next(i for i in after[u] if i!=v)
        def prefix(i):
            return (0,) if i==0 else prefix(before[i][0])+(i,)
        def suffix(i):
            return (t,) if i==t else (i,)+suffix(after[i][0])
        p=prefix(u)
        q=prefix(before[v][0])+(v,)
        r=(u,)+suffix(y)
        s=suffix(v)
        paths=[p+r[1:],q+r,q+s[1:],p+s]
        for path in paths:
            assert path[0]==0 and path[-1]==t and len(path)==len(set(path))
            assert all(max(a,b) in after[min(a,b)] for a,b in zip(path,path[1:]))
        assert paths[0][-2]==paths[1][-2] and paths[2][-2]==paths[3][-2]
        d=len(q)-len(p)
        assert len(paths[1])-len(paths[0])==1+d
        assert len(paths[3])-len(paths[2])==1-d
        counts[d]+=1
    return counts

totals=Counter()
for n in range(4,8):
    found=regions(n)
    print(n,sum(found.values()),sorted(found.items()))
    totals.update(found)
assert 0 in totals and any(abs(x)>1 for x in totals)

# Missing lower degree at a nonexit can destroy the local conclusion.
# A six-cycle with root at 0 and only exit at 3 has equal arc lengths.
def arc_options(n,exits):
    return {i:{i,n-i} for i in exits}
def changes(options):
    return {a-b for group in options.values() for a in group for b in group}
plain=changes(arc_options(6,[3]))
assert all(a+b!=2 for a in plain for b in plain)
# Four-cycle with exits 1 and 3 gives {0,2,-2} at each exit.
# Distinct differences may fail to sum to two when roles are fixed.
assert (1+2)+(1-3)!=2

# End-to-end example. A single connector joins exits on two copies
# of a rooted triangle, and the root itself is shared.
def cycle_lengths(edges):
    g={}
    for a,b in edges:
        g.setdefault(a,set()).add(b)
        g.setdefault(b,set()).add(a)
    def walk(path):
        for v in g[path[-1]]:
            if v==0 and len(path)>=3:
                yield len(path)
            elif v not in path:
                yield from walk(path+[v])
    return set(walk([0]))
triangles=[(0,1),(1,2),(2,0),(0,3),(3,4),(4,0)]
assert cycle_lengths(triangles)=={3}
assert cycle_lengths(triangles+[(1,5),(5,6),(6,3)])=={3,5,6,7}
print('Control with a gap of two but no power-of-two cycle passed')
