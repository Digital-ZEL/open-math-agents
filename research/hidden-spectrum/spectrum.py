"""Realize a prescribed side-five hidden weight and audit the twelve exact ranges."""
import argparse
from collections import defaultdict
from functools import lru_cache
import json
from pathlib import Path
from itertools import product

ROOT = Path(__file__).resolve().parent


def require(ok, message):
    if not ok:
        raise ValueError(message)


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


def dense(n, a, cells):
    grid = [[[0 for _ in range(n)] for _ in range(n)] for _ in range(n)]
    for (i,j,k),w in cells:
        grid[i][j][k] = w
    sums = []
    for i,j in product(range(n),repeat=2):
        sums.append(sum(grid[i][j]))
        sums.append(sum(grid[i][k][j] for k in range(n)))
        sums.append(sum(grid[k][i][j] for k in range(n)))
    require(sorted(sums)==list(range(a,a+3*n*n)), "dense slices")
    require(len(cells)==38, "support")


@lru_cache(None)
def table():
    return json.loads((ROOT / "spectrum.json").read_bytes())


def limits(t, c):
    require(type(t) is int and 22 <= t <= 25 and type(c) is int and c in (0,1,2), "start or overlap")
    z = 9 + 11*(26-t)
    b = (z - (3,2,0)[c])//2
    if t == 25 and c == 0:
        b = 7
    return -b, min(z-3,(z+38)//2) if c else z-3


def weights(t,c):
    lo,hi = limits(t,c)
    return [*range(lo,0),*range(1,hi+1)]


def example(a,c,y):
    require(type(a) is int and type(y) is int, "integer start and weight required")
    t = max(a,-74-a)
    lo,hi = limits(t,c)
    v = y if a == t else -y
    require(lo <= v <= hi and v != 0, "impossible hidden weight for this start and overlap")
    data = table()[c]
    values = data["values"][str(t)][str(v)]
    return [[p,w if a == t else -w] for p,w in zip(data["points"],values,strict=True)]


def validate(a,c,y,cells):
    lines,H,A = profile(5,a,cells)
    dense(5,a,cells)
    require(H == {0,1} and len(A)==36 and max(map(len,lines.values())) == 2, "hidden cells")
    require(cells[0][1] == y, "specified weight")
    adjacent = [{j for row in lines.values() if i in row for j in row if j!=i} for i in [0,1]]
    require(all(len(s)==3 and s.isdisjoint(H) for s in adjacent), "hidden neighbors")
    require(len(adjacent[0] & adjacent[1]) == c, "overlap")
    t = max(a,-74-a)
    w = [v if t == a else -v for p,v in cells]
    k = 36
    z = 9 + 11*(26-t)
    initial = {w[i] for i in range(2,38)}
    D = sum(initial)-k*(2*t+k-1)//2
    require(D >= 0 and D+w[0]+w[1]==z, "mass")
    for i in (0,1):
        Y,X = adjacent[i],adjacent[1-i]
        u,v = w[i],w[1-i]
        changed = (initial-{w[j] for j in Y}) | {w[j]+u for j in Y}
        delta = sum(changed)-k*(2*t+k-1)//2
        j = 3-c
        require(len(changed)==36 and min(changed)>=t and delta==D+3*u>=0, "exchange")
        require(2*delta+j*v>=j*j and delta+j*v>=0, "free shifts")
        require(all(w[r] in changed and w[r]+v not in changed for r in X-Y), "freshness")
        require(all(D+w[r]+v>=t+k and w[r]+u<=t+74 for r in X & Y), "shared shift")
        require(u in weights(t,c), "outside proven bounds")


def audit():
    require(type(table()) is list and len(table())==3, "three layouts")
    count = 0
    for c,data in enumerate(table()):
        require(set(data["values"])=={"22","23","24","25"}, "start set")
        for t in range(22,26):
            labels = weights(t,c)
            require(set(data["values"][str(t)])==set(map(str,labels)), "missing or extra weight")
            for y in labels:
                for a,v in ((t,y),(-74-t,-y)):
                    validate(a,c,v,example(a,c,v))
                count += 1
            print(t,c,*limits(t,c),len(labels))
    require(count==597, "spectrum size")
    print("Verified 597 optimal arrays and all 597 reflections using two methods and three fixed supports.")


def encode(cells,t):
    """Store 125 bytes of biased entries and 75 line numbers in increasing target order."""
    grid = bytearray([32]*125)
    sums = [0]*75
    for (x,y,z),w in cells:
        grid[25*x+5*y+z] = w+32
        for i in (5*y+z,25+5*x+z,50+5*x+y):
            sums[i] += w
    require(sorted(sums)==list(range(t,t+75)), "line encoding")
    ranks = bytes(sorted(range(75),key=sums.__getitem__))
    return int.from_bytes(grid,"little"), int.from_bytes(ranks,"little")


def lean_data(t,c):
    row = [encode(example(t,c,y),t) for y in weights(t,c)]
    return tuple(hex(sum(v << (i*bits) for i,v in enumerate(values)))
                 for bits,values in zip((1000,600),zip(*row,strict=True),strict=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--example",type=int,nargs=3,metavar=("START","COMMON","WEIGHT"))
    args = parser.parse_args()
    if args.example:
        arr = example(*args.example)
        validate(*args.example,arr)
        print(json.dumps(arr,separators=(",",":")))
    else:
        audit()
