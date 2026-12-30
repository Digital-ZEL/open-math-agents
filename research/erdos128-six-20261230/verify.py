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
def regions_of_size(data,size,total,expected):
    candidates={canon(t) for t in combinations(range(26),size)
          if all(set(A[i])&set(A[j]) for i,j in combinations(t,2))}
    assert len(candidates)==len(data)==total and {tuple(t) for t,_,_ in data}==candidates
    needed=set()
    for t,kind,x in data:
        L=forms(t)
        assert all(type(i)==int and i>=0 for i in x)
        if kind=='witness':
            assert len(x)==13 and all(sum(a*b for a,b in zip(row,x))>0 for row in L)
            needed.add(tuple(t))
        else:
            assert kind=='excluded' and len(x)==len(L) and sum(x)>0
            assert all(sum(a*b for a,b in zip(col,x))==0 for col in zip(*L))
    assert len(needed)==expected
    return needed

def four_regions(data):return regions_of_size(data,4,180,164)
def five_regions(data):return regions_of_size(data,5,499,430)
def six_regions(data):return regions_of_size(data,6,992,823)

def load(path='certificates.b64'):
    import base64,gzip
    return json.loads(gzip.decompress(base64.b64decode(Path(path).read_bytes(),validate=True)))

def option(p):
    s=image(p,(2,5,8,9,11,12))
    j=p[6]
    return s,j,tuple(i for i in V if i not in s and i!=j)
def check(d):
    h=tuple(d['heavy'])
    deg=d['degree']
    assert deg in (2,3) and canon(h)==h
    L=forms(h)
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
                dual={52:[6,7,16,38,38],65:[21,34,34],91:[23,38,38],101:[4,37,37],
                      143:[0,6,16,38,38],145:[9,29,29],148:[6,30,30],189:[11,38,38]}
                assert r in dual
                k,j=divmod(r-52,13)
                assert k in h and j in A[k]
                s=tuple(i for i in A[k] if i!=j)
                assert all(sum(L[t][i] for t in dual[r])==1-2*(i in s) for i in V)
            f=Q.copy()
            for e in induced(s):f[e]-=50
            for a in s:
                if tuple(sorted((a,j))) in E:
                    for i in V:f[tuple(sorted((a,i)))]-=25*(1-2*(i in s))
            active=True
        for i in rest[:-1]:f=mul(f,L[i])
        dest=grouped[rest[-1]] if rest else raw
        for t,v in f.items():dest[t]+=w*v
    for k,f in grouped.items():raw.update(mul(f,L[k]))
    assert active
    group=[p for p,g in zip(P,acts) if image(g,h)==h]
    assert group
    coefficients=[sum(raw[image(p,t)] for p in group) for t in combinations_with_replacement(V,deg)]
    assert min(coefficients)>=0,(h,min(coefficients))
    return len(coefficients),int(max(coefficients)==0)
if __name__=='__main__':
    color_check()
    required=regions()|four_regions(json.loads(Path('four.json').read_text()))
    required|=five_regions(json.loads(Path('five.json').read_text()))
    required|=six_regions(json.loads(Path("six.json").read_text()))
    assert all(tuple(p[i] for i in q) in P for p in P for q in P)
    print('orbits by heavy count',Counter(map(len,required)),flush=True)
    data=load()
    assert {tuple(d['heavy']) for d in data}==required and len(data)==len(required)
    results=[check(d) for d in data]
    print('six-heavy results',Counter((d['degree'],z) for d,(n,z) in zip(data,results) if len(d['heavy'])==6))
    print(len(results),'certificates',sum(n for n,_ in results),'coefficients',sum(z for _,z in results),'exact cancellations')
