"""Exhaust short returns and retry the last link. Python 3, assertions enabled."""
from itertools import product, permutations
from functools import cache

P,D,H=range(3)
ports={P:range(7), D:(1,3,4,5,6), H:(1,4,6)}
chords={P:[], D:[(0,2)], H:[(0,2),(3,5)]}


def graph(types,links):
    g={}
    def join(u,v):
        g.setdefault(u,set()).add(v)
        g.setdefault(v,set()).add(u)
    for i,t in types.items():
        for x in range(7):
            join((i,x),(i,(x+1)%7))
        for x,y in chords[t]:
            join((i,x),(i,y))
    for a,b in links:
        assert a[1] in ports[types[a[0]]] and b[1] in ports[types[b[0]]]
        join(a,b)
    return g


def costs(g,u,v):
    # Number of vertices on each simple path, including its endpoints.
    def visit(x,path):
        if x==v:
            yield len(path)
        else:
            for y in g[x]-path:
                yield from visit(y,path|{y})
    return set(visit(u,{u}))


@cache
def turn(t,x,y):
    return tuple(sorted(costs(graph({0:t},[]),(0,x),(0,y))))


def exits(t,x):
    return [y for y in ports[t] if y!=x and turn(t,x,y) in
            [(2,7),(2,6,7),(3,4,6,7),(3,4,5,6,7)]]


@cache
def miss(word):
    sums={0}
    for w in word:
        sums={s+x for s in sums for x in w}
    return not any(n>=4 and n&(n-1)==0 for n in sums)


def allowed(types):
    if len(types)==2 and types==(P,P):
        return False
    return len(types)<5 or all(any((types+types)[i:i+5]) for i in range(len(types)))


# With two or more chords, either a square occurs or two chords can
# already be normalized to (0,2),(3,5). A third chord is also tested.
def local():
    from itertools import combinations
    for k in [2,3]:
        for edges in combinations([(i,(i+2)%7) for i in range(7)],k):
            if len(set(sum(edges,())))<2*k:
                continue
            if any((x+1)%7 in [a for a,b in edges] for x,y in edges):
                continue
            if k==2:
                assert (edges[0][0]-edges[1][0])%7 in [3,4]
            else:
                g=graph({0:P},[])
                for a,b in edges:
                    g[0,a].add((0,b))
                    g[0,b].add((0,a))
                assert any(len(g[u]&g[v])>=2 for u,v in combinations(g,2))
    for x in ports[H]:
        assert exits(H,x)
        assert all({4,5,6,7}<=set(turn(H,x,y)) for y in ports[H] if y!=x)
    for t in P,D:
        for x in ports[t]:
            assert len(exits(t,x))==2


# Cost sets uniquely determine the type for the prescribed P,D turns.
steps={(2,7):P,(2,6,7):D,(3,4,6,7):D}
targets=[(t,x,y) for t in (P,D) for x in ports[t] for y in ports[t] if x!=y]


@cache
def returns(t,cost):
    # The first component records all intervening prescribed turns,
    # in reverse route order. The oldest exit is arbitrary.
    result=[]
    for n in range(1,9):
        for w in product(steps,repeat=n-1):
            for a,x,y in targets:
                if allowed((t,)+tuple(map(steps.get,w))+(a,)) and miss((cost,)+w+(turn(a,x,y),)):
                    result.append((w,a,x,y))
    return result


def classify():
    found=set()
    for t,entry in [(P,0),(D,1),(D,3),(D,4)]:
        for u,v in permutations(exits(t,entry)):
            # u makes the nearer return. v makes the farther one.
            for (s,a,x,y),(w,b,p,q) in product(returns(t,turn(t,entry,u)),returns(t,turn(t,entry,v))):
                j=len(s)
                if s!=w[:j]:
                    continue
                if j==len(w):
                    if a==b and x==p and y!=q and allowed((t,a)):
                        assert not miss((turn(t,u,v),turn(a,y,q)))
                    continue
                if not allowed((t,)+tuple(map(steps.get,w[j:]))+(b,)):
                    continue
                for r in ports[a]:
                    if r in (x,y) or x not in exits(a,r) or turn(a,r,x)!=w[j]:
                        continue
                    if miss((turn(t,u,v),turn(a,r,y))+w[j+1:]+(turn(b,p,q),)):
                        # Rotate/reflect the two attachment cells.
                        assert t==D and a==b==P and j==0 and w==((2,7),(2,7))
                        near=((y-x)*(r-x))%7
                        assert (q-p)%7 in [1,6]
                        found.add((entry,u,v,near))
    return sorted(found)


def forbidden(types,links):
    flat=sum(links,())
    if len(set(flat))<len(flat):
        return True
    g=graph(types,links)
    for a,b in links:
        g[a].remove(b)
        g[b].remove(a)
        if costs(g,a,b)&{4,8,16,32}:
            return True
        g[a].add(b)
        g[b].add(a)
    return False


def trap(cell,pattern,exit_port,far):
    entry,u,v,near=pattern
    # Cell 1 entry stays at 1. The second choice of exit reverses orientation.
    x=(exit_port+(1-exit_port)*near)%7
    return [((1,exit_port),(cell,entry)),((1,x),(cell,u)),((3,far),(cell,v))]


def retry(patterns):
    live=[]
    types={0:D,1:P,2:P,3:P}
    for pat,far in product(patterns,[1,6]):
        links=[((1,1),(2,0)),((2,1),(3,0))]+trap(0,pat,0,far)
        if forbidden(types,links):
            continue
        live.append((pat,far))
        for j in [0,2,3]:
            for x in ports[types[j]]:
                assert forbidden(types,links+[((1,2),(j,x))])
        for other,q in product(patterns,[1,6]):
            assert forbidden({**types,-1:D},links+trap(-1,other,2,q))
        if far!=1:
            paths=costs(graph(types,links),(1,2),(3,1))
            assert set(range(9,20))<=paths
    assert len(live)==6
    return live


if __name__=='__main__':
    local()
    cases=classify()
    print('Double returns',cases)
    print('Surviving local patterns',retry(cases))
