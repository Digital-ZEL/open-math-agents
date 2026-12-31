"""Independent sets, with a concrete two-terminal network for every retained state."""
from itertools import product
from collections import defaultdict

POWERS = {4,8,16,32,64}

def ok(A,B):
    return POWERS.isdisjoint(x+y for x in A for y in B)

def shift(A,k):
    return frozenset(x+k for x in A)

def check_graph(expr,state,n):
    adj=defaultdict(set)
    labels={}
    def build(tree,x,y):
        if not tree:
            assert y not in adj[x]
            adj[x].add(y)
            adj[y].add(x)
            return
        a,b,z=tree
        if z is None:
            build(a,x,y)
            build(b,x,y)
        else:
            v=len(labels)+2
            labels[v]=z
            build(a,x,v)
            build(b,v,y)
    build(expr,0,1)
    assert (len(adj[0])>1,len(adj[1])>1)==state[4:]
    assert all(bool(s)==(len(adj[v])==2) for v,s in labels.items())
    def paths(x,seen):
        yield x,seen
        for y in adj[x]-seen:
            yield from paths(y,seen|{y})
    for x in (0,1):
        full,free,weights=set(),set(),set()
        for v,seen in paths(x,{x}):
            if v==1-x:
                weights.add(len(seen)-1)
            for b in labels.get(v,()):
                full.add(b+len(seen)-1)
                if 1-x not in seen:
                    free.add(b+len(seen)-1)
        assert weights=={n}
        assert state[x]<=full and state[x+2]<=free
    for x,A in labels.items():
        for y,seen in paths(x,{x}):
            if y>x:
                assert ok(A,shift(labels[y],len(seen)-1))

def compute(m,last,weak=False):
    options=[(1,),(2,)]+([(4,),(3,5)] if m==8 else [])
    D={1:{(frozenset(),)*4+(False,False):()}}
    for n in range(2,last+1):
        S={}
        for k in range(1,n):
            for (X,t),(Y,u) in product(D[k].items(),D[n-k].items()):
                A,B,a,b,l,r=X
                C,E,c,e,f,h=Y
                if not ok(B,C):continue
                for s in ([()] if r or f else options):
                    if not (ok(B,s) and ok(C,s)):continue
                    L=A|shift(s,k)
                    R=E|shift(s,n-k)
                    state=(L|shift(C,k),R|shift(B,n-k),L|shift(c,k),R|shift(b,n-k),l,h)
                    S[state]=(t,u,s)
        D[n]=S.copy()
        if n&(n-1):
            for (X,t),(Y,u) in product(S.items(),repeat=2):
                A,B,a,b,_,_=X
                C,E,c,e,_,_=Y
                if not (ok(A,c) and ok(a,C) and ok(B,e) and ok(b,E)):continue
                L,R=A|C,B|E
                if not weak:
                    L=L|shift(b|e,n)
                    R=R|shift(a|c,n)
                D[n][L,R,a|c,b|e,True,True]=(t,u,None)
    if not weak:
        for n,row in D.items():
            for state,tree in row.items():
                check_graph(tree,state,n)
    return [len(row) for row in D.values()]

small=compute(4,10)
medium=compute(8,22)
assert small==[1,2,3,3,2]+[0]*5
assert medium==[1,4,16,25,29,22,17,13,10,4,1]+[0]*11
print('rows',small,medium,'networks checked',sum(small)+sum(medium))
weak=compute(8,12,True)
assert weak[-1]>0
print('states at 12 if detours omitted',weak[-1])
