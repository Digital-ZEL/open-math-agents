"""Independent six-point support enumeration for the residual bound at 123 edges."""

from itertools import combinations, combinations_with_replacement, permutations
from pathlib import Path

ROOT = Path(__file__).resolve().parent
POINTS = range(6)
PAIRS = list(combinations(POINTS, 2))
CASES = [[], [(0, 1)], [(0, 1), (0, 2)], [(0, 1), (2, 3)]]


def members(code):
    return tuple(i for i in POINTS if code >> i & 1)


def check_orbits():
    """Expand all listed representatives, check disjointness and total coverage."""
    rows = []
    for line in (ROOT / "six.txt").read_text().splitlines():
        case, mult, n, *rest = map(int, line.split())
        edges = sorted(map(members, rest[:n]))
        big = tuple(sorted(map(members, rest[n + 1 :])))
        if edges != CASES[case] or len(big) != rest[n]:
            raise ValueError("six-point record")
        rows.append((case, mult, big))
    for case, edges in enumerate(CASES):
        autos = [p for p in permutations(POINTS)
                 if sorted(tuple(sorted((p[a], p[b]))) for a, b in edges) == edges]
        allowed = [s for k in (3, 4) for s in combinations(POINTS, k)
                   if all(a not in s or b not in s for a, b in edges)]
        extra = 4 - 2 * len(edges)
        todo = {group for n in range(extra + 1)
                for group in combinations_with_replacement(allowed, n)
                if sum(len(s) - 2 for s in group) == extra}
        for t, mult, group in rows:
            if t != case:
                continue
            orbit = {tuple(sorted((tuple(sorted(p[i] for i in s)) for s in group),
                                  key=lambda s: (len(s), s))) for p in autos}
            if len(orbit) != mult or not orbit <= todo:
                raise ValueError("invalid orbit or overlap")
            todo -= orbit
        if todo:
            raise ValueError("missing larger supports")
    return rows


def profiles(edges, big):
    """Fill pairs by distributing the remaining degree of the last point."""
    internal = [{v for v in POINTS if tuple(sorted((u, v))) in edges} for u in POINTS]
    required = [p for p in PAIRS if p not in edges
                and not internal[p[0]] & internal[p[1]]
                and not any(set(p) <= set(s) for s in big)]
    base = list(big) + required
    need = [8 - len(internal[i]) - sum(i in s for s in base) for i in POINTS]
    if min(need) < 0:
        return
    def rec(i, more):
        if i == 0:
            if need[0] == 0:
                yield base + more
            return
        options = [j for j in range(i) if need[j] and (j, i) not in edges]
        if sum(need[j] for j in options) < need[i]:
            return
        for choice in combinations_with_replacement(options, need[i]):
            for j in choice:
                need[j] -= 1
            if min(need) >= 0:
                yield from rec(i - 1, more + [(j, i) for j in choice])
            for j in choice:
                need[j] += 1
    yield from rec(5, [])


def extend(edges, supports):
    from support_completion import support_completion
    result = support_completion(9, list(map(list, edges)), list(map(list, supports)))
    if result["status"] == "inconclusive":
        raise ValueError("support budget exhausted")
    return result["status"] == "completed"


def check():
    rows = check_orbits()
    out = []
    for case, mult, big in rows:
        n = d = 0
        edges = CASES[case]
        for groups in profiles(edges, big):
            if len(groups) != 22:
                raise ValueError("wrong number of full vertices")
            n += 1
            bits = [sum(1 << i for i in g) for g in groups]
            if any(sum(not (x & y) for y in bits) < 9 - x.bit_count() for x in set(bits)):
                continue
            d += 1
            if extend(edges, groups):
                raise ValueError("a saturated graph survived")
        out.append((case, mult, n, d))
    expected = [tuple(map(int, l.split())) for l in (ROOT / "six-counts.txt").read_text().splitlines()]
    if out != [r[:4] for r in expected] or any(r[-1] for r in expected):
        raise ValueError("six-point count mismatch")
    return [sum(r[k] for r in out) for k in (2, 3)]


if __name__ == "__main__":
    print("Profiles and degree-compatible profiles", *check())
