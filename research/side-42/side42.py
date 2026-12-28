"""Construct a minimum-support signed integer cube of side 42 for any start."""
import argparse
import json
import lzma
from functools import lru_cache
from pathlib import Path
import sys
import bands
import even
import half
from verify import check, require

ROOT = Path(__file__).resolve().parent
N = 5292
TAIL = 5280


def minimum(a):
    require(type(a) is int, "integer start required")
    t = max(a,1-N-a)
    return max(2646,2940-max(0,(10585-2*t)//27))


def ranges(s):
    """All starts giving a minimum of s, with None at an infinite end."""
    require(type(s) is int and 2646 <= s <= 2940, "support out of range")
    if s == 2646:
        return [[-6614,1323]]
    low = (10585-27*(2941-s))//2+1
    if s == 2940:
        return [[None,1-N-low],[low,None]]
    high = (10585-27*(2940-s))//2
    return [[1-N-high,1-N-low],[low,high]]


@lru_cache(None)
def read(name):
    return json.loads((ROOT/(name+".json")).read_bytes())


@lru_cache(1)
def table():
    lines = lzma.decompress((ROOT/"labels.json.xz").read_bytes()).splitlines()
    require(len(lines)==3958 and lines[0][:1]==b"[" and lines[-1][-1:]==b"]", "label table")
    lines[0] = lines[0][1:]
    lines[-1] = lines[-1][:-1]
    return lines


def long_cycle(t):
    i = t+2645-int(t>0)
    line = table()[i]
    if i < 3957:
        require(line.endswith(b","), "missing separator")
        line = line[:-1]
    key, values = json.loads(line)
    points = read("cycle")
    require(type(key) is int and key==t and len(points)==len(values)==2646, "wrong row")
    require(all(type(v) is int for v in values), "integer labels required")
    return [[list(p),v] for p,v in zip(points,values)]


def construct(a):
    require(type(a) is int, "integer start required")
    t = max(a,1-N-a)
    if t >= TAIL:
        cells = [[list(p),v+(t-TAIL)*d] for p,v,d in read("tail")]
    elif t > 1323:
        # A fourteen-start band comes first in each period of 27.
        family = bands if (t-1324)%27 < 14 else even
        return family.build(42,a)[1]
    elif t >= 1314:
        return half.construct(42,a)
    elif t == 0:
        cells = [[list(p),v] for p,v in read("zero")]
    else:
        cells = long_cycle(t)
    return cells if t == a else [[p,-v] for p,v in cells]


def report(a, cells):
    s = check(42,a,cells)
    m = minimum(a)
    require(s >= m, "contradiction with lower bound")
    return dict(side=42, start=a, last=a+N-1, lines=N, support=s, minimum=m,
                optimal=s==m, optimal_start_ranges=ranges(m))


if __name__ == "__main__":
    if hasattr(sys,"set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("start",type=int)
    group = p.add_mutually_exclusive_group()
    group.add_argument("--check",type=Path,help="check a JSON array")
    group.add_argument("--cells",action="store_true",help="export a sparse JSON array")
    args = p.parse_args()
    cells = json.loads(args.check.read_bytes()) if args.check else construct(args.start)
    info = report(args.start,cells)
    if not args.check:
        require(info["optimal"], "minimum missed")
    print(json.dumps(cells if args.cells else info, separators=(",",":")))
