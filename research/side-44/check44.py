"""Audit all side-44 witnesses. Pass --jobs 4 to split the finite checks."""
import argparse
from concurrent.futures import ProcessPoolExecutor
import json
from audit import lower, sums
from side44 import N, ROOT, TAIL, construct, minimum, ranges, read
from verify import check, line_sums, reject, require


def row(cells):
    return [[(x*44+y)*44+z,v] for (x,y,z),v in cells]


def finite(span):
    count = 0
    for t in range(*span):
        m = lower(N,t)
        for a in (t,1-N-t):
            cells = construct(a)
            require(check(44,a,cells) == m == minimum(a), f"support at {a}")
            require(sums(44,row(cells)) == list(range(a,a+N)), f"sparse sums at {a}")
            require(any((lo is None or lo<=a) and (hi is None or a<=hi)
                        for lo,hi in ranges(m)), "inverse range")
            p,v = cells[0]
            reject(44,a+1,cells)
            reject(44,a,[[p,v+(1 if v>0 else -1)]]+cells[1:])
            count += 1
    return count


def audit_tail():
    tail = read("tail")
    require(len(tail)==lower(N,TAIL)==3227 and lower(N,TAIL-1)==3226, "threshold")
    data = [[(x*44+y)*44+z,v,d] for (x,y,z),v,d in tail]
    require(sums(44,data,True)==list(range(TAIL,TAIL+N)), "affine tail")
    require(line_sums(44,[[p,d] for p,v,d in tail if d])==[1]*N, "slopes")
    for t in (TAIL,TAIL+1,N,10**100):
        for a in (t,1-N-t):
            require(check(44,a,construct(a))==minimum(a)==3227, "tail witness")
    for s in range(2904,3228):
        for lo,hi in ranges(s):
            if lo is not None:
                require(minimum(lo)==s and minimum(lo-1)!=s, "left endpoint")
            if hi is not None:
                require(minimum(hi)==s and minimum(hi+1)!=s, "right endpoint")
    require(construct(1452)==json.loads((ROOT/"Cube-44-1452.json").read_bytes()), "boundary")
    require(construct(1442)==json.loads((ROOT/"Cube-44-1442.json").read_bytes()), "new example")
    print(f"Verified all {N} slopes and inverse ranges for all 324 support sizes.",flush=True)


def audit_cycle():
    cycle = read("cycle")
    edges = set()
    incidence = {}
    for j,p in enumerate(cycle):
        for d in range(3):
            incidence.setdefault((d,*p[:d],*p[d+1:]),[]).append(j)
    require(len(cycle)==2904 and len(incidence)==N, "cycle coverage")
    singles = []
    for indices in incidence.values():
        if len(indices)==1:
            singles.extend(indices)
        else:
            edges.add(tuple(indices))
    require(sorted(singles)==list(range(2904)), "singletons")
    require(edges=={(i,i+1) for i in range(2903)}|{(0,2903)}, "adjacent pairs")


def audit(jobs,part):
    audit_tail()
    audit_cycle()
    first,last = {"all":(-2903,TAIL),"lower":(-2903,1443),"upper":(1443,TAIL)}[part]
    spans = [(x,min(last,x+81)) for x in range(first,last,81)]
    if jobs == 1:
        count = sum(map(finite,spans))
    else:
        with ProcessPoolExecutor(jobs) as pool:
            count = sum(pool.map(finite,spans))
    require(count==2*(last-first), "finite range")
    print(f"Reflected starts {first} to {last-1}. Verified {count} signed arrays and "
          f"{count*N} sums per method. Rejected {count} wrong starts and {count} changed cells.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs",type=int,default=1)
    parser.add_argument("--part",choices=("lower","upper","all"),default="all")
    args = parser.parse_args()
    audit(args.jobs,args.part)
