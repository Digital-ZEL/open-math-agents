"""Minimize both halves of a partition with one endpoint of a fixed edge isolated."""

from itertools import combinations
from math import comb
from edge_anchors import _adjacency


def dual_half(vertices, edges, anchors, max_subsets=100000):
    """Enumerate row sets once per endpoint, optimizing two different column costs."""
    n = vertices
    if type(n) is not int or n % 2 or not 2 <= n <= 512:
        raise ValueError("expected even order between 2 and 512")
    if type(max_subsets) is not int or max_subsets < 0:
        raise ValueError("expected a nonnegative integer subset limit")
    g = _adjacency(n, edges)
    if (
        type(anchors) is not list
        or len(anchors) != 2
        or any(type(i) is not int or not 0 <= i < n for i in anchors)
        or anchors[1] not in g[anchors[0]]
    ):
        raise ValueError("anchors must be two adjacent labels")

    x, y = anchors
    labels = set(range(n))
    rows = sorted(labels - g[x] - g[y])
    size = n // 2
    delta = max(map(len, g))
    deficit = [delta - len(a) for a in g]
    shift = size * delta - len(edges)
    budget = n * n // 50
    best = None
    states = []
    checked = 0

    def count(group):
        return sum(i in group and j in group for i, j in edges)

    for v, w in ((x, y), (y, x)):
        side = sorted(g[w] - {v})
        sizes = range(max(0, size - 1 - len(side)), min(size - 1, len(rows)) + 1)
        total = sum(comb(len(rows), s) for s in sizes)
        state = dict(endpoint=v, subsets=total, checked=0, isolated=None, opposite=None)
        states.append(state)
        for s in sizes:
            if checked == max_subsets:
                break
            for sub in combinations(rows, s):
                if checked == max_subsets:
                    break
                checked += 1
                state["checked"] += 1
                fixed = set(sub) | {v}
                cost = sum(len(g[i] & fixed) for i in sub) // 2
                extra = sum(deficit[i] for i in fixed) - shift
                fees = {i: len(g[i] & fixed) for i in side}
                k = size - 1 - s
                for mode in ("isolated", "opposite"):
                    opposite = mode == "opposite"

                    def fee(i):
                        return fees[i] + (deficit[i] if opposite else 0)

                    chosen = sorted(side, key=lambda i: (fee(i), i))[:k]
                    value = cost + (extra if opposite else 0) + sum(map(fee, chosen))
                    if state[mode] is None or value < state[mode]["edges"]:
                        isolated = fixed.union(chosen)
                        answer = labels - isolated if opposite else isolated
                        if (
                            len(answer) != size
                            or g[v] & isolated
                            or count(answer) != value
                            or count(isolated) - count(labels - isolated)
                            != shift - sum(deficit[i] for i in isolated)
                        ):
                            raise ArithmeticError("half or complement identity failed")
                        state[mode] = dict(edges=value, subset=sorted(answer))
                        if best is None or value < best["edges"]:
                            best = dict(state[mode], endpoint=v, mode=mode)
        state["exhaustive"] = state["checked"] == total
    total = sum(a["subsets"] for a in states)
    exhaustive = checked == total
    hit = best is not None and best["edges"] <= budget
    return dict(
        status="witness" if hit else "inconclusive",
        budget=budget,
        best=best,
        checked=checked,
        subsets=total,
        exhaustive=exhaustive,
        anchors=anchors,
        shift=shift,
        endpoints=states,
        scope="Exact minima only for exhausted endpoint families. A missed target "
        "or a cutoff without a witness leaves the graph unresolved.",
    )
