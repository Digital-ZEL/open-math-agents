"""Small arithmetic and graph controls for the eight-deficient argument."""
from itertools import combinations, product
from collections import Counter


def require(ok, why):
    if not ok:
        raise ValueError(why)


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for first in range(n + 1):
        for tail in compositions(n - first, k - 1):
            yield (first, *tail)


def upper(n, contacts, degree):
    if contacts > n * degree:
        return -10000
    if n == 0:
        return 0
    q, r = divmod(contacts, n)
    return (n - r) * q * (degree - q) + r * (q + 1) * (degree - q - 1)


def weights():
    feasible = []
    checked = 0
    for v, u, l, m, h, k in compositions(20, 6):
        b2 = 64 - u - 2*l - 3*m - 4*h - 5*k
        if b2 not in (0, 2, 4):
            continue
        checked += 1
        b = b2 // 2
        if k:
            # Four independent neighbors, all ones by the pair bound.
            if b != 2 or v or u < 4 or 4*h > 4*l:
                continue
            if 4*k + h + 2*m + 3*l + 4*(u-4) > 32:
                continue
            raise ValueError("a five survives")
        if not 1 <= h <= 10:
            continue
        for a in range(h+1):
            if (a and (b < 2 or u == 0 or l < 4)) or (h-a and (b < 1 or l < 5)):
                continue
            # Direct demand across the two classes of independent neighborhoods.
            total = 0
            for multiplicity, ones in ((a, 1), (h-a, 0)):
                threshold = 16 - b - (10-ones)
                for w, count in enumerate((v, u-ones, l-(5-ones), m)):
                    total += multiplicity * count * max(0, threshold-w)
            if total <= upper(l, 5*h-a, 7) + upper(u, a, 8):
                feasible.append((b, v, u, l, m, h, a))
    require(feasible == [(2, 0, 0, h, 20-2*h, h, 0) for h in range(5, 11)],
            "weight histograms")
    print(checked, "histograms,", len(feasible), "equality cases before the graph argument")


def parity():
    # Label-free patterns of ten twos. A high vertex chooses one parity per cycle.
    tested = 0
    for lengths in [(10,), (4, 6)]:
        start = 0
        choices = []
        for n in lengths:
            choices.append([set(range(start+i, start+n, 2)) for i in range(2)])
            start += n
        patterns = [set.union(*p) for p in product(*choices)]
        for values in compositions(10, len(patterns)):
            high = [s for s, k in zip(patterns, values) for _ in range(k)]
            if any(sum(i in s for s in high) != 5 for i in range(10)):
                continue
            for n in (3, 4, 5):
                for selected in combinations(range(10), n):
                    common = set(range(10)).difference(*(high[i] for i in selected))
                    if len(common) < 8 - n:
                        continue
                    tested += 1
                    pairs = [(i, j) for i, j in combinations(selected, 2) if high[i] == high[j]]
                    require(bool(pairs), "missing duplicate")
                    i, j = pairs[0]
                    hits = sum(len(s & high[i]) for t, s in enumerate(high) if t not in (i, j))
                    require(hits + n - 2 < 19, "half bound")
    print(tested, "compatible high-neighbor choices, all yield a sparse complement")
    require(tested > 0, "empty parity test")


def fees():
    values = Counter()
    for b in range(3):
        for t in range(5):
            total = 64 - 2*b - 5 - t + 32 - t
            for j in range(10):
                if 15*j <= total and total - j + 9 - j >= 14*(16 - b - t - j):
                    values[b, t, j] += 1
    require(values == {(2, 4, 5): 1}, values)
    print("Quartet fees force two deficient edges and four singleton neighbors.")


if __name__ == "__main__":
    fees()
    weights()
    parity()
