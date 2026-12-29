"""Second weight check, via unlabelled low graphs and all weight orders."""

from itertools import combinations, product
from subprocess import check_output
import sys
from audit import graph


def possible(d, w, edges):
    low = set(range(len(w)))
    k, middle = 13 - d, {8: 3, 9: 4}[d]
    n, limit = 25 - d, {8: 46, 9: 58}[d]
    spare = limit - sum(w) - middle * (n - len(w))
    if spare < 0:
        return None

    def base(group):
        return sum(w[i] for i in group) + sum(e in edges for e in combinations(sorted(group), 2))

    if any(
        base(group) < floor
        for size, floor in [(k, 14), (k - 1, 8)]
        for group in combinations(low, size)
    ):
        return None

    cap = tuple(d - w[i] - sum(i in edge for edge in edges) for i in range(len(w)))
    needed = max(0, n - len(w) - spare)

    def fits(patterns, bonus):
        for group in combinations(low, k - len(patterns)):
            charge = sum(len(p.intersection(group)) for p in patterns)
            if base(group) + middle * len(patterns) + bonus + charge < 14:
                return False
        return True

    pool = []
    for size in range(len(w) + 1):
        for group in combinations(low, size):
            p = frozenset(group)
            if any(p.issuperset(e) for e in edges) or not fits([p], 0):
                continue
            bound = min([needed] + [cap[i] for i in p])
            if not fits([p, p], 0 if p else 1):
                bound = min(bound, 1)
            if p and not fits([p, p, p], 0):
                bound = min(bound, 2)
            if bound > 0:
                pool.append((p, bound))

    # Select a positive multiplicity of one type or omit it. Compatible
    # future types are filtered only in the positive branch.
    def fill(options, left, slots):
        if left == 0:
            return spare > 0 or not any(slots)
        if sum(bound for _, bound in options) < left:
            return False
        (p, bound), *others = options
        if fill(others, left, slots):
            return True
        rest = [(q, b) for q, b in others if fits([p, q], int(p.isdisjoint(q)))]
        for take in range(1, min(left, bound) + 1):
            new = tuple(value - (take if i in p else 0) for i, value in enumerate(slots))
            if min(new) < 0:
                break
            if fill(rest, left - take, new):
                return True
        return False

    return fill(pool, needed, cap)


def main(geng):
    counts = {8: 0, 9: 0}
    for size in range(1, 9):
        codes = check_output([geng, "-qt", str(size)], text=True).splitlines()
        if len(codes) != [1, 2, 3, 7, 14, 38, 107, 410][size - 1]:
            raise ValueError("unexpected small catalogue")
        for code in codes:
            edges = graph(code, size)
            for d in ([8, 9] if size <= 6 else [8]):
                k, a = 13 - d, d - 5
                # The largest allowed low weights give the easiest subset tests.
                if any(
                    sum(e in edges for e in combinations(g, 2)) + k * (a - 1) < 14
                    for g in combinations(range(size), k)
                ):
                    continue
                for w in product(range(1, a), repeat=size):
                    status = possible(d, w, edges)
                    if status is not None:
                        counts[d] += 1
                        if status:
                            raise ValueError((d, code, w, "unresolved"))
    print(
        "Independent weight check: 582 graphs before filtering,",
        counts[8],
        "and",
        counts[9],
        "weighted cases, no extensions",
    )


if __name__ == "__main__":
    main(sys.argv[1])
