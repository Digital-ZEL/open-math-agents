"""Small finite checks for the independent weight-two argument."""

from collections import Counter
from itertools import combinations, combinations_with_replacement


def types(n, b):
    result = Counter()
    for edges in combinations(combinations(range(n), 2), b):
        g = [set() for i in range(n)]
        for i, j in edges:
            g[i].add(j)
            g[j].add(i)
        if any(g[i] & g[j] for i, j in edges):
            continue
        sizes = [mask.bit_count() for mask in range(1 << n)
                 if all((mask >> i ^ mask >> j) & 1 for i, j in edges)]
        assert sizes and min(sizes) in (2, 3)
        if n == 5:
            assert all(2 <= len(s) <= 3 for s in g)
        result[min(sizes)] += 1
    return dict(result)


def check():
    assert types(5, 6) == {2: 10}
    assert types(6, 8) == {2: 15, 3: 90}
    assert types(6, 9) == {3: 10}
    hits = []
    for counts in combinations_with_replacement(range(7), 4):
        x = 20 - sum(counts)
        if 0 <= x and sum(counts) >= 16 and x + sum(counts[:2]) + 4 >= 16:
            hits.append((x, *counts))
    assert hits == [(4, 4, 4, 4, 4)]
    rows = []
    for f, b, u in [(5, 6, 2), (5, 6, 3), (6, 8, None), (6, 9, None)]:
        weight = 34 - u if f == 5 else 48 - 2*b
        for j in range(10):
            for a in range(29 - f - j):
                if 2*j + (28 - f - j - a) == weight:
                    rows.append((f, b, u, j, a, 42 if a else 43))
    assert rows == [(5, 6, 2, 9, 0, 43), (5, 6, 3, 8, 0, 43), (5, 6, 3, 9, 1, 42),
                    (6, 9, None, 8, 0, 43), (6, 9, None, 9, 1, 42)]
    print("125 labeled deficient graphs, one ordered count vector, five parameter rows.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run without optimization")
    check()
