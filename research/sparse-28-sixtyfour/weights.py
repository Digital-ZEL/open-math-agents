from itertools import combinations_with_replacement as multisets, product
from functools import lru_cache


def lists(W):
    """Enumerate light deficits up to twelve and excess above four."""
    for d in range(72 - W, 13):
        extra = W + d - 72
        for ones in range(d // 3 + 1):
            for twos in range((d - 3 * ones) // 2 + 1):
                threes = d - 3 * ones - 2 * twos
                light = (1,) * ones + (2,) * twos + (3,) * threes
                if sum((light + (4,) * 5)[:5]) < 10:
                    continue
                for m in range(extra + 1):
                    for high in multisets(range(5, 10), m):
                        if sum(high) == extra + 4 * m:
                            yield light, high


def name(L, H):
    return "".join(map(str, L)) + ("+" + "".join(map(str, H)) if H else "")


@lru_cache(None)
def cap(word):
    if len(word) < 7:
        return 8
    return max(
        (
            k
            for k in range(len(word) + 1)
            if sum(sorted(x - (i < k) for i, x in enumerate(reversed(word)))[:7]) >= 23
        ),
        default=-1,
    )


def data(L, H):
    w = L + (4,) * (18 - len(L) - len(H)) + H
    values = tuple(sorted(set(w)))
    count = tuple(w.count(i) for i in values)
    need = tuple(c * v for c, v in zip(count, values))
    bank = []
    for mult in product(*(range(min(v, 8) + 1) for v in count)):
        if sum(mult) > 8:
            continue
        row = tuple(a for a, m in zip(values, mult) for _ in range(m))
        if any(
            len(row) >= k and sum(row[:k]) < v
            for k, v in [(3, 6), (4, 11), (5, 16), (6, 22)]
        ):
            continue
        if cap(row) < 0:
            continue
        bank.append((row, mult))
    bank.sort(key=lambda p: (len(p[0]), p[0]), reverse=True)
    return values, count, need, bank


def feasible(info):
    """Require nine column types, initially ignoring all overlap constraints."""
    values, count, need, bank = info

    @lru_cache(None)
    def rec(j, k, left):
        if k == 0:
            return int(not sum(left))
        if sum(left) > k * 8:
            return 0
        for i in range(j, len(bank)):
            row, mu = bank[i]
            if k * len(row) < sum(left):
                break
            new = tuple(a - b for a, b in zip(left, mu))
            if min(new) < 0 or any(a > (k - 1) * c for a, c in zip(new, count)):
                continue
            if rec(i, k - 1, new):
                return 1
        return 0

    res = rec(0, 9, need)
    rec.cache_clear()
    return res
