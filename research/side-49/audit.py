"""Verify side 49 by sparse accumulation. Zero-containing intervals use the general generator."""
from pathlib import Path
import json
import lzma

ROOT = Path(__file__).resolve().parent


def lower(N, t):
    # At most one empty line. An all-positive interval excludes it.
    if t <= 0:
        return N // 2
    R = max(0, (2*N + 1 - 2*t) // 3)
    exceptional = int(N % 2 == 1 and 4*t == N + 29)
    return max((N+1)//2 + exceptional, (5*N - R + 8)//9)


def indices(n, p):
    if type(p) is not int or not 0 <= p < n**3:
        raise ValueError("invalid position")
    x, yz = divmod(p, n*n)
    y, z = divmod(yz, n)
    return yz, n*n + x*n + z, 2*n*n + x*n + y


def sums(n, row, affine=False):
    used = set()
    totals = [0] * (3*n*n)
    slopes = [0] * len(totals)
    for item in row:
        if affine:
            p, value, slope = item
            if type(slope) is not int or slope not in (0, 1) or value <= 0:
                raise ValueError("invalid affine entry")
        else:
            p, value = item
            slope = 0
        if type(value) is not int or not value or p in used:
            raise ValueError("invalid or repeated nonzero entry")
        used.add(p)
        for i in indices(n, p):
            totals[i] += value
            slopes[i] += slope
    if affine and set(slopes) != {1}:
        raise ValueError("tail line with slope other than one")
    return sorted(totals)


def audit(n, root=ROOT):
    N = 3*n*n
    folder = root
    cap = (5*N + 8)//9
    start = -((N-1)//2)
    b = next(t for t in range(1, N+1) if lower(N, t) == cap)
    # The ordinary bound is monotone for t > 0. The exceptional correction
    # occurs strictly below the cap for every side considered here.
    count = b - start
    from intervals import construct
    for t in range(start,1):
        cells = construct(n,t)
        row = [((x*n+y)*n+z,v) for (x,y,z),v in cells]
        if len(row) != lower(N,t) or sums(n,row)!=list(range(t,t+N)):
            raise ValueError(f"central interval at {t}")
        if sums(n,[(p,-v) for p,v in row])!=list(range(1-N-t,1-t)):
            raise ValueError(f"reflected central interval at {t}")
    with lzma.open(folder/"layouts.json.xz","rb") as source:
        layouts = json.load(source)
    seen = set()
    with lzma.open(folder/"values.json.xz", "rb") as source:
        if source.read(1) != b"[":
            raise ValueError("expected an array")
        for expected in range(1, b):
            raw = source.readline()
            end = b",\n" if expected < b-1 else b"]\n"
            if not raw.endswith(end):
                raise ValueError("incorrect table boundary")
            t, ident, weights = json.loads(raw[:-2])
            if type(ident) is not int or not 0 <= ident < len(layouts):
                raise ValueError("wrong layout index")
            seen.add(ident)
            row = list(zip(layouts[ident],weights,strict=True))
            if type(t) is not int or t != expected or len(row) != lower(N, t):
                raise ValueError(f"coverage or support at side {n}, start {expected}")
            if sums(n, row) != list(range(t, t+N)):
                raise ValueError(f"incorrect interval at side {n}, start {t}")
            opposite = 1-N-t
            if sums(n, [(p, -v) for p, v in row]) != list(range(opposite, opposite+N)):
                raise ValueError(f"incorrect reflection at side {n}, start {opposite}")
        if source.read(1):
            raise ValueError("unexpected trailing data")
    if seen != set(range(len(layouts))):
        raise ValueError("unused layout")
    tail = json.loads((folder / "tail.json").read_bytes())
    if len(tail) != cap or sums(n, tail, True) != list(range(b, b+N)):
        raise ValueError(f"wrong tail for side {n}")
    print(f"Side {n} passed, {count} rows from {start} through {b-1}, tail from {b}.", flush=True)
    return count, N*count


if __name__ == "__main__":
    results = [audit(n) for n in (49,)]
    print(f"Checked {sum(r for r, _ in results)} rows and {2*sum(k for _, k in results)} finite sums across both signs.")
    print("The affine tail passed.")
