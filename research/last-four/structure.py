"""Check the sharpness examples, the path shape and equality in the weight bound."""
from collections import Counter, defaultdict
import json
from staircase import ROOT, require, construct, check, paths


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


def small():
    for k in (0,1,2):
        cells = json.loads((ROOT/f"Sharp-5-{k}.json").read_bytes())
        lines,H,V = profile(5,21 if k else 17,cells)
        require(len(H)==k and len(V)==38-k,"hidden count")
        require(Counter(map(len,lines.values()))==Counter({1:38-k,2:35+2*k,3:2-k}),"line lengths")
        if k==2:
            require(set(lines[2,0,0])==H,"common line")
        elif k==1:
            require(len(lines[0,0,0])==3,"triple")
        else:
            require(V==[*range(17,54),55],"forced singleton values")
    print("Three optimal side-5 examples checked.")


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
    small()
    for n in (59,61,63,65):
        equality(n)
