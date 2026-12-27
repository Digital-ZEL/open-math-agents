"""Export or independently check a sparse integer cube. Python 3.10+.

    python3 -B shifted.py 47 -5
    python3 -B shifted.py 47 -5 --check witness.json
    python3 -B shifted.py --test

Each JSON entry is [[x,y,z],value] with zero-based coordinates. Omitted
cells are zero. The support guarantee for a shifted interval is an upper
bound. The checker uses no constructor, lookup table or shift identity.
"""
import argparse
import json
import sys


def _domain(n, start):
    if type(n) is not int or n < 2 or type(start) is not int:
        raise ValueError("expected integer order n >= 2 and integer start")


def build(n, start):
    """Translate an optimal zero-start cube on the Latin square z = x+y mod n."""
    _domain(n, start)
    if n % 2:
        import odd
        cells = dict(odd.build(n))
    else:
        import all_even
        cells = {(x, y, z): v
                 for x, plane in enumerate(all_even.build(n))
                 for y, row in enumerate(plane)
                 for z, v in enumerate(row) if v}
    for x in range(n):
        for y in range(n):
            p = x, y, (x + y) % n
            v = cells.get(p, 0) + start
            if v:
                cells[p] = v
            else:
                cells.pop(p, None)
    return sorted(cells.items())


def check(n, start, entries):
    """Check a sparse witness against the requested interval. Raise on failure."""
    _domain(n, start)
    if not isinstance(entries, list):
        raise ValueError("expected a list of entries")
    square = n * n
    bound = (14 if n == 3 else 3 * square // 2) + square
    if len(entries) > bound:
        raise ValueError(f"support exceeds {bound}")
    # Each cell meets three lines, and at most one line can be empty.
    if len(entries) < square:
        raise ValueError("too few cells to cover all but one line")

    seen = set()
    totals = [0] * (3 * square)
    for i, entry in enumerate(entries):
        if not isinstance(entry, (list, tuple)) or len(entry) != 2:
            raise ValueError(f"expected [position,value] at entry {i}")
        p, v = entry
        if (not isinstance(p, (list, tuple)) or len(p) != 3
                or any(type(a) is not int or not 0 <= a < n for a in p)):
            raise ValueError(f"invalid coordinates at entry {i}")
        x, y, z = p
        if (x, y, z) in seen:
            raise ValueError(f"duplicate cell at entry {i}")
        seen.add((x, y, z))
        if type(v) is not int or v == 0:
            raise ValueError(f"expected a nonzero integer at entry {i}")
        if start >= 0 and v < 0:
            raise ValueError(f"negative value at entry {i} for nonnegative start")
        totals[y*n + z] += v
        totals[square + x*n + z] += v
        totals[2*square + x*n + y] += v

    for offset, actual in enumerate(sorted(totals)):
        expected = start + offset
        if actual != expected:
            raise ValueError(f"expected line sum {expected}, got {actual}")


def test():
    def reject(n, start, entries, reason):
        try:
            check(n, start, entries)
        except ValueError as error:
            if reason in str(error):
                return
            raise
        raise AssertionError(f"accepted invalid data ({reason})")

    orders = (2, 3, 4, 5, 45, 46, 47, 48, 49, 59, 61)
    count = 0
    for n in orders:
        # Include intervals ending at -1 and at 0, both signs, and no shift.
        for start in (-3*n*n, 1-3*n*n, -5, 0, 7, 10**30):
            entries = json.loads(json.dumps(build(n, start)))
            check(n, start, entries)
            if start == 0 and len(entries) != (14 if n == 3 else 3*n*n//2):
                raise AssertionError("zero-start support changed")
            entries[0][1] += 1 if entries[0][1] > 0 else -1
            reject(n, start, entries, "expected line sum")
            count += 1

    # An entry can vanish. A zero line can also contain two opposite entries.
    zero = dict(build(2, 0))
    cancelled = dict(build(2, -2))
    if zero.get((1, 0, 1)) != 2 or (1, 0, 1) in cancelled:
        raise AssertionError("failed to remove a cancelled cell")
    check(2, -2, list(cancelled.items()))
    opposite = dict(build(2, -1))
    if [opposite.get((0, 0, z)) for z in range(2)] != [-1, 1]:
        raise AssertionError("missing signed cancellation on a line")
    check(2, -1, list(opposite.items()))

    valid = build(3, 0)
    p, v = valid[0]
    reject(3, 0, valid + [valid[0]], "duplicate cell")
    reject(3, 0, [(p, -v)] + valid[1:], "negative value")
    for bad in (0, True, 1.0):
        reject(3, 0, [(p, bad)] + valid[1:], "nonzero integer")
    for bad in ((-1, 0, 0), (0, 3, 0), (0, 0, False), (0, 0)):
        reject(3, 0, [(bad, v)] + valid[1:], "invalid coordinates")
    reject(3, 0, [None] + valid[1:], "expected [position,value]")
    reject(3, 0, [((i//9, i//3 % 3, i % 3), 1) for i in range(24)], "support")
    reject(3, -1, valid, "expected line sum")
    reject(1, 0, [], "integer order")
    print(f"Passed {count} interval checks and {count} corruption checks, "
          "plus cancellation, support and input validation tests.")


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("n", type=int, nargs="?")
    parser.add_argument("start", type=int, nargs="?")
    action = parser.add_mutually_exclusive_group()
    action.add_argument("--test", action="store_true", help="run regression tests")
    action.add_argument("--check", metavar="FILE", help="check JSON from FILE or - for stdin")
    args = parser.parse_args()
    if args.test:
        if args.n is not None or args.start is not None:
            parser.error("--test takes no positional arguments")
        test()
        return
    if args.n is None or args.start is None:
        parser.error("supply n and start, or use --test")
    try:
        if args.check is None:
            entries = build(args.n, args.start)
        elif args.check == "-":
            entries = json.load(sys.stdin)
        else:
            with open(args.check, encoding="utf-8") as stream:
                entries = json.load(stream)
        check(args.n, args.start, entries)
    except (ValueError, OSError) as error:
        parser.error(str(error))
    if args.check is None:
        print(json.dumps(entries, separators=(",", ":")))
    else:
        end = args.start + 3*args.n*args.n - 1
        print(f"Verified {len(entries)} nonzeros and all line sums {args.start} through {end}.")


if __name__ == "__main__":
    main()
