"""Check the sharpness examples, the path shape and equality in the weight bound."""
from collections import Counter, defaultdict
import argparse
import struct
from pathlib import Path
from staircase import require, check
from rebuild import SIDES, layout, one

def construct(n,a):
    t = max(a,1-3*n*n-a)
    pts = layout(n)[2]
    if (n,t) not in cache:
        cache[n,t] = one((n,t,binary))
    ws = struct.unpack(f"<{len(pts)}H",cache[n,t])
    return [[p,w if t==a else -w] for p,w in zip(pts,ws,strict=True)]



def profile(n, a, cells):
    lines = defaultdict(list)
    support = set()
    for i,(p,w) in enumerate(cells):
        require(len(p)==3 and all(type(x) is int and 0<=x<n for x in p),"position")
        require(tuple(p) not in support and type(w) is int and w!=0,"invalid cell")
        support.add(tuple(p))
        for d in range(3):
            lines[(d,*p[:d],*p[d+1:])].append(i)
    N = 3*n*n
    require(len(support)==(N+1)//2 and len(lines)==N,"incidence minimum")
    require(sorted(sum(cells[i][1] for i in row) for row in lines.values())==list(range(a,a+N)),"sums")
    singles = [row[0] for row in lines.values() if len(row)==1]
    hidden = set(range(len(cells)))-set(singles)
    return lines,hidden,sorted(cells[i][1] for i in singles)


def equality(n):
    q = (3*n*n-9)//2
    L = (3*n*n+29)//4
    for e in range(1,5):
        t = L-e
        cells = construct(n,t)
        check(n,t,cells)
        lines,H,V = profile(n,t,cells)
        require(len(H)==2 and len(V)==q+3 and max(map(len,lines.values()))==2,"rigidity")
        require(max(len(H.intersection(row)) for row in lines.values())==1,"separate hidden lines")
        require(V==list(range(t,t+q+3)),"equality needs the lowest singleton values")
        x,y = sorted(cells[i][1] for i in H)
        require(0<x<y and 3*(abs(x)+abs(y))==27+e*q,"hidden weight equality")
        # On the visible cells there must be a long path and two isolated points.
        graph = {i:set() for i in range(len(cells)) if i not in H}
        for row in lines.values():
            if len(row)==2 and H.isdisjoint(row):
                a,b = row
                graph[a].add(b)
                graph[b].add(a)
        require(Counter(map(len,graph.values()))=={0:2,1:2,2:q-1},"visible degrees")
        p = next(i for i,S in graph.items() if len(S)==1)
        seen = set()
        while True:
            seen.add(p)
            options = graph[p]-seen
            if not options:
                break
            p, = options
        require(len(seen)==q+1,"disconnected path")
        for a in (t,1-3*n*n-t):
            arr = construct(n,a)
            check(n,a,arr)
            require([p for p,w in arr]==[p for p,w in cells],"support changed")
            require([w for p,w in arr]==[w if a==t else -w for p,w in cells],"reflection")
        print(n,t,x,y,x+y)


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--binary",type=Path,default=Path(__file__).resolve().parent/"replay")
    binary = parser.parse_args().binary.resolve(strict=True)
    cache = {}
    for n in SIDES:
        equality(n)
