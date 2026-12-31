"""Necessary edge totals for the ten remaining order-28 pivot pairs."""

from functools import lru_cache
from math import comb
from itertools import combinations, combinations_with_replacement

from neighbor_floors import neighbor_floors


def _pair_cover():
    """Enumerate the special cut with four vertices of degree seven.

    Enumerate only full vertices touching at least two of the four.
    The remaining column sums determine the singleton multiplicities.
    """
    pairs = list(combinations(range(4), 2))
    result = []
    for e in range(3):
        tested = 0
        survivors = 0
        for edges in combinations(pairs, e):
            g = [set() for _ in range(4)]
            for u, v in edges:
                g[u].add(v)
                g[v].add(u)
            need = {(u, v) for u, v in pairs if v not in g[u] and not (g[u] & g[v])}
            masks = [
                set(c)
                for k in (2, 3)
                for c in combinations(range(4), k)
                if all(v not in g[u] for u, v in combinations(c, 2))
            ]
            extra = 4 - 2 * e
            for n in range(extra + 1):
                for block in combinations_with_replacement(masks, n):
                    if sum(len(s) - 1 for s in block) != extra:
                        continue
                    singles = [7 - len(g[i]) - sum(i in s for s in block) for i in range(4)]
                    if min(singles) < 0 or sum(singles) + n != 24:
                        continue
                    tested += 1
                    if all(any(u in s and v in s for s in block) for u, v in need):
                        survivors += 1
        result.append(dict(internal_edges=e, lists=tested, survivors=survivors))
    return result


@lru_cache(None)
def _fee_floor(size, inside):
    """Lower bound on edges to the complement from a fixed set of size <14."""
    k = 14 - size
    if k <= 0 or inside >= 16:
        return 0
    # The first k costs must cover what Mantel cannot supply. For each
    # longer prefix, average all k-subsets using Mantel on the prefix.
    n = 28 - size
    needed = 0
    for r in range(k, n + 1):
        term = (16 - inside) * r
        if r > 1:
            term -= k * (k - 1) * (r * r // 4) // (r - 1)
        low = (term + k - 1) // k
        needed = max(needed, low + (n - r) * ((low + r - 1) // r))
    # An independent k-set in the first R(3,k) gives a lower bound
    # on the last cost of that prefix. The independent ten-set test
    # improves R(3,4) to five when the target is sixteen.
    threshold = {2: 3, 3: 6, 4: 9}.get(k)
    if k == 4 and inside == 0:
        threshold = 5
    if threshold is not None:
        low = max(0, 16 - inside - k * k // 4)
        needed = max(
            needed,
            low
            + (threshold - 1 - k) * ((low + k - 1) // k)
            + (n - threshold + 1) * ((16 - inside + k - 1) // k),
        )
    return needed


@lru_cache(None)
def _floors():
    return {v["order"]: v["floor"] for v in neighbor_floors(14, 16, 28)["rows"]}


def _averages(f, p, b, c, a):
    # Pick i low vertices and 14-i full ones. Count each edge by its type.
    for i in range(max(0, 14 - p), min(14, f) + 1):
        k = 14 - i
        total = comb(f, i) * comb(p, k)
        inside = comb(f - 2, i - 2) * comb(p, k) if i >= 2 else 0
        across = comb(f - 1, i - 1) * comb(p - 1, k - 1) if i and k else 0
        full = comb(f, i) * comb(p - 2, k - 2) if k >= 2 else 0
        if b * inside + c * across + a * full < 16 * total:
            return False
    return True


@lru_cache(None)
def _table(d, m):
    j = d * (14 - d) - m
    cap = {8: 7, 9: 10}[d]
    floors = _floors()
    rows = []
    for t in range(j, j + cap + 1):
        E = 14 * d - t
        for f in range(1, min(27, 2 * t) + 1):
            p = 28 - f
            for b in range(floors.get(f, 0), min(f * f // 4, (d * f - 2 * t) // 2) + 1):
                c = d * f - 2 * t - 2 * b
                a = E - c - b
                if not floors.get(p, 0) <= a <= p * p // 4 or not 0 <= c <= f * p:
                    continue
                if d == 8 and 2 * a < p:
                    continue
                if not a and (p > 10 or t - j < d):
                    continue
                if t > j and c < p:
                    continue
                if p * (t - j) > 2 * t * (d - 1) - 2 * (2 * t - f) - 2 * b:
                    continue
                if c > p * min(d, cap, t + j if d == 8 else cap):
                    continue
                if c < p * max(0, t - j - (2 * t - f)):
                    continue
                # Sum full-degree bounds over the edges on the full side.
                q, r = divmod(2 * a, p)
                if (p - r) * q * q + r * (q + 1) ** 2 > a * (2 * d - f + 2 * j):
                    continue
                if c < max(_fee_floor(f, b), _fee_floor(p, a)):
                    continue
                if not _averages(f, p, b, c, a):
                    continue
                rows.append((E, f, b, c, a))
    return tuple(rows)


def deficit_cuts(degree, minimum, edges=None, details=False):
    """Screen a whole-graph edge total at a given minimum residual count."""
    if (
        type(degree) is not int
        or degree not in (8, 9)
        or type(minimum) is not int
        or minimum not in (range(44, 48) if degree == 8 else range(39, 45))
        or type(details) is not bool
        or (edges is not None and (type(edges) is not int or not 0 <= edges <= 14 * degree))
    ):
        raise ValueError(
            "use degree 8 and minimum 44..47 or degree 9 and minimum 39..44, optional integer edges and boolean details"
        )
    table = _table(degree, minimum)
    pairs = _pair_cover() if (degree, minimum) == (8, 47) else []
    if pairs and any(row["survivors"] for row in pairs):
        raise ArithmeticError("four-vertex obstruction")
    kept = [
        r
        for r in table
        if (edges is None or r[0] == edges)
        and not (pairs and r[0] == 110)
        and not (degree == 9 and r[0] >= 124)
        and not (degree == 9 and minimum == 44 and r[0] == 123)
    ]
    values = sorted({r[0] for r in kept})
    result = dict(
        degree=degree,
        minimum=minimum,
        edges=edges,
        status="retained" if kept else "excluded",
        possible_totals=values,
        cut_count=len(kept),
        four_vertex_check=pairs,
        covering_edge_exclusion=125 if (degree, minimum) == (9, 44) else None,
        four_deficit_exclusion=124 if degree == 9 and minimum in (43, 44) else None,
        six_deficit_exclusion=123 if (degree, minimum) == (9, 44) else None,
        scope="Necessary conditions for a saturated counterexample on 28 vertices. Retention is inconclusive.",
    )
    if details:
        result["cuts"] = [
            dict(edges=e, deficient_vertices=f, deficient_edges=b, cross_edges=c, full_edges=a)
            for e, f, b, c, a in kept
        ]
    return result


def deficit_ranges():
    """Pair totals for the order-28 table. Return fresh containers to each caller."""
    result = []
    for d, lo, hi in [(8, 44, 47), (9, 39, 44)]:
        for m in range(lo, hi + 1):
            cut = deficit_cuts(d, m)
            result.append(
                dict(
                    degree=d,
                    minimum=m,
                    possible_totals=cut["possible_totals"],
                    cut_count=cut["cut_count"],
                )
            )
    return result
