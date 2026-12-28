"""Classify odd expansions of the stored finite rows and check their geometry.
Use --expand 3 or --expand 5 to reconstruct every sharp example at that factor.
"""
import argparse
from collections import Counter
from lift import build, coloring
from verify import construct, minimum, require, table

def classify(n, t, s):
    N = 3*n*n
    if 2*s == N:
        return "half"
    require(t > 0, "unexpected nonpositive seed")
    delta = 2*N+1-2*t - 3*(5*N-9*s)
    require(delta >= 0, "negative slack")
    return delta

def sharp(kind, m):
    return kind == "half" or m*m*kind < 27

def scaled_lower(n, t, m):
    W = m*m
    N = 3*n*n*W
    x = W*t - W//2
    if x <= 0:
        return N//2
    r = max(0, (2*N+1-2*x)//3)
    return max((N+1)//2, (5*N-r+8)//9) + int(N%2 and 4*x == N+29)

def audit(n, start, base, count, expand):
    N = 3*n*n
    seeds = []
    for t,row in table(n):
        good = coloring(n, construct(n,t)) is not None
        require(good == (t != 0 if n == 38 else t > 0), f"geometry at {n}, {t}")
        if not good:
            continue
        s = len(row)
        kind = classify(n,t,s)
        require(minimum(n,t) == s, "seed support")
        for m in (3,5,7,9,101):
            require((scaled_lower(n,t,m) == m*m*s) == sharp(kind,m), "criterion")
        seeds.append((t,s,kind))
    require([(t,s) for t,s,k in seeds if k == 0] ==
            [(start+27*j,base+2*j) for j in range(count)], "zero slack")
    kinds = Counter(k for t,s,k in seeds)
    require([kinds[x] for x in ("half",0,1,2)] ==
            ([3248,120,120,120] if n==38 else [0,126,126,127]), "counts")
    print(f"Side {n}, {len(seeds)} eligible rows. Exact counts at factors 3, 5 and every odd factor >=7:",
          *(sum(sharp(k,m) for t,s,k in seeds) for m in (3,5,7)), flush=True)
    m = expand or 3
    done = 0
    for t,s,k in seeds:
        if (sharp(k,m) if expand else k == 0):
            report,_ = build(n,t,m)
            require(report["minimum"] == m*m*s and report["start"] == m*m*t-m*m//2, "lift")
            done += 1
    print(f"Side {n} passed. Rebuilt and verified {done} expansions at factor {m}.",flush=True)

if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--expand",type=int,choices=(3,5))
    m = p.parse_args().expand
    for n, start, base, count in [(38,1097,2167,120),(39,1175,2284,126)]:
        audit(n,start,base,count,m)
