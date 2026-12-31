"""Independent finite checks for the accompanying graph note. Python 3.10+."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from pathlib import Path
import ast
import re

POWERS = {4,8,16,32,64,128,256}
EMPTY = frozenset()
def ok(A,B):
    return POWERS.isdisjoint(x+y for x in A for y in B)

def shift(A,k):
    return frozenset(x+k for x in A)

def check_graph(expr,state,n):
    # Rebuild an actual network for one representative of every state.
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
    assert (len(adj[0])>1,len(adj[1])>1)==state[4:6]
    assert all((not s) or len(adj[v])==2 for v,s in labels.items())
    assert sum(len(adj[v])==2 and not s for v,s in labels.items())==state[6]
    def paths(x,seen):
        yield x,seen
        for y in adj[x]-seen:
            yield from paths(y,seen|{y})
    for x in (0,1):
        full,free,weights=set(),set(),set()
        for v,seen in paths(x,{x}):
            if v==1-x:
                weights.add(len(seen)-1)
            for length in labels.get(v,()):
                full.add(length+len(seen)-1)
                if 1-x not in seen:
                    free.add(length+len(seen)-1)
        assert weights=={n}
        assert state[x]<=full and state[x+2]<=free
    # A detour can join sites on the SAME side of a parallel operation.
    # This extra test is diagnostic, not a rule of the overapproximation.
    for x,A in labels.items():
        for y,seen in paths(x,{x}):
            if y>x:
                if not ok(A,shift(labels[y],len(seen)-1)):return False
    return True

def compute(m,last):
    options={1:[],2:[(1,)],4:[(1,),(2,)],8:[(1,),(2,),(4,),(3,5)]}[m]
    D={1:{(EMPTY,)*4+(False,False,0):()}}
    for n in range(2,last+1):
        S={}
        for k in range(1,n):
            for (X,t),(Y,u) in product(D[k].items(),D[n-k].items()):
                A,B,a,b,l,r,i=X
                C,E,c,e,f,h,j=Y
                if i+j>1 or not ok(B,C):continue
                for s in ([()] if r or f else options+[()]):
                    q=i+j+int(not s and not r and not f)
                    if q>1 or not(ok(B,s) and ok(C,s)):continue
                    L=A|shift(s,k)
                    R=E|shift(s,n-k)
                    state=(L|shift(C,k),R|shift(B,n-k),L|shift(c,k),R|shift(b,n-k),l,h,q)
                    S[state]=(t,u,s)
        D[n]=S.copy()
        if n&(n-1):
            for (X,t),(Y,u) in product(S.items(),repeat=2):
                A,B,a,b,_,_,i=X
                C,E,c,e,_,_,j=Y
                if i+j>1 or not(ok(A,c) and ok(a,C) and ok(B,e) and ok(b,E)):continue
                L,R=A|C,B|E
                L=L|shift(b|e,n)
                R=R|shift(a|c,n)
                D[n][L,R,a|c,b|e,True,True,i+j]=(t,u,None)
    return D

EXPECTED={1:[1,1],2:[1,2,3,2],4:[1,3,11,18,18,10],
          8:[1,5,50,107,172,211,199,168,142,92,42,16]}

def rows():
    cases=networks=extra=0
    for m,counts in EXPECTED.items():
        D=compute(m,2*len(counts))
        assert [len(row) for row in D.values()]==counts+[0]*len(counts)
        print('m',m,'row sizes',counts,'empty through',2*len(counts))
        for n,row in D.items():
            for state,tree in row.items():
                if not check_graph(tree,state,n):
                    extra+=1
                    assert m==8 and n in (5,6,7)
                networks+=1
                if m==2:
                    assert state[4:6]==(False,False)
                    if not state[-1]:assert n<=3
        if m<4:continue
        g=3*m
        w=g//2
        pairs=sorted((sorted(s[0]),sorted(s[1])) for s in D[w])
        for A,B in pairs:
            for pos in range(g):
                suffix=(-pos-w)%g
                assert any((x+y+2*p)%(2*g) in (2*m,4*m)
                           for arr,p in [(A,pos),(B,suffix)] for x,y in product(arr,repeat=2))
                cases+=1
        source=Path('HubFold.lean').read_text()
        raw=re.search('def pairs'+str(m)+r' .*? := (\[.*?\n\])',source,re.S).group(1)
        assert ast.literal_eval(raw)==pairs
    assert extra==8
    print('network representatives',networks,'extra detour conflicts',extra,'residue checks',cases)

def cut():
    q0=F(309,500)
    small=q0**3+q0**2-F(3,2)*q0+F(1,2)
    assert small==F(23869129,125000000)<F(191,1000)
    assert q0*(1-q0**2)/4==F(47746371,500000000)<F(191,2000)
    for c in [1,3,4,5]:
        assert F(c**c,(c+1)**(c+1))<F(191*(c+2),2000)**c
    assert F(1,2)<F(191*8,2000)**2
    assert 500*46>191*120 and 500*46<=191*121
    # Test the line bound and the pointwise bound on an exact rational grid.
    cases=0
    for j in range(500,708):
        q=F(j,1000)
        for c in range(16):
            mixed=q*(1-q**c)
            if q<=q0:
                assert mixed<=q*(1-q)**2+c*q*q*(1-q)
            else:
                assert mixed<=F(191,2000)*(c+2)
            cases+=1
    # The large-q pointwise bound is false below the switch.
    q=F(577,1000)
    assert q*(1-q*q)>F(191*4,2000)
    # Check the mixed event for repeated neighbour groups by exact summation.
    def parts(n,k):
        if not n: yield []
        for j in range(1,min(k,n)+1):
            for p in parts(n-j,j):yield [j]+p
    tests=0
    for c in range(13):
        for part in parts(c,c):
            q=F(3,5)
            prob=F(0)
            for blues in product((0,1),repeat=len(part)):
                red=sum(mult for mult,blue in zip(part,blues) if not blue)
                if red:
                    prob+=q**(1+sum(blues))*(1-q)**(len(part)-sum(blues))
            assert prob<=q*(1-q**c)
            tests+=1
    print('cut grid',cases,'neighbour group partitions',tests)

def changes():
    tests=0
    for g in range(3,48):
        m=g&-g
        if m==g:continue
        u=g//m
        order=next(i for i in range(1,u+1) if pow(2,i,u)==1)
        for d in [m*2**e for e in range(1,8)]:
            for copies in (1,2):
                target=copies*d*2**(order*3)
                assert (target-copies*d)%(2*g)==0
                for a,b in product(range(-4,5),repeat=2):
                    total=copies*d+(a+(b if copies==2 else 0))*g
                    for switch in (-3*g,-g,g,3*g):
                        assert sum((total+delta-target)%(2*g)==0 for delta in [0,switch])==1
                        tests+=1
    # A single realization followed in reverse is not a simple cycle.
    p=[0,2,3,4,1]
    q=[0,5,6,7,1]
    cycle=lambda a,b:a[:-1]+b[:0:-1]
    assert len(set(cycle(p,q)))==8 and len(set(cycle(p,p)))<8
    print('parity and doubling checks',tests)

if __name__=='__main__':
    if not __debug__:raise SystemExit('Run without -O')
    rows()
    cut()
    changes()
