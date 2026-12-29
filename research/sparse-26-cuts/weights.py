"""Necessary conditions on low and threshold weights around a maximum-degree pivot."""

from collections import Counter
from itertools import combinations, combinations_with_replacement


def independent(mask, rows):
    return all(not mask & row for i, row in enumerate(rows) if mask >> i & 1)


def cost(group, weights, rows):
    return sum(weights[i] for i in group) + sum(rows[i] >> j & 1 for i, j in combinations(group, 2))


def low_graphs(weights, k, rows=()):
    """All labeled low graphs in this weight order, by increasing vertex index."""
    j = len(rows)
    if j == len(weights):
        yield rows
        return
    tests = [
        (sum(1 << i for i in group), bound - weights[j] - cost(group, weights, rows))
        for size, bound in [(k, 14), (k - 1, 8)]
        for group in combinations(range(j), size - 1)
    ]
    for p in range(1 << j):
        if independent(p, rows) and all((p & g).bit_count() >= need for g, need in tests):
            extended = tuple(row | ((p >> i & 1) << j) for i, row in enumerate(rows)) + (p,)
            yield from low_graphs(weights, k, extended)


def extend(d, weights, rows, count, exact, stats):
    """Relax all untested edges. Only low vertices have capacity constraints here."""
    k, a = 13 - d, d - 5
    points = range(len(rows))
    capacity = [d - w - row.bit_count() for w, row in zip(weights, rows)]
    if min(capacity) < 0:
        return False

    def enough(masks, internal):
        return all(
            cost(group, weights, rows)
            + a * len(masks)
            + internal
            + sum(p >> i & 1 for p in masks for i in group)
            >= 14
            for group in combinations(points, k - len(masks))
        )

    choices = [p for p in range(1 << len(rows)) if independent(p, rows) and enough([p], 0)]
    stats["masks"] += len(choices)
    pairs = {(p, q) for p in choices for q in choices if p <= q and enough([p, q], int(not p & q))}
    repeat = {p for p in choices if not p or enough([p, p, p], 0)}

    def search(prefix, start, free):
        stats["nodes"] += 1
        if len(prefix) == count:
            return not exact or sum(free) == 0
        for j in range(start, len(choices)):
            p = choices[j]
            if any((q, p) not in pairs for q in prefix):
                continue
            if p not in repeat and prefix.count(p) >= 2:
                continue
            new = [x - (p >> i & 1) for i, x in enumerate(free)]
            if min(new) >= 0 and search(prefix + [p], j, new):
                return True
        return False

    return search([], 0, capacity)


def verify(d):
    if d not in (8, 9):
        raise ValueError("degree eight or nine required")
    n, k, a = 25 - d, 13 - d, d - 5
    cap = {8: 46, 9: 58}[d]
    stats = Counter()
    if n * a <= cap:
        raise ValueError("empty low set not excluded")
    for size in range(1, {8: 8, 9: 6}[d] + 1):
        for weights in combinations_with_replacement(range(1, a), size):
            lower = sum(weights) + a * (n - size)
            if lower > cap:
                continue
            stats["weights"] += 1
            count = max(0, n - size - (cap - lower))
            if not 0 <= count <= n - size:
                raise ValueError("threshold count out of range")
            for rows in low_graphs(weights, k):
                stats["graphs"] += 1
                if extend(d, weights, rows, count, cap == lower, stats):
                    raise ValueError(("unresolved", weights, rows))
    print(
        "degree",
        d,
        "weight tuples",
        stats["weights"],
        "low graphs",
        stats["graphs"],
        "masks",
        stats["masks"],
        "nodes",
        stats["nodes"],
        "survivors 0",
    )


if __name__ == "__main__":
    verify(8)
    verify(9)
