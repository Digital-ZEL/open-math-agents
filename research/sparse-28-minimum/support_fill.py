"""Recover both induced graphs from a prescribed cut and degree deficits."""

from itertools import combinations
from math import comb


def support_fill(degree, deficits, supports, count_all=False, max_nodes=10000):
    """Complete a labeled maximal triangle-free graph. The order is the sum of the two list lengths."""
    if type(deficits) is not list or type(supports) is not list or not deficits or not supports:
        raise ValueError("supply nonempty deficits and supports")
    f = len(deficits)
    n = f + len(supports)
    if n > 64 or type(degree) is not int or not 1 <= degree < n:
        raise ValueError("need 2 to 64 vertices and a positive degree below the order")
    if any(type(q) is not int or not 1 <= q <= degree for q in deficits):
        raise ValueError("deficits must be positive integers at most the maximum degree")
    if type(count_all) is not bool or type(max_nodes) is not int or not 0 <= max_nodes <= 1000000:
        raise ValueError("count_all is boolean and max_nodes must be 0 through 1000000")
    degree_list = [degree - q for q in deficits] + [degree] * (n - f)
    g = [0] * n
    for i, row in enumerate(supports, f):
        if (
            type(row) is not list
            or any(type(j) is not int or not 0 <= j < f for j in row)
            or len(set(row)) != len(row)
        ):
            raise ValueError("each support must list distinct deficient labels")
        for j in row:
            g[i] |= 1 << j
            g[j] |= 1 << i
    original = g.copy()
    left = (1 << f) - 1
    right = (1 << n) - 1 - left
    possible = [g[i] | ((left if i < f else right) ^ (1 << i)) for i in range(n)]
    pairs = list(combinations(range(n), 2))
    found = visited = 0
    first = None
    cutoff = False

    def positions(bits):
        while bits:
            b = bits & -bits
            yield b.bit_length() - 1
            bits -= b

    def validate(a):
        for i, mask in enumerate(a):
            opposite = right if i < f else left
            if (
                mask.bit_count() != degree_list[i]
                or mask >> i & 1
                or mask >> n
                or (mask & opposite) != original[i]
            ):
                raise ArithmeticError("degree or cut mismatch")
        for i, j in pairs:
            if not ((a[i] >> j & 1) == (a[j] >> i & 1) == (not a[i] & a[j])):
                raise ArithmeticError("invalid completion")

    def visit(a, room):
        nonlocal visited, found, first, cutoff
        if visited >= max_nodes:
            cutoff = True
            return
        visited += 1
        while True:
            changed = False
            for i, want in enumerate(degree_list):
                have = a[i].bit_count()
                can = room[i].bit_count()
                if have > want or can < want or a[i] & ~room[i]:
                    return
                if have == can:
                    continue
                if have == want:
                    for j in positions(room[i] & ~a[i]):
                        room[j] &= ~(1 << i)
                    room[i] = a[i]
                    changed = True
                elif can == want:
                    for j in positions(room[i] & ~a[i]):
                        a[j] |= 1 << i
                    a[i] = room[i]
                    changed = True
            for i, j in pairs:
                if a[i] & a[j]:
                    if a[i] >> j & 1:
                        return
                    if room[i] >> j & 1:
                        room[i] &= ~(1 << j)
                        room[j] &= ~(1 << i)
                        changed = True
                elif not a[i] >> j & 1:
                    common = room[i] & room[j]
                    if not common:
                        if not room[i] >> j & 1:
                            return
                        a[i] |= 1 << j
                        a[j] |= 1 << i
                        changed = True
                    elif not room[i] >> j & 1 and common.bit_count() == 1:
                        k = common.bit_length() - 1
                        a[i] |= common
                        a[j] |= common
                        a[k] |= (1 << i) | (1 << j)
                        changed = True
            if not changed:
                break
        options = [
            (comb((room[i] & ~a[i]).bit_count(), v - a[i].bit_count()), i)
            for i, v in enumerate(degree_list)
            if a[i].bit_count() < v
        ]
        if not options:
            validate(a)
            found += 1
            if first is None:
                first = [[i, j] for i, j in pairs if a[i] >> j & 1]
            return
        _, i = min(options)
        for neighbors in combinations(
            positions(room[i] & ~a[i]), degree_list[i] - a[i].bit_count()
        ):
            child = a.copy()
            for j in neighbors:
                child[i] |= 1 << j
                child[j] |= 1 << i
            visit(child, room.copy())
            if cutoff or (found and not count_all):
                return

    visit(g, possible)
    exact = not cutoff and (count_all or not found)
    return dict(
        status="completed" if found else "inconclusive" if cutoff else "excluded",
        vertices=n,
        deficient_vertices=f,
        degree=degree,
        visited=visited,
        found=found,
        count=found if exact else None,
        exhaustive=exact,
        cutoff=cutoff,
        edges=first,
        scope="Labeled completions of this cut and degree list only. A null count gives no exact total.",
    )
