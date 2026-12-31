"""Independent finite controls. Small graphs need not meet asymptotic hypotheses."""
from itertools import combinations, product
from collections import defaultdict, deque
import random

def route(g,targets):
    # Ordinary 0,1 are roots. Absorbing targets have just an input.
    arcs=defaultdict(int)
    for r in [0,1]:
        arcs[-1,2*r]=1
    for x in g:
        if x in targets:
            arcs[2*x,-2]=1
        else:
            arcs[2*x,2*x+1]=1
            for y in g[x]:
                arcs[2*x+1,2*y]=2
    adj=defaultdict(list)
    for u,v in arcs:
        adj[u].append(v)
        adj[v].append(u)
    flow=defaultdict(int)
    reverse=False
    for step in range(2):
        q=deque([-1])
        par={-1:None}
        while q:
            x=q.popleft()
            for y in adj[x]:
                if y not in par and arcs[x,y]>flow[x,y]:
                    par[y]=x
                    q.append(y)
        if -2 not in par:
            return False,False
        y=-2
        while y!=-1:
            x=par[y]
            reverse |= flow[x,y]<0
            flow[x,y]+=1
            flow[y,x]-=1
            y=x
    used=set()
    for r in (0,1):
        x=r
        while True:
            assert x not in used
            used.add(x)
            if x in targets:
                break
            y,=[v for v in adj[2*x+1] if flow[2*x+1,v]>0]
            assert y//2 in g[x]
            x=y//2
    return True,reverse

def paths(g,x,targets,seen):
    if x in targets:
        yield seen
    else:
        for y in g[x]-seen:
            yield from paths(g,y,targets,seen|{y})

edges=list(combinations(range(6),2))
success=rerouted=0
for mask in range(1<<len(edges)):
    g={i:set() for i in range(6)}
    for i,(u,v) in enumerate(edges):
        if mask>>i&1:
            g[u].add(v)
            g[v].add(u)
    ok,rev=route(g,{4,5})
    oracle=any(a.isdisjoint(b) for a in paths(g,0,{4,5},{0})
               for b in paths(g,1,{4,5},{1}))
    assert ok==oracle
    success+=ok
    rerouted+=rev
assert rerouted>0
print('graphs, feasible, used reverse arcs',mask+1,success,rerouted)
# Connected graph with both exits shielded by a single absorbing target.
assert not route({0:{2},1:{2},2:{0,1,3},3:{2}},{2,3})[0]
print('shield control passed')

def trial(seed):
    rng=random.Random(seed)
    edges=set()
    def link(a,b):
        edges.add(frozenset([a,b]))
    def path(p):
        for a,b in zip(p,p[1:]):
            link(a,b)
    def arc(c,i,j,d):
        p=[c[i]]
        while i!=j:
            i=(i+d)%len(c)
            p.append(c[i])
        return p
    arms=[]
    for t in range(3):
        choices=[]
        for h in range(4):
            l=rng.randint(3,11)
            j=rng.randrange(2,l)
            a,b=[[(t,h,i,v) for v in range(l)] for i in range(2)]
            for c in [a,b]:
                path(c+c[:1])
            link(a[j],b[1])
            pair=[arc(a,0,j,-1)+arc(b,1,j,1),arc(a,0,j,1)+arc(b,1,j,-1)]
            assert len(pair[1])==len(pair[0])+2
            choices.append(pair)
        # Pad to one common scale, with parity noise. Ends in two stars.
        start=('s',rng.randrange(3))
        end=('t',rng.randrange(3))
        link('s',start)
        link('t',end)
        pad=80+rng.randrange(2)-sum(len(p[0]) for p in choices)
        assert pad>0
        variants=[]
        for bits in product(range(2),repeat=4):
            p=[start]+sum((c[i] for i,c in zip(bits,choices)),[])+[(t,i) for i in range(pad)]+[end]
            assert len(p)-1 in [81+2*sum(bits),82+2*sum(bits)]
            if not variants:
                path(p)
            assert all(frozenset(e) in edges for e in zip(p,p[1:]))
            variants.append(p)
        arms.append(variants)
    def bridge(x,y,h):
        return [] if x==y else [h,y]
    def cycle(a,b):
        p=a+bridge(a[-1],b[-1],'t')+b[::-1][1:]+bridge(b[0],a[0],'s')
        assert p[0]==p[-1] and len(set(p))==len(p)-1
        assert all(frozenset(e) in edges for e in zip(p,p[1:]))
        return len(p)-1
    sizes=[]
    for a,b in combinations(arms,2):
        base=cycle(a[0],b[0])
        sizes.append(base)
        assert {cycle(v,b[0]) for v in a}==set(range(base,base+9,2))
        if base%2==0:
            assert 170 in {cycle(v,b[0]) for v in a}
    assert sum(sizes)%2==0
for seed in range(100):
    trial(seed)
print('100 three-arm trials, 16 switch configurations per arm, target 170 passed')
