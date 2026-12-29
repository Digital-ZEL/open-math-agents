"""Finite positive-start rows for side 51 and their reflections."""
from functools import lru_cache
from pathlib import Path
import json
from odd_bridge import require


@lru_cache(None)
def load():
    positions,rows = json.loads(Path(__file__).with_name("paths51.json").read_text())
    require(len(positions)==3902 and len(rows)==58,"incomplete finite table")
    return positions,rows


def formula(n,a):
    t = max(a,-7802-a)
    require(type(n) is int and n==51 and type(a) is int and 1900<=t<=1957,"outside the finite rows")
    return dict(side=51,start=a,minimum=3902,reflected=t!=a)


def construct(n,a):
    sign = -1 if formula(n,a)["reflected"] else 1
    positions,rows = load()
    return [[p.copy(),sign*v] for p,v in zip(positions,rows[max(a,-7802-a)-1900],strict=True)]


def check(n,a,cells):
    info = formula(n,a)
    sums = [0]*(3*n*n)
    seen = set()
    for p,v in cells:
        require(len(p)==3 and all(type(x) is int and 0<=x<n for x in p),"coordinates")
        require(tuple(p) not in seen and type(v) is int and v!=0, "duplicate or invalid cell")
        seen.add(tuple(p))
        for i in range(3):
            x,y = p[:i]+p[i+1:]
            sums[(i*n+x)*n+y] += v
    require(sorted(sums)==list(range(a,a+3*n*n)),"sums")
    require(len(seen)==info["minimum"]==(3*n*n+1)//2,"support")
