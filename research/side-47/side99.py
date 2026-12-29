"""Construct an optimal array for every reflected start from 7357 on side 99.
Use python3 -B side99.py 7641 --cells to export a witness, or omit the
start to audit the new interval and tails. Add --full for all earlier bands.
"""
import argparse
from functools import lru_cache
import json
import lzma
from pathlib import Path

from audit import lower, sums
from verify import check, decode, require

ROOT = Path(__file__).resolve().parent
N = 29403
LOW, HIGH = 7358, 9531


def limits(c):
    require(type(c) is int and 13248 <= c <= 14688 and c % 9 == 0, "invalid cycle length")
    end = N - 3*c//2
    return end - 12 - (c % 2) - int(c == 14688), end


@lru_cache(None)
def records():
    with lzma.open(ROOT/"cycles99.json.xz", "rb") as handle:
        rows = handle.read().splitlines()
    require(len(rows) == 161, "wrong number of cycles")
    return rows


def odd_labels(c, gap):
    # Join the nine-cycle and all m six-cycles from the earlier odd formula.
    m = (c-9)//6
    if gap:
        head = [4*m+3,4*m+6,4*m+4,m,2*m+2,2*m+1,5*m+7,4*m+5,5*m+8]
        order = [3,2,1,0,8,7,6,4,5]
        rows = [[i,5*m+9+i,4*m+1-2*i,4*m+7+i,m+1+i,4*m+2-2*i] for i in range(m)]
    else:
        head = [2*m+5,2*m+1,5*m+6,2*m+2,5*m+7,2*m+3,6*m+8,2*m+4,m]
        order = [8,7,6,5,4,3,2,0,1]
        rows = [[i,5*m+8+i,4*m+4-2*i,4*m+6+i,m+1+i,4*m+5-2*i] for i in range(m)]
    left = [row[i] for row in rows for i in (0,2,1)]
    right = [row[i] for row in reversed(rows) for i in (3,5,4)]
    right[-2], right[-1] = right[-1], right[-2]
    return left + [head[i] for i in order] + right


