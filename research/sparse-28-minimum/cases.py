"""Cut parameters and marked deficit words for a hypothetical minimum of 44."""

from collections import Counter
from itertools import combinations_with_replacement, product

# The 12-vertex bound uses the two cheapest fees and a nonedge among three.
FLOOR = {11: 1, 12: 6, 13: 10, 14: 16, 15: 19, 16: 22, 17: 25, 18: 31}


def cuts(t):
    if not 4 <= t <= 11:
        raise ValueError("t must be 4 through 11")
    for f in range(1, min(2 * t, 18) + 1):
        p = 28 - f
        for b in range(FLOOR.get(f, 0), f * f // 4 + 1):
            c = 9 * f - 2 * t - 2 * b
            a = 126 - t - b - c
            if 2 * a < p or c < 0:
                continue
            if p * (t - 1) > 16 * t - 2 * (2 * t - f) - 2 * b:
                continue
            q, r = divmod(2 * a, p)
            if (p - r) * q * q + r * (q + 1) ** 2 > a * (20 - f):
                continue
            yield (f, b, a)


def words(t):
    if not 4 <= t <= 7:
        raise ValueError("weighted search uses t from 4 through 7")

    def select(k, weights):
        counts = Counter(weights)
        for hits in product(*(range(n + 1) for n in counts.values())):
            side = tuple(q for q, n in zip(counts, hits) for _ in range(n))
            if len(side) > 8 or sum(side) != k:
                continue
            rest = list(weights)
            for q in side:
                rest.remove(q)
            yield side, rest

    for f in sorted({f for f, b, a in cuts(t)}):
        if 2 * t - f > 3:
            raise ValueError("deficit above four possible")
        for weights in combinations_with_replacement(range(1, 2 * t - f + 2), f):
            if sum(weights) != 2 * t:
                continue
            spare = sum(q * (9 - q) for q in weights) - (28 - f) * (t - 1) - 2 * FLOOR.get(f, 0)
            for r in range(t - 1, t + 2):
                for k in range(t - 1, min(r, 2 * t - r) + 1):
                    if r + k - 2 * (t - 1) > spare:
                        continue
                    for a, remaining in select(r, weights):
                        for b, rest in select(k, remaining):
                            if r == k and a > b:
                                continue
                            yield "-".join("".join(map(str, s)) for s in (a, b, rest))


if __name__ == "__main__":
    for t in range(4, 12):
        print(t, list(cuts(t)))
        if t < 8:
            print(sorted(words(t)))
