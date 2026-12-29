"""Independent verification using combinations and direct row comparisons."""
from itertools import combinations
from pathlib import Path
from hashlib import sha256
import sys,json
def require(ok):
    if not ok: raise ValueError('audit mismatch')
def rows(m):
    adj=[set() for _ in range(12)]
    for i in range(12):
        for j in range(i):
            if (m >> (i*(i-1)//2+j))&1:
                adj[i].add(j)
                adj[j].add(i)
    d=len(adj[0])
    require(3<=d<=6 and max(map(len,adj))==d and adj[0]==set(range(1,d+1)))
    first=max(min([i]+list(adj[i])) for i in range(12))
    free=[i for i in range(first,12) if len(adj[i])<d]
    tight={i for i in free if len(adj[i])+1==d}
    options=[]
    for size in range(len(free)+1):
        for tup in combinations(free,size):
            if any(j in adj[i] for i,j in combinations(tup,2)):continue
            s=frozenset(tup)
            legal=all(tuple(j in s for j in range(i))<=tuple(j in adj[i] for j in range(i)) for i in range(1,12))
            options.append((s,legal))
    return d,tight,options
def allows(d,tight,sets,need):
    for i,x in enumerate(sets):
        for y in sets[i:]:
            u=len(x)+len(y)
            if u>=need and max(len(x),len(y))<=d and not x&y&tight:return True
            if u+1>=need and max(len(x),len(y))<d and not x&y:return True
    return False
def assess(m):
    d,tight,opts=rows(m)
    need=18-m.bit_count()
    legal=[x for x,b in opts if b]
    a=max(map(len,legal))
    maximum=[x for x in legal if len(x)==a]
    return (not allows(d,tight,[x for x,_ in opts],need),not allows(d,tight,legal,need),
            need>min(a+d,2*a+1),need==2*a+1 and all(x&y for x in maximum for y in maximum))
def classify(m):
    if type(m) is not int or not 0<m<2**66:raise ValueError('expected a positive 66-bit mask')
    if m.bit_count()>28:raise ValueError('visible edge count exceeds band')
    graph=[set() for _ in range(12)]
    for i in range(1,12):
        for j in range(i):
            if m>>(i*(i-1)//2+j)&1:
                if graph[i]&graph[j]:raise ValueError('triangle')
                graph[i].add(j)
                graph[j].add(i)
    baseline,ordered,bound,meet=assess(m)
    if (baseline or bound or meet) and not ordered:raise ArithmeticError('inconsistent screens')
    return dict(scope='order 14 depth 12, screening only',mask_decimal=str(m),
        baseline=baseline,ordered=ordered,bound=bound,meet=meet,
        route='baseline' if baseline else 'OrderedBound' if bound else 'OrderedMeet' if meet
        else 'direct check' if ordered else 'unresolved')
if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser(description='Test a supplied triangle-free order-14 depth-12 prefix. No proof credit.')
    p.add_argument('mask',type=int)
    print(json.dumps(classify(p.parse_args().mask)))
