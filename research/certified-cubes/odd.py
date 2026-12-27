"""Construct a minimum-support cube with consecutive sums at every odd order >= 3.
Coordinates are zero-based. Output is a list of (position, positive value) pairs.
Python 3.10+, standard library. Keep assertions on for internal checks.
"""
from collections import Counter,defaultdict
from itertools import product
from pathlib import Path
import json,sys
from design import cycles as original_layout

ROOT=Path(__file__).resolve().parent
T=json.loads((ROOT/'tables.json').read_text())
def project(p,d):
    return (d,)+p[:d]+p[d+1:]

def box(pairs):
    for bits in product(range(2),repeat=3):
        if min(bits)!=max(bits):
            yield tuple(a[i] for a,i in zip(pairs,bits))

def orbit(seed,pi):
    cur=tuple(map(tuple,seed))
    seen=set()
    while cur not in seen:
        for _ in range(3):
            seen.add(cur)
            cur=cur[1:]+cur[:1]
        cur=tuple(tuple(sorted(pi[v] for v in a)) for a in cur)
    return sorted(seen)

def planes(x,y,z):
    return [(x,y,z),(z,x,y),(y,z,x)]

def cluster():
    """Twelve finite symbols with a common extra symbol numbered 12."""
    for x,y in product(range(12),repeat=2):
        if x//6!=y//6 and (x-y)%6 in (2,4):
            yield from planes(x,y,12)
    for x,y,z,length in T['cluster']:
        for t in range(length):
            yield from box([[a//6*6+(a+t)%6 for a in p] for p in (x,y,z)])

def center(b,alternate=False):
    """Small odd center with its last symbol shared by all clusters."""
    if b<=5 or not alternate:
        for ring in original_layout(2*b+5):
            for p in ring:
                yield tuple(p)
        return
    m=2*b
    for ring in T['core']:
        for p in ring:
            yield tuple(m+x for x in p)
    for x,y in product(range(m),repeat=2):
        if (x<12 and x//3==y//3 and x!=y) or (x>=12 and x//2==y//2):
            yield from planes(x,y,m+4)
    pi,seeds=T['seeds'][str(b)]
    assert sorted(pi)==list(range(m+4))
    for seed in seeds:
        for triple in orbit(seed,pi):
            yield from box(triple)

def differences(r,k):
    """Choose 6r-6-k disjoint triples of outer differences."""
    M=6*r
    out=[]
    for d in range(M):
        p=(2*d+int(d>=3*r))%M
        if d%r and p%r and (p-d)%r:out.append((d,p))
    assert len(out)==M-12
    if (r,k)==(3,5):out.append((10,5))
    assert 0<=M-6-k<=len(out)
    return out[:M-6-k]

def join(r,k):
    """Index triples of pairs. Indices 0..6r-1 are grouped by residue modulo r."""
    M=6*r
    eligible={d for d in range(M) if d%r}
    gaps=[eligible.copy() for _ in range(3)]
    for d,p in differences(r,k):
        for g,a in zip(gaps,((p-d)%M,p,d)):
            g.remove(a)
        for i in range(M):
            yield i,(i+d)%M,(i+p)%M
    for axis,unused in enumerate(gaps):
        assert len(unused)==k
        for j,g in enumerate(sorted(unused)):
            for i in range(M):
                v=[i,(i+g)%M]
                v.insert(axis,M+j)
                yield tuple(v)

def split(n):
    if n==47:return 3,3
    r,b=divmod((n-13)//2,6)
    return r,b+4

def positions(n,alternate=False):
    r,b=split(n)
    assert r>=3 and 12*r+2*b+5==n
    for p in center(b,alternate):
        yield tuple(12*r+x for x in p)
    small=list(cluster())
    for i in range(r):
        for p in small:
            yield tuple(n-1 if x==12 else 2*(i+r*(x//2))+x%2 for x in p)
    for triple in join(r,b+2):
        yield from box([(2*i,2*i+1) for i in triple])

def rings(points):
    """Read the cyclic order directly from the doubled lines."""
    lines=defaultdict(list)
    adj={}
    for p in points:
        assert p not in adj
        adj[p]=[]
        for d in range(3):lines[project(p,d)].append(p)
    for row in lines.values():
        assert 1<=len(row)<=2
        if len(row)==2:
            a,b=row
            adj[a].append(b)
            adj[b].append(a)
    assert all(len(v)==2 and v[0]!=v[1] for v in adj.values())
    seen=set()
    out=defaultdict(list)
    for first in sorted(adj):
        if first in seen:continue
        cur=first
        path=[]
        while cur not in seen:
            path.append(cur)
            seen.add(cur)
            a,b=sorted(adj[cur])
            cur=b if len(path)>1 and a==path[-2] else a
        assert cur==first
        out[len(path)].append(path)
    return out

def hexagon(params,q,t):
    a,b,c,e,f=params
    A=2*(q-t)+a
    return [A,2*q+b+t,8*q+c+t,A+1,4*q+e+t,6*q+f+t]

def build(n,alternate=False):
    if type(n)!=int or n<3 or n%2!=1:raise ValueError('expected odd order >= 3')
    if n<47:
        return [(tuple(p),v) for p,v in json.loads((ROOT/f'odd{n}.json').read_text())]
    _,b=split(n)
    j=b%6 if alternate else b
    graph=rings(positions(n,alternate))
    assert set(graph)<={22,15,4,6} and len(graph[22])==len(graph[15])==1
    assert len(graph[4])==3*j
    q=len(graph[6])
    D=T['labels'][j]
    fixed=graph[22]+graph[15]+graph[4]
    cells=[]
    for ring,expr in zip(fixed,D['cycles'],strict=True):
        cells.extend((p,a*q+c) for p,(a,c) in zip(ring,expr,strict=True))
    for t,ring in enumerate(graph[6]):
        cells.extend(zip(ring,hexagon(D['params'],q,t),strict=True))
    assert len(cells)==(3*n*n-1)//2
    return cells

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Use Python without -O.')
    print(json.dumps(build(int(sys.argv[1]))))
