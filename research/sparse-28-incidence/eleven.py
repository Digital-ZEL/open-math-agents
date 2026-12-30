"""Check the eleven degree-five vertices by anchoring an independent four-set."""

from itertools import combinations, combinations_with_replacement


def groups(n, k):
    return [sum(1 << i for i in g) for g in combinations(range(n), k)]


def cost(rows, s):
    return sum((a & s).bit_count() for i, a in enumerate(rows) if s >> i & 1) // 2


def check():
    five = groups(11, 5)
    six = groups(11, 6)
    four = groups(11, 4)
    counts = dict(lists=0, degree=0, pairs=0, upper=0, graphs=0, hits=0)
    for masks in combinations_with_replacement(range(1, 16), 7):
        counts["lists"] += 1
        rows = [
            sum(1 << (j + 4) for j, m in enumerate(masks) if m >> i & 1) for i in range(4)
        ] + list(masks)
        if max(r.bit_count() for r in rows) > 4:
            continue
        counts["degree"] += 1
        if any(
            x.bit_count() + y.bit_count() + int(not x & y) < 3 for x, y in combinations(masks, 2)
        ):
            continue
        counts["pairs"] += 1
        edges = [(i, j) for i, j in combinations(range(4, 11), 2) if not rows[i] & rows[j]]
        for i, j in edges:
            rows[i] |= 1 << j
            rows[j] |= 1 << i
        if any(cost(rows, s) < 3 for s in six) or any(not cost(rows, s) for s in five):
            continue
        counts["upper"] += 1

        # Work downward from all possible edges. A tight subset locks every edge inside it.
        def visit(offset):
            fixed = 0
            for sets, minimum in ((six, 3), (five, 1)):
                for s in sets:
                    c = cost(rows, s)
                    if c < minimum:
                        return
                    if c == minimum:
                        fixed |= sum(
                            1 << k for k, (i, j) in enumerate(edges) if s >> i & 1 and s >> j & 1
                        )
            if max(a.bit_count() for a in rows) <= 4 and all(
                not rows[i] & rows[j] for i, j in edges if rows[i] >> j & 1
            ):
                counts["graphs"] += 1
                critical = [s for s in five if cost(rows, s) == 1]
                for size in range(5):
                    for s in (four if size == 4 else groups(11, size)):
                        if cost(rows, s) == 0 and all(s & t for t in critical):
                            counts["hits"] += 1
            for k in range(offset, len(edges)):
                if fixed >> k & 1:
                    continue
                i, j = edges[k]
                rows[i] ^= 1 << j
                rows[j] ^= 1 << i
                visit(k + 1)
                rows[i] ^= 1 << j
                rows[j] ^= 1 << i

        visit(0)
    if counts["hits"]:
        raise ValueError(counts)
    return counts


if __name__ == "__main__":
    print(check())
