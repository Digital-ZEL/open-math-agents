"""One set of occupied cells per odd side n >= 5, throughout the stated interval."""
import argparse
from functools import lru_cache
import json
import lzma
from pathlib import Path
import struct
import two_rows
import staircase
from two_rows import require

ROOT = Path(__file__).resolve().parent


def formula(n,a):
    require(type(n) is int and n>=5 and n%2==1 and type(a) is int,"odd n >= 5 and integer start required")
    t = max(a,1-3*n*n-a)
    end = 2443 if n==57 else (n*n+3)//4
    require(1<=t<=end,"outside the common support interval")
    method = "path" if n==57 else "frames" if n in two_rows.CENTERS or n==53 or n>=59 else "table"
    return dict(side=n,start=a,reflected_start=t,minimum=(3*n*n+1)//2,method=method,last=end)


@lru_cache(maxsize=1)
def table(n):
    raw = lzma.decompress((ROOT/"small"/f"{n}.xz").read_bytes())
    size,end = (3*n*n+1)//2,(n*n+3)//4
    require(len(raw)==size*(4+2*end),"bad table length")
    pos = struct.unpack_from(f"<{size}I",raw)
    require(len(set(pos))==size and max(pos)<n**3,"bad positions")
    return [(i//(n*n),i//n%n,i%n) for i in pos],raw


def construct(n,a):
    info = formula(n,a)
    if info["method"]=="frames":
        return two_rows.construct(n,a)
    if info["method"]=="path":
        return staircase.construct(n,a)
    pts,raw = table(n)
    t,size = info["reflected_start"],info["minimum"]
    values = struct.unpack_from(f"<{size}H",raw,size*(4+2*(t-1)))
    return [[list(p),w if t==a else -w] for p,w in zip(pts,values,strict=True)]


def check(n,a,cells):
    info = formula(n,a)
    require(type(cells) is list and len(cells)==info["minimum"],"wrong support")
    seen = set()
    sums = [0]*(3*n*n)
    for p,w in cells:
        require(len(p)==3 and all(type(i) is int and 0<=i<n for i in p),"bad coordinate")
        require(type(w) is int and w and tuple(p) not in seen,"zero or repeated cell")
        seen.add(tuple(p))
        x,y,z = p
        sums[n*y+z] += w
        sums[n*n+n*x+z] += w
        sums[2*n*n+n*x+y] += w
    require(sorted(sums)==list(range(a,a+3*n*n)),"wrong sums")
    return info


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n",type=int)
    parser.add_argument("a",type=int)
    opt = parser.add_mutually_exclusive_group()
    opt.add_argument("--formula",action="store_true")
    opt.add_argument("--check",type=Path)
    args = parser.parse_args()
    try:
        if args.formula:
            out = formula(args.n,args.a)
        elif args.check:
            out = check(args.n,args.a,json.loads(args.check.read_bytes()))
        else:
            out = construct(args.n,args.a)
            check(args.n,args.a,out)
        print(json.dumps(out,separators=(",",":")))
    except ValueError as exc:
        parser.error(str(exc))
