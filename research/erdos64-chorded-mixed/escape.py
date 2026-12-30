"""Check the additional J rule. No dependence on mixed.so."""
from verify import *
from regions import ts
from functools import cache
from collections import Counter

neutral=[S[0],S[2]]
extra=[(2,7,9,12),(5,8,9,10,13),(4,8,9,10,14),(4,5,6,9,11,14),
       (3,6,10,11),(5,7,8,10,11,13),(4,5,9,10)]
normal=[a,f,g]+X+S+[V,L,U]
counts=Counter()

def strong(s):
    return any(set(range(i,2*i+3))<=s for i in s if i>=3)

def surround(s,n=0):
    if strong(s):return
    assert n<4
    assert all(power(add(s,y)) for y in Y|Yt)
    for x in normal+[p,q]+extra:surround(add(s,x),n+1)

def misses(s,h=0,w=()):
    if strong(s):return
    assert len(w)<9
    for y in J:
        if not power(add(s,y)):yield w,y
    for x in normal+[W[h]]:
        yield from misses(add(s,x),(h+1)%3 if x==W[h] else 0,w+(x,))

@cache
def bad(z):return list(misses(frozenset(z)))

def cycle(edges):
    # Look for a path on 4, 8 or 16 vertices before adding the last link.
    G=[{i-i%7+(i+t)%7 for t in (-1,1)} for i in range(49)]
    def visit(i,seen):
        if i==v:return len(seen) in (4,8,16)
        return len(seen)<16 and any(visit(j,seen|{j}) for j in G[i]-seen)
    for u,v in edges:
        if visit(u,{u}):return True
        G[u].add(v)
        G[v].add(u)
    return False

def union(edges,tasks,n=4):
    # Rims 0,1 form the preceding J, 2,3 the current J.
    # Extra rims can coincide. The same matching edge may be reused.
    if not tasks:
        counts['unions']+=1
        assert cycle(edges),edges
        return
    u,choices=tasks[0]
    for v,w in choices:
        assert w in ((),(p,),(a,))
        def insert(links,m):
            new=edges|links
            if len({i for e in new for i in e})==2*len(new):
                union(new,tasks[1:],m)
        if not w:insert({(v,u)},n)
        else:
            assert n<=6
            for r0 in range(4,n+1):
                for j in (range(7) if r0<n else [0]):
                    for d in ((1,-1) if r0<n else [1]):
                        insert({(u,7*r0+j),(v,7*r0+(j+d)%7)},max(n,r0+1))

def run():
    for z in extra:
        assert max(z)>=2*min(z) and max(j-i for i,j in zip(z,z[1:]))<=5
        for t in neutral:surround(add(t,z))
    for k,row in enumerate(pair):
        for x in ps[k]:
            opts=[(j,z) for (i,j),z in row.items() if i==x and usable(k,j)]
            ordinary=[j for j,z in opts if z in S]
            assert ordinary
            if any(z in S and z not in neutral for j,z in opts):continue
            if len(set(j//7 for j in ordinary))<len(ordinary):continue
            for h,prev in enumerate(pair):
                for b in ps[h]:
                    if not usable(h,b) or not any(j==b and z in neutral for (i,j),z in prev.items()):continue
                    tasks=[]
                    for j,z in opts:
                        if z in extra:
                            choices=[(l,w) for w,y in bad(z) for (i,l),v in prev.items() if b==i and y==v]
                            tasks.append((14+j,choices))
                    assert tasks
                    if any(not c for u,c in tasks):
                        counts['directly safe']+=1
                        continue
                    counts['joint tests']+=1
                    assert len(tasks)<=3
                    links={(i,7+j) for i,j in ts[h]}|{(14+i,21+j) for i,j in ts[k]}|{(b,14+x)}
                    union(links,tasks)
    print(counts)
if __name__=='__main__':run()
