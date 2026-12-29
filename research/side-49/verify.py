"""Finite proof and witness export for signed cubes of side 49.
Python 3.10+, standard library. All checks remain active with python -O.
"""
import argparse
import lzma
from functools import lru_cache
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
TAIL = {49: 7195}
EXAMPLES = {49: (1807, 1808, 1821, 1822)}
if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)  # Keep command-line arithmetic exact on large starts.


def require(test, message):
    if not test:
        raise ValueError(message)


def minimum(n, a):
    require(type(n) is int and n in TAIL and type(a) is int, "side 49 and integer start required")
    t = max(a, 1 - 3*n*n - a)
    if t <= 0:
        return 3601
    if t <= 1807:
        return 3602
    if t == 1808:
        return 3603
    return 4002 - max(0, (14416 - 2*t)//27)


def ranges(n, s):
    """All starts giving minimum s. Null endpoints denote unbounded intervals."""
    N = 3*n*n
    require(type(s) is int and N//2 <= s <= minimum(n, N), "support out of range")

    def first(k):
        lo, hi = -((N-1)//2), TAIL[n]+1
        while lo < hi:
            m = (lo+hi)//2
            if minimum(n, m) < k:
                lo = m+1
            else:
                hi = m
        return lo
    lo, end = first(s), first(s+1)
    hi = None if end > TAIL[n] else end-1
    left = None if hi is None else 1-N-hi
    if s == N//2:
        return [[left, hi]]
    return [[left, 1-N-lo], [lo, hi]]


class Rows:
    """Keep the JSON bytes in memory and decode each row on demand."""
    def __init__(self, n):
        with lzma.open(ROOT/"layouts.json.xz", "rb") as f:
            self.positions = json.load(f)
        with lzma.open(ROOT/"values.json.xz", "rb") as f:
            self.lines = f.read().splitlines()
        self.n = n
        self.low = 1
        require(len(self.lines) == TAIL[n]-self.low, "wrong row count")
        require(self.lines[0].startswith(b"[") and self.lines[-1].endswith(b"]"), "bad table")
        self.lines[0] = self.lines[0][1:]
        self.lines[-1] = self.lines[-1][:-1]

    def __len__(self):
        return len(self.lines)

    @lru_cache(maxsize=2)
    def __getitem__(self, i):
        raw = self.lines[i]
        if i+1 < len(self):
            require(raw.endswith(b","), "missing comma")
            raw = raw[:-1]
        key, layout, values = json.loads(raw)
        require(type(layout) is int and 0 <= layout < len(self.positions), "bad layout index")
        row = list(zip(self.positions[layout],values,strict=True))
        t = self.low+i
        require(type(key) is int and key == t, "missing or repeated start")
        require(type(row) is list and len(row) == minimum(self.n,t), f"wrong size at {t}")
        return key, row


table = lru_cache(maxsize=1)(Rows)


def decode(n, i):
    require(type(i) is int and 0 <= i < n**3, "invalid position")
    return [i//(n*n), i//n % n, i % n]


@lru_cache(None)
def tail(n):
    data = json.loads((ROOT/"tail.json").read_text())
    require(len(data) == minimum(n, TAIL[n]), "wrong tail support")
    for i, v, d in data:
        decode(n, i)
        require(type(v) is int and v > 0 and type(d) is int and d in (0, 1), "bad tail data")
    return data


def construct(n, a):
    N = 3*n*n
    t = max(a, 1-N-a)
    sign = 1 if t == a else -1
    if t >= TAIL[n]:
        return [[decode(n, i), sign*(v+(t-TAIL[n])*d)] for i, v, d in tail(n)]
    if t <= 0:
        from intervals import construct as central
        return central(n,a)
    row = table(n)[t-1][1]
    cells = []
    for i, v in row:
        require(type(v) is int and v != 0, "nonzero integer required")
        cells.append([decode(n, i), sign*v])
    return cells


def line_sums(n, cells):
    """Materialize the entire cube, then inspect it one direction at a time."""
    require(type(cells) is list, "expected a list of sparse entries")
    grid = [0]*(n**3)
    for point, value in cells:
        require(type(point) is list and len(point) == 3 and all(
            type(i) is int and 0 <= i < n for i in point), "bad coordinate")
        require(type(value) is int and value != 0, "bad cell value")
        x, y, z = point
        k = (n*x+y)*n+z
        require(grid[k] == 0, "repeated cell")
        grid[k] = value
    square = n*n
    sums = []
    for i in range(n):
        for j in range(n):
            k = n*i+j
            sums.append(sum(grid[k::square]))
            b = square*i
            sums.append(sum(grid[b+j:b+square:n]))
            sums.append(sum(grid[n*k:n*k+n]))
    return sums


def check(n, a, cells):
    """Test feasibility independently of the formula and the stored examples."""
    require(type(a) is int, "integer start required")
    require(sorted(line_sums(n, cells)) == list(range(a, a+3*n*n)), f"wrong sums at {a}")
    return len(cells)


def reject(n, a, cells):
    try:
        check(n, a, cells)
    except ValueError:
        return
    raise RuntimeError(f"accepted invalid data at {a}")


def verify_slice(bounds):
    n, begin, end = bounds
    N = 3*n*n
    cases = 0
    for t in range(begin, end):
        for sign, a in [(1,t), (-1,1-N-t)]:
            cells = construct(n, a)
            if sign < 0 and a == t:
                cells = [[p, -v] for p, v in cells]
            size = check(n, a, cells)
            require(size == minimum(n, a), f"bound missed at {a}")
            require(any((l is None or l <= a) and (h is None or a <= h)
                        for l, h in ranges(n, size)), "inverse range error")
            p, v = cells[0]
            reject(n, a+1, cells)
            reject(n, a, [[p, v+(1 if v > 0 else -1)]]+cells[1:])
            cases += 1
    return cases


def verify(n, jobs=1):
    N = 3*n*n
    low, high = -((N-1)//2), TAIL[n]
    if jobs == 1:
        cases = verify_slice((n, low, high))
    else:
        from concurrent.futures import ProcessPoolExecutor
        spans = [(n, t, min(t+128, high)) for t in range(low, high, 128)]
        with ProcessPoolExecutor(jobs) as pool:
            cases = sum(pool.map(verify_slice, spans))
    require(cases == 2*(high-low), "missing signed checks")
    # This is a symbolic certificate of the entire infinite tail. Every line
    # has slope one, and each intercept is positive with nonnegative slope.
    b = TAIL[n]
    require(check(n, b, construct(n, b)) == minimum(n, b), "bad intercepts")
    slopes = [[decode(n, i), d] for i, v, d in tail(n) if d]
    require(line_sums(n, slopes) == [1]*N, "a line has slope other than one")
    for t in (b, b+1, N, 10**100):
        for a in (t, 1-N-t):
            require(check(n, a, construct(n, a)) == minimum(n, b), "tail failure")
    for s in range(N//2, minimum(n, b)+1):
        for l, h in ranges(n, s):
            if l is not None:
                require(minimum(n, l) == s and minimum(n, l-1) != s, "left endpoint error")
            if h is not None:
                require(minimum(n, h) == s and minimum(n, h+1) != s, "right endpoint error")
    for a in EXAMPLES[n]:
        sample = json.loads((ROOT/f"Cube-{n}-{a}.json").read_text())
        require(construct(n, a) == sample and check(n, a, sample) == minimum(n, a), "sample mismatch")
    print(f"Side {n} passed. {len(table(n))} stored positive rows, {cases} signed checks, {cases*N} line sums.")
    print(f"Rejected {cases} changed starts and {cases} altered cells. Verified all {N} slopes.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("side", type=int, choices=sorted(TAIL), nargs="?")
    parser.add_argument("start", type=int, nargs="?")
    parser.add_argument("--check", type=Path, help="verify a supplied JSON array")
    parser.add_argument("--summary", action="store_true")
    parser.add_argument("--formula", action="store_true", help="evaluate without generating cells")
    parser.add_argument("--jobs", type=int, default=1, help="workers for a full audit")
    args = parser.parse_args()
    if args.start is None:
        if args.check or args.summary or args.formula:
            parser.error("supply a side and start for --check or --summary")
        for side in ([args.side] if args.side else TAIL):
            verify(side, args.jobs)
    else:
        n, a = args.side, args.start
        if args.formula:
            if args.check:
                parser.error("--formula and --check cannot be combined")
            m = minimum(n,a)
            print(json.dumps(dict(side=n,start=a,last=a+3*n*n-1,minimum=m,starts=ranges(n,m))))
            sys.exit()
        cells = json.loads(args.check.read_text()) if args.check else construct(n, a)
        s = check(n, a, cells)
        m = minimum(n, a)
        require(s >= m, "contradiction with lower bound")
        if args.check or args.summary:
            print(json.dumps(dict(side=n, start=a, last=a+3*n*n-1, lines=3*n*n, support=s,
                                  minimum=m, optimal=s == m, starts=ranges(n, m))))
        else:
            require(s == m, "constructed array missed the lower bound")
            print(json.dumps(cells, separators=(",", ":")))
