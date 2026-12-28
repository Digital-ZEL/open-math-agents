"""Build and check support sets attaining equality in the incidence bound.
Without arguments, verify every building block, the small exception and assembly tests.
For one layout use e.g. python3 layouts.py 30 1382 --positions
--distinct gives positive values with distinct sums. Gaps between sums are allowed.
"""
import argparse
from itertools import product
import json
from pathlib import Path

data = json.loads(Path(__file__).with_name("positions.json").read_text())

def need(test, message):
    if not test:
        raise ValueError(message)

def interval(n):
    return (3*n*n+1)//2, (5*n*n)//3

def points(n, row):
    for k in row:
        need(type(k) is int and 0 <= k < n**3, "bad position")
        yield (k//(n*n), k//n % n, k % n)

def lines(n, p):
    x,y,z = p
    return y*n+z, n*n+x*n+z, 2*n*n+x*n+y

def check(n, support, hole=0):
    """Use every pair except pairs entirely in the first hole indices."""
    counts = [0]*(3*n*n)
    need(len(set(support)) == len(support), "duplicate cell")
    for p in support:
        need(len(p)==3 and all(type(x) is int and 0 <= x < n for x in p), "coordinate")
        for l in lines(n,p):
            counts[l] += 1
    N = 3*(n*n-hole*hole)
    need(counts.count(0)==3*hole*hole and max(counts)<=2, "line multiplicity")
    for d,i,j in product(range(3),range(hole),range(hole)):
        need(counts[d*n*n+i*n+j]==0, "incorrect hole")
    hidden = set()
    for p in support:
        q = lines(n,p)
        singles = sum(counts[l]==1 for l in q)
        need(singles<=1, "repeated singleton")
        if not singles:
            need(hidden.isdisjoint(q), "two hidden cells share a line")
            hidden.update(q)
    s = len(support)
    r = N-counts.count(1)-len(hidden)
    need(r == 5*N-9*s and counts.count(1)==2*N-3*s, "incidence equality")
    return dict(side=n,support=s,lines=N,singletons=counts.count(1),hidden=len(hidden)//3,surviving=r)

def latin(m,i,j):
    # Odd order uses division by two. In even order prolong the square on
    # m-1 symbols along the transversal (i,i+1).
    d = m if m%2 else m-1
    if i==j:
        return i
    if i==d:
        i=(j-1)%d
    elif j==d:
        j=(i+1)%d
    elif d<m and j==(i+1)%d:
        return d
    return ((i+j)*((d+1)//2))%d

def full(n,s):
    return points(n,data["full"][str(n)][str(s)])

def construct(n,s):
    need(type(n) is int and n>=2 and type(s) is int, "integer n >= 2 and integer s required")
    lo,hi = interval(n)
    need(lo<=s<=hi and (n,s)!=(3,14), "outside the attainable equality range")
    if n<18:
        return list(full(n,s))
    m,h = divmod(n,6)
    b = 6+h
    base,top = interval(b)
    extra = s-lo
    # Each off-diagonal block can absorb every extra count from zero to six.
    room = 6*m*(m-1)
    core = int(extra>room)
    extra -= core*(top-base)
    width = 6+2*h
    wide = max(0,(extra-room+width-1)//width)
    extra -= wide*width
    need(0<=wide<=m-1 and 0<=extra<=room, "allocation")
    shared = list(range(h))
    groups = [list(range(h+6*i,h+6*i+6)) for i in range(m)]
    out = []
    for i,j in product(range(m),repeat=2):
        if i==j:
            g = shared + groups[i]
            if i==0:
                row = full(b,top if core else base)
            else:
                row = points(b,data["partial"][str(h)][int(i<=wide)])
            out.extend((g[x],g[y],g[z]) for x,y,z in row)
        else:
            u = min(6,extra)
            extra -= u
            a,bx,c = groups[i],groups[j],groups[latin(m,i,j)]
            out.extend((a[x],bx[y],c[z]) for x,y,z in full(6,54+u))
    need(extra==0 and len(out)==s, "support mismatch")
    return out

def distinct(n, support):
    """Keep all different partial line supports distinctly labeled."""
    check(n,support)
    N = 3*n*n
    sums = [0]*N
    cells = []
    for p in support:
        a,b,c = lines(n,p)
        other = {v for i,v in enumerate(sums) if i!=a and i!=b and i!=c}
        t = 1
        while sums[a]+t in other or sums[b]+t in other or sums[c]+t in other:
            t += 1
        need(t<=3*(N-3)+1, "label bound")
        cells.append((p,t))
        for idx in (a,b,c):
            sums[idx]+=t
    need(len(set(sums))==N and min(sums)>0 and max(sums)<=6*N-16, "distinctness")
    return cells

def exception():
    # A 3 by 3 slice is a nine-bit mask with one or two bits per row and column.
    masks = [v for v in range(512) if all(1<=bin(v & (r<<k)).count("1")<=2
             for r,ks in ((7,(0,3,6)),(73,(0,1,2))) for k in ks)]
    pop = [bin(i).count("1") for i in range(512)]
    total = 0
    for x,y,z in product(masks,repeat=3):
        if (x|y|z)!=511 or x&y&z or pop[x]+pop[y]+pop[z]!=14:
            continue
        total += 1
        v = x+(y<<9)+(z<<18)
        row = list(points(3,[i for i in range(27) if v & (1<<i)]))
        counts = [0]*27
        for p in row:
            for l in lines(3,p):
                counts[l]+=1
        need(any(sum(counts[l]==1 for l in lines(3,p))>=2 for p in row), "exception failed")
    need((len(masks),total)==(102,50787), "exception count")
    print(f"Side 3, support 14. All {total} candidates have a repeated singleton.")

def audit():
    total=0
    for n in range(2,18):
        lo,hi=interval(n)
        for s in range(lo,hi+1):
            if (n,s)==(3,14):
                continue
            row = construct(n,s)
            need(len(row)==s,"template size")
            check(n,row)
            total+=1
    for h in range(6):
        n=6+h
        for i in (0,1):
            row=list(points(n,data["partial"][str(h)][i]))
            need(len(row)==(54+18*h if i==0 else 60+20*h), "partial size")
            check(n,row,h)
    print(f"Verified {total} complete templates and 12 partial templates.")
    exception()
    for m in range(3,81):
        v=set(range(m))
        for i in v:
            need(latin(m,i,i)==i and {latin(m,i,j) for j in v}==v and
                 {latin(m,j,i) for j in v}==v, "Latin square")
    runs=0
    for n in range(18,36):
        lo,hi=interval(n)
        for s in range(lo,hi+1):
            check(n,construct(n,s))
            runs+=1
    for n in (36,37,41,42,47,48,53,79,100):
        lo,hi=interval(n)
        for s in (lo,lo+1,(lo+hi)//2,hi-1,hi):
            check(n,construct(n,s))
            runs+=1
    print(f"Verified {runs} assembled supports. Tested Latin squares through order 80.")
    for n in (2,3,6,11,18,29,30):
        s=interval(n)[0] + int(n==3)
        distinct(n,construct(n,s))
    print("Seven positive labelings passed. These tests allow gaps between sums.")

if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("side",nargs="?",type=int)
    p.add_argument("support",nargs="?",type=int)
    g = p.add_mutually_exclusive_group()
    g.add_argument("--positions",action="store_true")
    g.add_argument("--distinct",action="store_true")
    a = p.parse_args()
    if a.side is None and not (a.positions or a.distinct):
        audit()
    elif a.support is None:
        p.error("supply side and support")
    else:
        row=construct(a.side,a.support)
        summary=check(a.side,row)
        print(json.dumps(distinct(a.side,row) if a.distinct else row if a.positions else summary))