def holes(c, r):
    """First labels of omitted triples, measured before adding 2t."""
    if c % 2:
        return [] if r == 0 else [c//2+r+r*(c//3)-3]
    m = c//6 - 5 + r
    return [[4*m+17], [4*m+7,5*m+22], [4*m+12,7*m+16]][r]


def check_geometry(vertices, anchors, ones, twos):
    """Check all singleton lines, cycle edges and anchor incidences directly."""
    lines = [[] for _ in range(N)]
    for j, (x,y,z) in enumerate(vertices + anchors + ones + twos):
        for line in (99*y+z,9801+99*x+z,19602+99*x+y):
            lines[line].append(j)
    c = len(vertices)
    visible = c+len(anchors)
    singles = [row[0] for row in lines if len(row)==1]
    require(sorted(singles)==list(range(visible)), "wrong singleton lines")
    edges = set()
    hits = [[] for _ in anchors]
    for row in lines:
        require(len(row) in (1,2), "wrong line size")
        if len(row)==1:
            continue
        i,j = row
        if i < c:
            require(j < c and j-i in (1,c-1), "wrong adjacency")
            edges.add((i,j))
        else:
            require(i < visible <= j, "wrong anchor incidence")
            hits[i-c].append(1 if j < visible+len(ones) else 2)
    require(len(edges)==c and all(sorted(x)==[1,2] for x in hits), "missing neighbor")


@lru_cache(1)
def certificate(c):
    limits(c)
    key, vertices, anchors, ones, twos, permutations = json.loads(records()[(14688-c)//9])
    require(type(key) is int and key == c and len(vertices) == c, "wrong row")
    require(len(ones) == len(twos) and 3*len(ones) == len(anchors) == (N-2*c)//3, "frame")
    points = vertices + anchors + ones + twos
    require(len(points) == len(set(points)) == (5*N-c)//9, "support")
    vertices, anchors, ones, twos = [[decode(99,p) for p in group]
                                     for group in (vertices,anchors,ones,twos)]
    check_geometry(vertices, anchors, ones, twos)
    if c % 2:
        require(permutations == [], "unexpected label data")
        modified = odd_labels(c, True)
        permutations = [odd_labels(c, False), modified, [c-1-x for x in modified]]
    require(len(permutations) == 3, "missing labeling")
    for r, labels in enumerate(permutations):
        require(all(type(x) is int for x in labels) and sorted(labels)==list(range(c)), "labels")
        edges = [x+y for x,y in zip(labels,labels[1:]+labels[:1])]
        missing = [b+i for b in holes(c,r) for i in range(3)]
        start = c//2+r
        require(sorted(edges+missing)==list(range(start-len(missing),start+c)), "edge sums")
    return vertices, anchors, ones, twos, permutations


@lru_cache(1)
def tail():
    rows = json.loads((ROOT/"tail99.json").read_bytes())["99"]
    require(len(rows)==16335 and sums(99,rows,True)==list(range(29391,29391+N)), "tail")
    return rows


def construct(a):
    require(type(a) is int, "integer start required")
    t = max(a,1-N-a)
    if t >= 29391:
        sign = 1 if a == t else -1
        return [[decode(99,p),sign*(v+d*(t-29391))] for p,v,d in tail()]
    if t > HIGH:
        import bands, even
        c = 5*N-9*lower(N,t)
        return (bands if c%2 else even).build(99,a)[1]
    if t == LOW - 1:
        row = json.loads((ROOT/"Cube-99-7357.json").read_bytes())
        return row if a == t else [[p,-v] for p,v in row]
    require(LOW <= t <= HIGH, "start outside this certificate")
    s = lower(N,t)
    c = 5*N-9*s
    first, last = limits(c)
    require(first <= t <= last, "lower bound outside the band")
    k, r = divmod(last-t,3)
    vertices, anchors, ones, twos, permutations = certificate(c)
    gaps = holes(c,r)
    bases = list(range(t+c,t+N-c-3*k-3*len(gaps),3))
    bases += [2*t+b for b in gaps]
    bases += list(range(t+N-3*k,t+N,3))
    require(len(bases) == len(anchors), "triple count")
    sign = 1 if a == t else -1
    out = [[p,sign*(t+x)] for p,x in zip(vertices,permutations[r])]
    out.extend([p,sign*b] for p,b in zip(anchors,bases))
    out.extend([p,sign] for p in ones)
    out.extend([p,2*sign] for p in twos)
    require(len(out) == s, "unexpected support")
    return out


def verify_start(a):
    cells = construct(a)
    s = lower(N,max(a,1-N-a))
    require(check(99,a,cells)==s, "dense verification")
    row = [((x*99+y)*99+z,v) for (x,y,z),v in cells]
    require(sums(99,row)==list(range(a,a+N)), "sparse verification")
    return cells


def audit_band(c):
    first, last = limits(c)
    for t in range(first,last+1):
        for a in (t,1-N-t):
            require(len(verify_start(a))==(5*N-c)//9, "wrong band")
    return 2*(last-first+1)


def existing_band(c):
    # The earlier builders check the dense sums. Recompute sparse sums here.
    last = N-3*c//2
    count = 0
    for t in range(last-12-(c%2),last+1):
        cells = construct(t)
        row = [((x*99+y)*99+z,v) for (x,y,z),v in cells]
        require(len(row)==(5*N-c)//9==lower(N,t), "earlier support")
        require(sums(99,row)==list(range(t,t+N)), "earlier sums")
        count += 1
    return count


def audit(jobs, full=False):
    cycles = list(range(14688,13239,-9))
    starts = [t for c in cycles for t in range(limits(c)[0],limits(c)[1]+1)]
    require(starts == list(range(LOW,HIGH+1)), "missing or overlapping starts")
    records()
    if jobs == 1:
        count = sum(map(audit_band,cycles))
    else:
        from concurrent.futures import ProcessPoolExecutor
        with ProcessPoolExecutor(jobs) as pool:
            count = sum(pool.map(audit_band,cycles))
    for a in (7357,1-N-7357):
        require(len(verify_start(a))==14702, "path support")
        count += 1
    require(count == 4350, "wrong signed count")
    for t in (9532,9545,9546,29390,29391,29392,10**100):
        for a in (t,1-N-t):
            verify_start(a)
    print("Checked both signs at the seams and every affine slope.",flush=True)
    print(f"Side 99 passed. {len(cycles)} cycles, one path, {count} signed arrays and {N*count} sums per method.",flush=True)
    if full:
        from concurrent.futures import ProcessPoolExecutor
        with ProcessPoolExecutor(jobs) as pool:
            total = sum(pool.map(existing_band,range(13239,0,-9),chunksize=4))
        require(total==29391-9532, "earlier coverage")
        print(f"Earlier bands passed. {total} positive starts and {total*N} sums per method.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("start", type=int, nargs="?")
    parser.add_argument("--cells", action="store_true")
    parser.add_argument("--jobs", type=int, default=1)
    parser.add_argument("--full",action="store_true",help="also rebuild all starts 9532 through 29390")
    args = parser.parse_args()
    if args.start is None:
        if args.cells:
            parser.error("supply a start for --cells")
        audit(args.jobs,args.full)
    else:
        if args.full:
            parser.error("omit the start when using --full")
        data = verify_start(args.start)
        summary = dict(side=99,start=args.start,last=args.start+N-1,minimum=len(data))
        print(json.dumps(sorted(data) if args.cells else summary,separators=(",",":")))
