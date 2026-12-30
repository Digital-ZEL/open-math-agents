"""Second weight check, via unlabelled low graphs and all weight orders."""

from itertools import combinations, product
from subprocess import check_output
import sys
from functools import lru_cache
from collections import Counter
from audit import require


def graph(code, n):
    require(len(code) == 1 + (n * (n - 1) // 2 + 5) // 6 and ord(code[0]) == n + 63, "graph6 order")
    require(all(63 <= ord(x) <= 126 for x in code), "graph6 alphabet")
    bits = "".join(f"{ord(c)-63:06b}" for c in code[1:])
    pairs = ((i, j) for j in range(n) for i in range(j))
    return {p for p, bit in zip(pairs, bits) if bit == "1"}


def possible(d, w, edges, tail):
    low = set(range(len(w)))
    k, middle = 13 - d, {8: 3, 9: 4}[d]

    def base(group):
        return sum(w[i] for i in group) + sum(e in edges for e in combinations(sorted(group), 2))

    if any(
        base(group) < floor
        for size, floor in [(k, 14), (k - 1, 17-d)]
        for group in combinations(low, size)
    ):
        return None

    cap = tuple(d - w[i] - sum(i in edge for edge in edges) for i in range(len(w)))
    needed = tail.count(middle)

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
            return True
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

    if not fill(pool, needed, cap):
        return False
    for i in low:
        adj = {j for j in low if tuple(sorted((i, j))) in edges}
        credit = w[i] + sum(w[j] for j in adj)
        for val in tail:
            if all(base(g)+val >= 17-d for g in combinations(adj, k-2)):
                credit += val
        if credit < d:
            return False
    return True


@lru_cache(None)
def packable(d, weights, width):
    """Use a nondecreasing sequence of column types, shortest first."""
    groups = sorted(set(weights))
    counts = [weights.count(g) for g in groups]
    types = []
    k = 13-d
    for col in product(*(range(c+1) for c in counts)):
        s = sum(col)
        if not 2 <= s <= width:
            continue
        values = [v for v, repeat in zip(groups, col) for _ in range(repeat)]
        if sum(d-v for v in values) < len(weights)-s:
            continue
        if any(sum(item) < bound for size, bound in [(k-1, 17-d), (k, 14), (k+1, 15+k)]
               for item in combinations(values, size)):
            continue
        types.append(col)
    types.sort(key=sum)

    @lru_cache(None)
    def visit(start, length, target):
        if length == 0:
            return not any(target)
        if sum(target) > width*length:
            return False
        for j in range(start, len(types)):
            x = types[j]
            if sum(x)*length > sum(target):
                break
            rest = tuple(a-b for a, b in zip(target, x))
            if all(0 <= r <= (length-1)*c for r, c in zip(rest, counts)):
                if visit(j, length-1, rest):
                    return True
        return False

    return visit(0, d, tuple(v*c for v, c in zip(groups, counts)))


def tails(left, low, high, budget):
    if left == 0:
        yield ()
    else:
        for v in range(low, min(high, budget//left)+1):
            for suffix in tails(left-1, v, high, budget-v):
                yield (v,) + suffix


def main(geng):
    counts = Counter()
    for size in range(1, 9):
        codes = check_output([geng, "-qt", str(size)], text=True).splitlines()
        require(len(codes) == [1, 2, 3, 7, 14, 38, 107, 410][size-1], "small catalogue")
        for code in codes:
            edges = graph(code, size)
            for d, limit, width in [(8, 50, 7), (9, 58, 8), (9, 60, 7)]:
                if d == 9 and size > 6:
                    continue
                k, a = 13-d, d-5
                if any(sum(e in edges for e in combinations(g, 2)) + k*(a-1) < 14
                       for g in combinations(range(size), k)):
                    continue
                for w in product(range(1, a), repeat=size):
                    if any(sum(w[i] for i in g) + sum(e in edges for e in combinations(g, 2)) < b
                           for h, b in [(k, 14), (k-1, 17-d)] for g in combinations(range(size), h)):
                        continue
                    for tail in tails(25-d-size, a, d, limit-sum(w)):
                        if not packable(d, tuple(sorted(w))+tail, width):
                            continue
                        counts[d, limit, width] += 1
                        require(possible(d, w, edges, tail) is False, (code, w, tail))
    print("Catalogue size 582. Degree, limit, width, packable weighted cases, survivors")
    for key in sorted(counts):
        print(*key, counts[key], 0)


if __name__ == "__main__":
    main(sys.argv[1])
