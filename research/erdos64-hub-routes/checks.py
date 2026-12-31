"""Local tests only. No asymptotic expansion hypothesis is simulated."""
from itertools import combinations, product, permutations
from collections import Counter
methods=Counter()

def routes():
    count=last=0
    for e,a,b,h,p in product(range(12),range(0,12,2),range(0,12,2),range(12),(4,8)):
        x=2*h+2*e+b
        y=2*h+4*e+2*b+a
        z=4*e+2*a+2*b
        assert z%4==0 and z+2*x==2*y
        first=any((v+i-t)%6==0 for v,t in [(x,p),(y,2*p)] for i in [0,2])
        last+=not first
        assert first or (z-2*p)%6==0
        count+=1
    assert last
    print('residue cases, rectangle needed',count,last)
    # Without parity of the intervening tree paths the rectangle can fail mod 4.
    assert (4*2+2*1+2*2)%4==2

def connected(g,removed):
    v=next(x for x in g if x!=removed)
    q=[v]
    seen={v}
    for u in q:
        for w in g[u]-seen-{removed}:
            seen.add(w)
            q.append(w)
    return len(seen)==len(g)-1

def paths(g,x,y,seen):
    if x==y:
        yield len(seen)-1
    else:
        for v in g[x]-seen:
            yield from paths(g,v,y,seen|{v})

def constructive(g,B):
    keep=set(g)-B
    edge={}
    for u in keep:
        for y in g[u]:
            p=[u,y]
            while p[-1] in B:
                nxt,=g[p[-1]]-{p[-2]}
                p.append(nxt)
            t=p[-1]
            assert u!=t and len(p)<=4
            if u>t:
                continue
            if (u,t) in edge:
                d=abs(len(p)-len(edge[u,t]))
                assert d in (1,2)
                methods['parallel']+=1
                return 2*d
            edge[u,t]=p
            edge[t,u]=p[::-1]
    for middle in permutations(keep-{0,1}):
        order=(0,)+middle+(1,)
        after={x:[y for y in order[i+1:] if (x,y) in edge] for i,x in enumerate(order)}
        before={x:[y for y in order[:i] if (x,y) in edge] for i,x in enumerate(order)}
        if all(after[x] and before[x] for x in middle):
            break
    else:
        raise AssertionError('st order')
    longest={0:[0]}
    for x in order[1:]:
        longest[x]=max((longest[y]+[x] for y in before[x]),key=len)
    p=longest[1]
    i=next(i for i in range(1,len(p)-1) if len(before[p[i]])>=2)
    x,y=p[i-1:i+1]
    assert x!=0 and len(after[x])>=2
    def segment(u,neighbours,skip):
        path=[u]
        while neighbours[path[-1]]:
            a=path[-1]
            b=next(v for v in neighbours[a] if v!=skip)
            path+=edge[a,b][1:]
        return path
    px=segment(x,before,y)[::-1]
    py=segment(y,before,x)[::-1]
    sx=segment(x,after,y)
    sy=segment(y,after,x)
    routes=[px+sx[1:],py+sy[1:],px+edge[x,y][1:]+sy[1:],py+edge[y,x][1:]+sx[1:]]
    for r in routes:
        assert r[0]==0 and r[-1]==1 and len(set(r))==len(r)
        assert all(b in g[a] for a,b in zip(r,r[1:]))
    gain=sum(map(len,routes[2:]))-sum(map(len,routes[:2]))
    assert gain==2*(len(edge[x,y])-1)
    if gain==6:
        c,d=edge[x,y][1:-1]
        assert {c,d}<=B and not set(px)&{c,d}
    methods[gain]+=1
    return gain

def pieces():
    # s=0,t=1. Check every six-vertex interior configuration with two terminals.
    V=set(range(6))
    edges=list(combinations(range(6),2))
    passed=0
    for mask in range(1<<len(edges)):
        g={v:set() for v in V}
        for i,(u,v) in enumerate(edges):
            if mask>>i&1:
                g[u].add(v)
                g[v].add(u)
        if min(len(g[x]) for x in V-{0,1})<2:
            continue
        B={x for x in V-{0,1} if len(g[x])==2}
        if any(len(g[x]&B)>1 for x in V):
            continue
        if sum(map(len,g.values()))<12:
            continue
        aug={x:set(g[x]) for x in V}
        aug[0].add(1)
        aug[1].add(0)
        if not all(connected(aug,x) for x in V):
            continue
        lengths=set(paths(g,0,1,{0}))
        differences={x+y-u-v for x,y,u,v in product(lengths,repeat=4)}
        gains={2,4}
        if any(g[x]&B for x in B):
            gains.add(6)
        assert constructive(g,B) in differences&gains,(g,lengths)
        passed+=1
    print('terminal pieces',passed,methods)
    # Equal parallel two-edge routes need the common-neighbour restriction.
    g={0:{2,3},1:{2,3},2:{0,1},3:{0,1}}
    assert set(paths(g,0,1,{0}))=={2}

def words():
    count=0
    for n in range(3,16):
        for b in product((0,1),repeat=n):
            if any(b[i] and b[i-2] for i in range(n)):
                continue
            assert any(not b[i] and not b[i-1] for i in range(n))
            count+=1
    print('cycle patterns',count)
routes()
pieces()
words()
