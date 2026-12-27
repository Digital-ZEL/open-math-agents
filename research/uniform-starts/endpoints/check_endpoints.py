"""One finite incidence check excludes support 25 at start 26 and 26 at 39.

This checker uses no label tables, search heuristics or precomputed masks.
The inequalities reducing the two cases to these patterns are in order-four.md.
"""
from collections import Counter
from itertools import permutations, product

FULL = (1 << 16) - 1
ROWCOL = tuple([15 << (4*i) for i in range(4)] + [0x1111 << i for i in range(4)])
PERMS = list(permutations(range(4)))


def planes():
    """For every admitted plane, mark cells already on a singleton line."""
    by_size = {k: {} for k in (6, 7, 8)}
    for p in range(FULL + 1):
        size = p.bit_count()
        if size not in by_size:
            continue
        single = 0
        for line in ROWCOL:
            hits = p & line
            if hits.bit_count() not in (1, 2):
                break
            if hits.bit_count() == 1:
                if hits & single:
                    break
                single |= hits
        else:
            by_size[size][p] = single
    return by_size


def representatives(planes6):
    """One six-cell first plane per orbit under row and column permutations."""
    todo = set(planes6)
    while todo:
        p = min(todo)
        cells = [divmod(i, 4) for i in range(16) if p >> i & 1]
        images = {sum(1 << (4*r[y] + c[z]) for y, z in cells)
                  for r, c in product(PERMS, repeat=2)}
        if not images <= planes6.keys():
            raise AssertionError("plane conditions changed under relabeling")
        todo -= images
        yield p


def candidates(layers, first, size):
    """Enumerate every compatible fourth plane after fixing three."""
    for a in first:
        for b in layers[6]:
            for k in range(6, (size - 12)//2 + 1):
                last = layers[size - 12 - k]
                for c in layers[k]:
                    if (k == 6 and b > c) or a & b & c:
                        continue
                    used = a | b | c
                    twice = (a & b) | (b & c) | (c & a)
                    forced = layers[6][a] | layers[6][b] | layers[k][c]
                    required = (FULL ^ used) | (forced & ~twice)
                    optional = used & ~twice & ~required
                    subset = optional
                    while True:
                        d = required | subset
                        if d in last and not (last[d] & ~used):
                            yield (a, b, c, d)
                        if subset == 0:
                            break
                        subset = (subset - 1) & optional


def edge_bound(p):
    """Largest possible start from the sum of all visible-visible edges."""
    # Use distinct indices for cells belonging to different planes.
    lines = [(row & m) << (16*i) for i, row in enumerate(p) for m in ROWCOL]
    lines += [sum((row & (1 << j)) << (16*i) for i, row in enumerate(p))
              for j in range(16)]
    visible = 0
    for line in lines:
        if line.bit_count() not in (1, 2):
            raise AssertionError("wrong line size")
        if line.bit_count() == 1:
            if visible & line:
                raise AssertionError("cell on two singleton lines")
            visible |= line

    degrees = Counter()
    m = 0
    for line in lines:
        if line.bit_count() == 2 and line & visible == line:
            m += 1
            one = line & -line
            degrees[one] += 1
            degrees[line ^ one] += 1
    if not m:
        raise AssertionError("no usable edge")
    minimum = sum(i * d for i, d in enumerate(sorted(degrees.values(), reverse=True)))
    return (sum(range(48-m, 48)) - minimum) // m


def main():
    layers = planes()
    first = list(representatives(layers[6]))
    print("Plane counts", [len(layers[k]) for k in (6, 7, 8)])
    print("First plane representatives", first)
    for size, expected in [(25, 25), (26, 38)]:
        bounds = Counter(edge_bound(p) for p in candidates(layers, first, size))
        if not bounds or max(bounds) != expected:
            raise AssertionError((size, bounds))
        print(f"Support {size}: {sum(bounds.values())} normalized masks, "
              f"largest allowed start {max(bounds)}")


if __name__ == "__main__":
    main()
