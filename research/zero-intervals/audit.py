"""Exact affine identity checks, two independent sum checks and negative controls."""
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from itertools import chain
from intervals import (EXTRA,HEX,construct,core,cuts,decompose,geometry,info,load,parameters,
                       patterns,verify,weights)
from verify import check,require,reject


def marks(rows):
    for R in rows:
        yield from R
        yield from (u+v for u,v in zip(R,R[1:]+R[:1]))


def affine(j,m,P,rings):
    require(list(map(len,rings))==[22,15]+[4]*(3*j),"ring lengths")
    a,b,c,e,f = P
    gaps = cuts(P)
    top = 75+24*j-m
    require(gaps==sorted(gaps) and 1<=gaps[0] and gaps[-1]<=top and
            abs(b+c-e-f)==1,"cuts")
    # Pair (s,x) denotes s*q+x. A half-open interval has affine endpoints.
    def point(x):
        return sum(g<=x for g in gaps), x
    fixed = [(0,0)]
    for ring in rings:
        for u,v in zip(ring,ring[1:]+ring[:1]):
            s,x = point(u)
            t,y = point(v)
            fixed.extend([(s,x),(s+t,x+y)])
    intervals = [((s,x),(s,x+1)) for s,x in fixed]
    # Normalize the 12 progressions, reversing all decreasing ones.
    path = [(2,a,-2),(2,b,1),(8,c,1),(2,a+1,-2),(4,e,1),(6,f,1)]
    all_forms = path+[tuple(x+y for x,y in zip(v,w)) for v,w in zip(path,path[1:]+path[:1])]
    runs = Counter((s,x,d) if d>0 else (s+d,x-d,-d) for s,x,d in all_forms)
    while runs:
        s,x,d = min(runs)
        require(d in (1,2),"stride")
        for i in range(d):
            require(runs.pop((s,x+i,d),0)==1,"missing parity")
        intervals.append(((s,x),(s+d,x)))
    stop = (0,-m)
    for left,right in sorted(intervals):
        require(left==stop,"gap or overlap")
        stop = right
    require(stop==(12,top),"wrong end")


def bases():
    residual = set(range(24))|set(range(30,36))|set(range(45,48))
    require(set(patterns())=={(j,r) for j in range(6) for r in residual} and
            len(load("patterns.json"))==198, "pattern domain")
    count = 0
    for (j,m),(p,rows) in patterns().items():
        affine(j,m,p,rows)
        count += 74+24*j
        for q in (0,1,5,107):
            require(sorted(chain([0],marks(core(j,m,q))))==list(range(-m,75+24*j+12*q-m)),
                    "evaluated pattern")
    strips = load("strips.json")
    require(set(map(int,strips))==set(range(75))-residual,"strip domain")
    short = 0
    for label,rows in strips.items():
        end = int(label)
        require(len(rows)==end//12 and all(len(row)==6 for row in rows) and
                sorted(marks(rows))==list(range(1+end%12,end+1)),"strip")
        short += 12*len(rows)
    for m in chain(range(100001),(10**20,10**100,10**300)):
        u,tail = decompose(m)
        require(u in residual and u+sum(12*p for _,p in tail)==m,"recursion")
        for end,p in tail:
            require(0<12*p<=end and (end<75 or (p>=6 and 0<=15*p-end-1<=14)),"step")
    print(f"198 affine patterns, {count} fixed marks, 42 strips, {short} strip marks. "
          "Checked 100004 decompositions.",flush=True)


def one(arg):
    n,a = arg
    cells = construct(n,a)
    expected = EXTRA.get((n,max(a,1-3*n*n-a)),3*n*n//2)
    require(check(n,a,cells)==verify(n,a,cells)["minimum"]==expected, "support")
    if a in (-75,-1,0) or (n,a) in EXTRA:
        for b,B in [(a+1,cells),(a,[[cells[0][0],cells[0][1]+1]]+cells[1:]),
                    (a,[cells[1]]+cells[1:])]:
            reject(n,b,B)
            try:
                verify(n,b,B)
            except ValueError:
                continue
            raise ValueError("accepted a mutation")
    return 3*n*n


def audit(jobs):
    bases()
    cases = set()
    for n in [*range(47,100),101,117,127,151,201]:
        N = 3*n*n
        sample = [0,1,23,24,29,30,35,36,44,45,47,48,59,60,74,75,76,
                  89,90,96,160,675,N//5,(N-1)//2]
        if n in (49,51,53,55,57,59):
            sample += list(range(76))
        if n%2==0:
            sample = [0,1,47,75,(N-1)//2]
        for m in sample:
            cases.update([(n,-m),(n,1-N+m)])
    for n,t in EXTRA:
        cases.update([(n,t),(n,1-3*n*n-t)])
    for n,t in ((49,1),(99,7355),(52,2005),(45,0)):
        try:
            info(n,t)
        except ValueError:
            continue
        raise ValueError("outside the stated range")
    with ProcessPoolExecutor(jobs) as pool:
        sums = sum(pool.map(one,sorted(cases),chunksize=3))
    print(f"Verified {len(cases)} arrays on {len(set(n for n,a in cases))} sides, "
          f"{sums} line sums per method. Altered cells, duplicate coordinates and shifted targets rejected.")


if __name__=="__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs",type=int,default=2)
    audit(parser.parse_args().jobs)
