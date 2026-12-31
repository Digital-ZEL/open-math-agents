"""Finite cut tests and nested-cycle tests. No asymptotic size assumptions."""
from itertools import combinations, permutations

def grow(g,x,allowed,limit):
    seen={x}
    for v in (queue:=[x]):
        for w in sorted(g[v]&allowed-seen):
            if len(seen)==limit:
                return seen
            seen.add(w)
            queue.append(w)
    return seen

def parts(g,A):
    A=set(A)
    while A:
        U=grow(g,min(A),A,len(A))
        A-=U
        yield U

def bd(g,U):
    return set().union(*(g[x] for x in U))-U

def prefix(g,z,q):
    return grow(g,z,{v for v in g if len(g[v])<=q},q+1)

def graph(n,edges):
    g={i:set() for i in range(n)}
    for x,y in edges:
        g[x].add(y)
        g[y].add(x)
    return g

def cuts():
    V=set(range(6))
    edges=list(combinations(sorted(V),2))
    tests=small=large=0
    for mask in range(1<<len(edges)):
        g=graph(6,[e for i,e in enumerate(edges) if mask>>i&1])
        for q in (2,3,4):
            low={x for x in V if len(g[x])<=q}
            for z in low:
                if len(g[z])!=2:
                    continue
                P=prefix(g,z,q)
                for size in range(1,min(q,len(low))+1):
                    for other in combinations(low-{z},size-1):
                        U=set(other)|{z}
                        if grow(g,z,U,q)!=U:
                            continue
                        N=bd(g,U)
                        tests+=1
                        if P.isdisjoint(N):
                            assert N.isdisjoint(low)
                            small+=bool(N)
                        else:
                            large+=len(P)>q
    assert small and large
    print('cut checks, nonempty high-only boundary, truncated hits',tests,small,large)

def closure(g,C):
    big,=[U for U in parts(g,set(g)-C) if 2*len(U)>len(g)]
    return set(g)-big

def iscycle(g,C):
    for rest in permutations(C-{min(C)}):
        p=(min(C),)+rest+(min(C),)
        if all(y in g[x] for x,y in zip(p,p[1:])):
            return True
    return False

def nested():
    # Clique with three high vertices used as attachment points.
    core=list(combinations(range(12),2))
    g=graph(14,core+[(0,12),(12,13),(13,1)])
    C={0,1,2}
    assert closure(g,C)==C|{12,13}
    assert all(prefix(g,z,5).isdisjoint(C) for z in (12,13))
    assert all(g[x]-closure(g,C) for x in C)
    # Avoiding only a defect can leave a nonlive low vertex on the cycle.
    g=graph(14,core+[(0,12),(12,1),(12,13),(13,2)])
    C={0,1,2,12}
    assert iscycle(g,C) and 13 not in C and not (g[12]-closure(g,C))
    assert 12 in prefix(g,13,5)
    g=graph(15,core+[(0,12),(1,12),(2,12),(12,13),(13,14),(14,0)])
    Z={13,14}
    assert set().union(*(set(c) for i in range(1,4) for c in combinations(g,i)
                         if Z.intersection(c) and len(bd(g,set(c)))<=2))==Z
    assert closure(g,{0,1,2})=={0,1,2,12,13,14}
    assert closure(g,{0,1,12})=={0,1,12,13,14}
    assert 12 in bd(g,Z) and len(g[12])<=6
    print('high-only attachment and unprotected low attachment controls passed')
    total=hidden=weak=0
    # Enumerate every choice of attachments from three low positions.
    optional=[(12,13),(13,14)]+[(i,j) for i in (12,13,14) for j in range(3)]
    for mask in range(2048):
        g=graph(15,core+[e for j,e in enumerate(optional) if mask>>j&1])
        V=set(g)
        if any(len(grow(g,min(V-{v}),V-{v},15))!=14 for v in V):
            continue
        marks={v for v in V if len(g[v])==2}
        if not marks:
            continue
        q=6
        avoid=set.union(*(prefix(g,z,q) for z in marks))
        for l in range(3,7):
            for c in combinations(sorted({0,1,2,12,13,14}-avoid),l):
                C=set(c)
                if not iscycle(g,C):
                    continue
                A=closure(g,C)
                hidden+=bool(A&marks)
                blocked=set().union(*(U for U in parts(g,A-C) if U&marks))
                choices=[]
                for r in range(3,len(A-marks)+1):
                    for d in combinations(A-marks,r):
                        D=set(d)
                        if iscycle(g,D):
                            B=closure(g,D)
                            assert B<=A
                            if D&blocked:
                                weak+=any(U&marks and any(len(g[v])<=q for v in bd(g,U)) for U in parts(g,B-D))
                                continue
                            for U in parts(g,B-D):
                                if U&marks:
                                    assert all(len(g[v])>q for v in bd(g,U)),(mask,marks,avoid,C,A,D,B,U,bd(g,U))
                            choices.append((len(B),D,B))
                for size,D,B in choices:
                    if size==min(a for a,_,_ in choices):
                        live={x for x in D if g[x]-B}
                        if len(live)>=3:
                            assert D==live
                total+=1
    assert hidden>0 and weak>0
    print("failures of excluding only marked vertices",weak)
    print('initial cycles and closures hiding defects',total,hidden)

nested()
cuts()
