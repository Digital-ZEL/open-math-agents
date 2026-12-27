"""Generate a sparse integer cube with consecutive sums beginning at START.

    python3 -B generate_fixed.py 47 -5
    python3 -B generate_fixed.py --test

Output is a JSON list of [[x,y,z],value] entries, with zero-based coordinates
and omitted cells equal to zero. At order two the support is optimal. At
higher orders the offset minimizes support among cyclic translations of
the supplied zero-start cube. The global minimum can be smaller.
"""
import argparse
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "certified-cubes"))
import shifted


# TwoWitness.lean, in binary coordinate order 000, 001, ..., 111.
_TWO = {
    -5: (0, -5, -3, 1, 2, 4, 3, 0),
    -4: (0, -4, -2, 1, 2, 4, 5, 0),
    -3: (0, -3, -1, 1, 2, 6, 5, 0),
    -2: (0, -2, 4, 1, 6, 2, 3, 0),
    -1: (0, -1, 3, 1, 2, 6, 7, 0),
     0: (0, 0, 1, 2, 4, 6, 4, 5),
     1: (0, 1, 5, 2, 4, 8, 6, 0),
     2: (0, 2, 6, 3, 4, 8, 7, 0),
}


def _two(start):
    # Negation takes the interval [a, a+11] to [-11-a, -a].
    a, sign = (start, 1) if start >= -5 else (-11 - start, -1)
    values = _TWO[a] if a <= 2 else (0, a, a+4, 3, a+2, 8, 7, a-2)
    return [((i // 4, i // 2 % 2, i % 2), sign * v)
            for i, v in enumerate(values) if v]


def build(n, start):
    """Return (sorted sparse entries, offset). Order two has offset None."""
    if type(n) is not int or n < 2 or type(start) is not int:
        raise ValueError("expected integer order n >= 2 and integer start")
    if n == 2:
        return _two(start), None

    base = shifted.build(n, 0)
    if start == 0:
        return base, 0

    # Each occupied cell lies in one offset. Relative to adding n² new
    # cells, overlap saves one cell, and cancellation saves one more.
    savings = [0] * n
    for (x, y, z), value in base:
        savings[(z - x - y) % n] += 1 + (value == -start)
    b = savings.index(max(savings))  # smallest maximizing offset

    cells = dict(base)
    for x in range(n):
        for y in range(n):
            p = (x, y, (x + y + b) % n)
            value = cells.get(p, 0) + start
            if value:
                cells[p] = value
            else:
                del cells[p]
    return sorted(cells.items()), b


def _check(n, start, entries):
    shifted.check(n, start, entries)
    size = len(entries)
    optimum = 14 if n == 3 else 3 * n * n // 2
    if n == 2 and size != (6 if -13 <= start <= 2 else 7):
        raise ValueError("wrong support for order two")
    if start == 0 and size != optimum:
        raise ValueError("wrong zero-start support")
    if not optimum <= size or n * size + optimum > n * (optimum + n * n):
        raise ValueError("support violates the overlap bound")


def _brute(n, start):
    """Independently translate all n squares and count occupied cells."""
    base = dict(shifted.build(n, 0))
    options = []
    for b in range(n):
        cells = base.copy()
        for x in range(n):
            for y in range(n):
                p = (x, y, (x + y + b) % n)
                cells[p] = base.get(p, 0) + start
        options.append((sum(v != 0 for v in cells.values()), b))
    return min(options)


def test():
    samples = [(2, a) for a in (*range(-14, 4), -10**30, 7, 10**30)]
    samples += [(n, a) for n in (3, 4, 5, 47, 48, 49) for a in (-5, 0, 7)]
    samples += [(3, -4), (3, -3), (4, -34), (48, -4610)]
    checked_offsets = 0
    for n, start in samples:
        entries, b = build(n, start)
        decoded = json.loads(json.dumps(entries))
        _check(n, start, decoded)
        if n == 2:
            if b is not None:
                raise AssertionError("unexpected order-two offset")
        else:
            expected = _brute(n, start)
            if (len(entries), b) != expected:
                raise AssertionError((n, start, len(entries), b, expected))
            checked_offsets += n

        # Keep the support fixed and perturb three incident line sums.
        decoded[0][1] += 1 if decoded[0][1] > 0 else -1
        try:
            shifted.check(n, start, decoded)
        except ValueError as error:
            if "expected line sum" not in str(error):
                raise
        else:
            raise AssertionError(f"corruption accepted at n={n}, start={start}")

    print(f"Verified {len(samples)} cubes and support bounds, checked "
          f"{checked_offsets} offsets and rejected {len(samples)} corruptions.")


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("n", type=int, nargs="?", metavar="N")
    parser.add_argument("start", type=int, nargs="?", metavar="START")
    parser.add_argument("--test", action="store_true", help="run regression checks")
    args = parser.parse_args()
    if args.test:
        if args.n is not None or args.start is not None:
            parser.error("--test takes no positional arguments")
        test()
        return
    if args.n is None or args.start is None:
        parser.error("supply N and START, or use --test")
    try:
        entries, _ = build(args.n, args.start)
        _check(args.n, args.start, entries)
    except ValueError as error:
        parser.error(str(error))
    print(json.dumps(entries, separators=(",", ":")))


if __name__ == "__main__":
    main()
