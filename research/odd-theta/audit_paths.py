"""Optional exhaustive check of the second construction after rebuild.py."""
import argparse
from concurrent.futures import ProcessPoolExecutor
from functools import lru_cache
from hashlib import sha256
import lzma
import struct
from audit import dense, lower
from rebuild import SIDES, ROOT, layout
from staircase import construct, check, require


@lru_cache(maxsize=1)
def read(n):
    with lzma.open(ROOT/f"paths{n}.xz","rb") as f:
        data = f.read()
    rec,_,pts = layout(n)
    require(sha256(data).hexdigest()==rec["raw_sha256"],"wrong raw digest")
    size = (3*n*n+1)//2
    require(len(data)==size*(3+2*((3*n*n+25)//4)),"wrong dimensions")
    require(data[:3*size]==bytes(i for p in pts for i in p),"bad placement")
    return pts,data


def run(task):
    n,values = task
    N = 3*n*n
    for t in values:
        if 1<=t<=(N+25)//4:
            pts,data = read(n)
            w = struct.unpack_from(f"<{len(pts)}H",data,len(pts)*(3+2*(t-1)))
            require(min(w)>0,"nonpositive weight")
            positive = list(zip(pts,w,strict=True))
        else:
            positive = construct(n,t)
        for a in (t,1-N-t):
            cells = [[p,v if t==a else -v] for p,v in positive]
            check(n,a,cells)
            require(len(cells)==lower(n,a),"minimum")
            dense(n,a,cells)
    return 2*len(values),2*len(values)*N


if __name__=="__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--sides",nargs="+",type=int,choices=SIDES,default=SIDES)
    p.add_argument("--jobs",type=int,default=1)
    p.add_argument("--part",choices=["path","rest","all"],default="all")
    opts = p.parse_args()
    for n in opts.sides:
        N = 3*n*n
        L = (N+29)//4
        end = N-(12 if n%3==0 else 8)
        ts = [] if opts.part=="rest" else list(range(1,L))
        if opts.part!="path":
            ts.extend(range(-(N//2),1))
            ts.extend(range(L,end+2))
            ts.append(10**40)
        with ProcessPoolExecutor(opts.jobs) as pool:
            results = list(pool.map(run,[(n,ts[i:i+256]) for i in range(0,len(ts),256)]))
        print(n,opts.part,sum(a for a,_ in results),"arrays",sum(b for _,b in results),"sums per method",flush=True)
