"""Necessary conditions on low and threshold weights around a maximum-degree pivot."""

from collections import Counter
from pivot_weights import pivot_weights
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
        for size, bound in [(k, 14), (k - 1, k+4)]
        for group in combinations(range(j), size - 1)
    ]
    for p in range(1 << j):
        if independent(p, rows) and all((p & g).bit_count() >= need for g, need in tests):
            extended = tuple(row | ((p >> i & 1) << j) for i, row in enumerate(rows)) + (p,)
            yield from low_graphs(weights, k, extended)


def extend(d, weights, rows, count, stats):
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
            return True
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


def profiles(d, limit):
    """Enumerate all sorted weights including the entire nonlow tail."""
    a, k, n = d-5, 13-d, 25-d
    if limit >= a*n:
        raise ValueError("the proof requires a low vertex")
    for size in range(1, {8: 8, 9: 6}[d]+1):
        for low in combinations_with_replacement(range(1, a), size):
            spare = limit - sum(low) - (n-size)*a
            if spare < 0:
                continue
            graphs = list(low_graphs(low, k))
            if not graphs:
                continue
            for length in range(min(spare, n-size)+1):
                for extra in combinations_with_replacement(range(a+1, d+1), length):
                    tail = (a,)*(n-size-length) + extra
                    if sum(low)+sum(tail) <= limit:
                        yield low, tail, graphs


def dominates(d, low, tail, rows):
    # Every owner missing vertex i must see some residual neighbor of i.
    for i, row in enumerate(rows):
        neighbors = [w for j, w in enumerate(low) if row >> j & 1]
        bound = low[i] + sum(neighbors)
        h = 11-d
        if len(neighbors) >= h:
            # The low neighbors are independent. A further neighbor must
            # avoid all of them and pass the twelve-vertex test with any h.
            bound += sum(w for w in tail if w+sum(neighbors[:h]) >= 17-d)
        else:
            bound += sum(tail)
        if bound < d:
            return False
    return True


def verify(d, limit, width):
    stats = Counter()
    for low, tail, graphs in profiles(d, limit):
        stats["profiles"] += 1
        result = pivot_weights(d, list(low+tail), width)
        if result["status"] == "inconclusive":
            raise RuntimeError("weight search cutoff")
        if result["status"] == "excluded":
            continue
        stats["packings"] += 1
        for rows in graphs:
            stats["tested"] += 1
            if not extend(d, low, rows, tail.count(d-5), stats):
                continue
            stats["extensions"] += 1
            if dominates(d, low, tail, rows):
                raise ValueError(("unresolved", d, low, tail, rows))
    print(d, limit, width, *(stats[x] for x in ("profiles", "packings", "tested", "extensions")), 0)


if __name__ == "__main__":
    print("degree limit width profiles packable low_graphs extensions survivors")
    for args in [(8, 50, 7), (9, 58, 8), (9, 60, 7)]:
        verify(*args)
