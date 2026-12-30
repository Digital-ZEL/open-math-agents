"""Exact orbit and coefficient audit. Standard library only."""
from itertools import combinations, combinations_with_replacement
from collections import Counter
from pathlib import Path
import json
if not __debug__:raise RuntimeError('enable assertions')
V=range(13)
E={(i,j) for i,j in combinations(V,2) if j-i in (1,5,8,12)}
def induced(t):return [e for e in combinations(sorted(t),2) if e in E]
A=[s for s in combinations(V,6) if len(induced(s))==2]
D=[s for s in combinations(V,4) if not induced(s)]
P=[tuple((a*i+b)%13 for i in V) for a in (1,5,8,12) for b in V]
def image(p,t):return tuple(sorted(p[i] for i in t))
acts=[tuple(A.index(image(p,s)) for s in A) for p in P]
def canon(t):return min(image(g,t) for g in acts)
def forms(h):
    return ([tuple((1-2*(i in s))*(-1 if k in h else 1) for i in V) for k,s in enumerate(A)]
            +[tuple(int(i==j) for i in V) for j in V]
            +[tuple(2-5*int(i in s) for i in V) for s in D])
def color_check():
    for I in D:
        U=set(V)-set(I)
        ind=[set(s) for k in range(5) for s in combinations(U,k) if not induced(s)]
        high=[B for B in ind if any(not induced(U-B-C) for C in ind)]
        assert all(any(H<=B for B in high) for H in ind)
    assert all(any(set(s)<=set(I) for I in D) for k in range(6) for s in combinations(V,k) if not induced(s))
def regions():
    assert len(A)==26 and len(D)==39 and len(P)==52
    assert all(set(p)==set(V) and {image(p,e) for e in E}==E for p in P)
    assert all(not all(e in E for e in combinations(t,2)) for t in combinations(V,3))
    impossible={(0,4,22):(0,2,4,8,12,22),(0,11,13):(0,1,2,11,13,17)}
    for h,t in impossible.items():
        L=forms(h)
        assert set(h)<=set(t) and all(sum(L[k][i] for k in t)<=0 for i in V)
    return {canon(t) for n in range(4) for t in combinations(range(26),n)
            if all(set(A[i])&set(A[j]) for i,j in combinations(t,2))}-set(impossible)
def option(p):
    s=image(p,(2,5,8,9,11,12))
    j=p[6]
    return s,j,tuple(i for i in V if i not in s and i!=j)
def check(d):
    h=tuple(d['heavy'])
    deg=d['degree']
    assert deg in (2,3) and canon(h)==h
    L=forms(h)
    swap=d.get('reflection',False)
    if swap:
        assert h==(0,1,2,5,6,11,15,20)
        p=tuple(-i%13 for i in V)
        assert image(acts[P.index(p)],h)==h and p[6]==7 and p[7]==6
        L.append(tuple(int(i==6)-int(i==7) for i in V))
    # Polynomial coefficients indexed by increasing tuples, repeated indices allowed.
    one=(1,)*13
    def mul(f,g):
        out=Counter()
        for t,v in f.items():
            if v:
                for i,u in enumerate(g):
                    if u:out[tuple(sorted((*t,i)))]+=v*u
        return out
    Q=mul(mul({():1},one),one)
    from collections import defaultdict
    grouped=defaultdict(Counter)
    raw=Counter()
    active=False
    for w,r,*rest in d['terms']:
        assert all(type(i)==int for i in (w,r,*rest)) and w>0 and all(0<=i<len(L) for i in rest)
        if r==-1:
            assert len(rest)==deg
            f={():-1}
        else:
            assert r>=0 and len(rest)==deg-2
            if r<len(P):
                s,j,b=option(P[r])
                assert A.index(s) not in h and A.index(b) not in h
            else:
                scale,dual=d['duals'][str(r)]
                assert type(scale)==int and scale>0
                assert all(type(t)==type(c)==int and 0<=t<len(L) and c>0 for t,c in dual)
                k,j=divmod(r-52,13)
                assert k in h and j in A[k]
                s=tuple(i for i in A[k] if i!=j)
                assert all(sum(c*L[t][i] for t,c in dual)==scale*(1-2*(i in s)) for i in V)
            f=Q.copy()
            for e in induced(s):f[e]-=50
            for a in s:
                if tuple(sorted((a,j))) in E:
                    for i in V:f[tuple(sorted((a,i)))]-=25*(1-2*(i in s))
            active=active or 78 not in rest
        for i in rest[:-1]:f=mul(f,L[i])
        dest=grouped[rest[-1]] if rest else raw
        for t,v in f.items():dest[t]+=w*v
    for k,f in grouped.items():raw.update(mul(f,L[k]))
    assert active
    group=[p for p,g in zip(P,acts) if image(g,h)==h and (not swap or p[6:8]==(6,7))]
    assert group
    coefficients=[sum(raw[image(p,t)] for p in group) for t in combinations_with_replacement(V,deg)]
    assert min(coefficients)>=0,(h,min(coefficients))
    return len(coefficients),int(max(coefficients)==0)
