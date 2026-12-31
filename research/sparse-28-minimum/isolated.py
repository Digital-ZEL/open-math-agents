"""Exclude full vertices with only deficient neighbors at minimum residual 44."""

from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product


def require(ok, message):
    if not ok:
        raise ValueError(message)


def profiles():
    # Light deficits from four sum to at most twelve by the five-row bound.
    for size in range(1, 13):
        for light in combinations_with_replacement((1, 2, 3), size):
            deficit = 4 * size - sum(light)
            if not 9 <= deficit <= 12:
                continue
            for total in (62, 63):
                excess = total + deficit - 72
                for n in range(excess + 1):
                    for heavy in combinations_with_replacement((5, 6, 7), n):
                        if sum(heavy) - 4 * n == excess:
                            yield light, heavy, total


def columns(light, heavy, total):
    """An optimistic allocation of weight-class appearances to nine columns."""
    rows = light + (4,) * (18 - len(light) - len(heavy)) + heavy
    values = tuple(sorted(set(rows)))
    count = tuple(rows.count(w) for w in values)
    classes = [[] for _ in range(8)]
    for a in product(*(range(c + 1) for c in count)):
        if sum(a) not in (6, 7):
            continue
        fees = [w for w, n in zip(values, a) for _ in range(n)]
        if sum(fees[:6]) >= 22 and sum(fees[:5]) >= 16:
            classes[len(fees)].append(a)

    @lru_cache(None)
    def assign(i, left):
        if i == 9:
            return not any(left)
        length = 6 if i == 0 and total == 62 else 7
        for a in classes[length]:
            rest = tuple(x - y for x, y in zip(left, a))
            if all(0 <= v <= (8 - i) * c for v, c in zip(rest, count)) and assign(i + 1, rest):
                return True
        return False

    return assign(0, tuple(w * c for w, c in zip(values, count)))


def light_graphs(w):
    """Grow a labeled graph in nondecreasing weight order. No isomorph rejection."""
    g = [0] * len(w)

    def add(i):
        if i == len(w):
            yield tuple(g)
            return
        restrictions = []
        for n, fee in ((3, 10), (4, 16)):
            for indices in combinations(range(i), n):
                group = sum(1 << j for j in indices)
                need = (
                    fee
                    - w[i]
                    - sum(w[j] for j in indices)
                    - sum((g[j] & group).bit_count() for j in indices) // 2
                )
                if need > n:
                    return
                if need > 0:
                    restrictions.append((group, need))
        for s in range(1 << i):
            if any((s & m).bit_count() < v for m, v in restrictions):
                continue
            if any(s >> j & 1 and s & g[j] for j in range(i)):
                continue
            g[i] = s
            for j in range(i):
                g[j] |= (s >> j & 1) << i
            yield from add(i + 1)
            for j in range(i):
                g[j] &= ~(1 << i)
            g[i] = 0

    yield from add(0)


def extensions(w, g, count):
    """All multisets of neighborhoods in the light graph for weight-four rows."""
    left = [9 - v - a.bit_count() for v, a in zip(w, g)]
    if min(left) < 0:
        return

    def requirements(n):
        for indices in combinations(range(len(w)), n):
            need = (
                16
                - 4 * (5 - n)
                - sum(w[j] for j in indices)
                - sum(g[i] >> j & 1 for i, j in combinations(indices, 2))
            )
            if need > 0:
                yield sum(1 << j for j in indices), need

    single = list(requirements(4))
    pair = list(requirements(3))
    masks = [
        s
        for s in range(1 << len(g))
        if s.bit_count() <= 5
        and all(not s & r for j, r in enumerate(g) if s >> j & 1)
        and all((s & a).bit_count() >= b for a, b in single)
    ]
    if not masks:
        return
    for t in range(1, 1 << len(g)):
        if count * min((s & t).bit_count() for s in masks) > sum(
            a for j, a in enumerate(left) if t >> j & 1
        ):
            return
    ok = {
        (s, t)
        for s, t in combinations_with_replacement(masks, 2)
        if all((s & a).bit_count() + (t & a).bit_count() + int(not s & t) >= b for a, b in pair)
    }

    def choose(pool, room, n):
        if not n:
            yield ()
            return
        for s in pool:
            new = [v - (s >> j & 1) for j, v in enumerate(room)]
            if min(new) < 0:
                continue
            for rest in choose([t for t in pool if (s, t) in ok], new, n - 1):
                yield (s,) + rest

    yield from choose(masks, left, count)


def forced(w, h, g, masks):
    require(w == (1, 1, 3, 3, 3, 3, 3) and h == (5, 5) and len(masks) == 9, "other weights")
    require(
        not g[0] & 3
        and not g[1] & 3
        and g[0].bit_count() == g[1].bit_count() == 4
        and (g[0] | g[1]) == 124,
        "unexpected light neighbors",
    )
    require(
        all(sum(s >> j & 1 for s in masks) == 4 for j in (0, 1))
        and sum(bool(s & 3) for s in masks) == 8,
        "unexpected medium neighbors",
    )
    # Both weight-one vertices are full. Their residual neighbors have weight
    # at most four. The residual-44 bound makes all those neighbors deficient.
    return 9 + (g[0] | g[1]).bit_count() + sum(bool(s & 3) for s in masks)


def run():
    counts = Counter()
    for w, h, total in profiles():
        counts["profiles"] += 1
        if not columns(w, h, total):
            continue
        counts["column_profiles"] += 1
        for g in light_graphs(w):
            counts["light_graphs"] += 1
            found = False
            for masks in extensions(w, g, 18 - len(w) - len(h)):
                require(total == 63 and forced(w, h, g, masks) == 22, "exception")
                counts["multisets"] += 1
                found = True
            counts["extendible_cores"] += int(found)
    return dict(counts)


if __name__ == "__main__":
    print(run())
