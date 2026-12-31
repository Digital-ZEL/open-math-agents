"""Independent integer feasibility calculation for the cut table, Python 3.10+."""
from collections import Counter
from functools import lru_cache
from pathlib import Path

from full_floor import cut_reason, full_floor


def check(condition, details):
    if not condition:
        raise ValueError(details)


@lru_cache(None)
def floor(n, t):
    if n <= 14:
        return 16 + t if n == 14 else 0
    prior = floor(n - 1, t)
    for size in range(prior, n * n // 4 + 1):
        if (n - 2) * size < n * prior:
            continue
        for z in range(1, n):
            if z * n < 2 * size or size - z < prior:
                continue
            forced = n - (n * z - 2 * size)
            if any(n - k >= 14 and forced >= threshold and
                   size - k * z < floor(n - k, t)
                   for k, threshold in [(4, 9), (3, 6), (2, 3)]):
                continue
            if n == 15:
                return size
            cap = min(z, size - z - floor(n - 2, t))
            if cap * (n - 1) < 2 * (size - z):
                continue
            # Enumerate the possible degree sum on the independent neighbors.
            for hits in range(z, z * z + 1):
                if 2 * size - z - hits > (n - z - 1) * cap:
                    continue
                if all(hits * k <= z * (size - floor(n - k, t))
                       for k in range(2, min(n - 14, z) + 1)):
                    return size
    return n * n + 1


def alternative(d, m, e, f, b):
    p = 28 - f
    t = 14 * d - e
    a = p * d + b - e
    s = m + d * d - e
    if a < floor(p, t):
        return "complement"
    for z in range(1, p):
        missing = d - z
        if not 0 <= missing <= s or (s and not missing) or s - missing > 2 * t - f:
            continue
        if z < d - 7 or a - z < floor(p - 1, t) or p * z < 2 * a:
            continue
        n = p - 1 - z
        # Enumerate the actual number of edges among the nonneighbors.
        for inside in range(floor(n, t), n * n // 4 + 1):
            hits = a - inside
            rest = 2 * inside + hits - z
            if not n * (d - 7) <= rest <= n * z or not z * (d - 7) <= hits <= z * z:
                continue
            largest = (hits + z - 1) // z
            if (d - z) + (d - largest) + 2 * t - f < 2 * s:
                continue
            if a - (z + largest - 1) < floor(p - 2, t):
                continue
            return "eight" if (d, e, f) == (9, 122, 8) and b <= 2 else None
    return "pivot"


EXPECTED = {
    (8, 44): (716, 28, 10, 0, 678), (8, 45): (323, 14, 3, 0, 306),
    (8, 46): (88, 6, 0, 0, 82), (8, 47): (3, 0, 0, 0, 3),
    (9, 40): (1812, 13, 40, 0, 1759), (9, 41): (1379, 13, 20, 3, 1343),
    (9, 42): (749, 7, 9, 3, 730), (9, 43): (259, 2, 3, 3, 251),
}


def main():
    data = Path(__file__).with_name("cuts.txt").read_text().splitlines()
    rows = [tuple(map(int, row.split())) for row in data]
    check(rows == sorted(set(rows)) and len(rows) == 5329, "input coverage")
    for t in range(1, 13):
        for n in range(14, 28):
            check(floor(n, t) == full_floor(n, t), (n, t))
    print("168 full-subgraph floors match.")
    counts = Counter()
    totals = set()
    for row in rows:
        d, m, e, f, b = row
        result = cut_reason(*row)
        check(result == alternative(*row), row)
        counts[d, m, result] += 1
        if result is None:
            totals.add((d, m, e))
    check(totals == {r[:3] for r in rows}, "edge ranges")
    for (d, m), expected in EXPECTED.items():
        fields = [counts[d, m, key] for key in ("complement", "pivot", "eight", None)]
        check((sum(fields), *fields) == expected, (d, m, fields))
        print(d, m, *expected)
    at122 = Counter(m for d, m, e, f, b in rows if e == 122 and
                    cut_reason(d, m, e, f, b) is None)
    check(at122 == {41: 52, 42: 44, 43: 27}, "122-edge counts")
    print("5329 inputs, 5152 retained. At 122 edges:", dict(at122))


if __name__ == "__main__":
    main()
