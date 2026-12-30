"""Necessary incidence tests for an order-26 sparse-half obstruction."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product


def column_types(d, weights, width):
    """Return the allowed counts of rows of each weight in one column."""
    freq = Counter(weights)
    labels = sorted(freq)
    counts = tuple(freq[w] for w in labels)
    k = 13 - d
    types = []
    for row in product(*(range(min(width, c) + 1) for c in counts)):
        s = sum(row)
        if not 2 <= s <= width:
            continue
        vals = [w for w, c in zip(labels, row) for _ in range(c)]
        if sum(vals) > (d+1)*s - len(weights):
            continue  # the column must dominate its complement in T
        if any(s >= h and sum(vals[:h]) < floor
               for h, floor in [(k-1, 17-d), (k, 14), (k+1, 15+k)]):
            continue
        types.append(row)
    return labels, counts, sorted(types, key=sum, reverse=True)


def pivot_weights(degree, weights, max_column=None, max_states=100000):
    """Pack column histograms without assuming any edges of the residual graph."""
    d = degree
    if type(d) is not int or d not in (8, 9):
        raise ValueError("degree eight or nine required")
    if (type(weights) is not list or len(weights) != 25-d
            or any(type(w) is not int or not 1 <= w <= d for w in weights)):
        raise ValueError("expected 25-degree integer weights in the range 1 through degree")
    width = d-1 if max_column is None else max_column
    if type(width) is not int or not 1 <= width < d:
        raise ValueError("invalid column size bound")
    if type(max_states) is not int or max_states < 0:
        raise ValueError("invalid state budget")
    labels, counts, options = column_types(d, weights, width)
    target = tuple(w*c for w, c in zip(labels, counts))
    result = dict(degree=d, total=sum(weights), max_column=width, labels=labels,
                  demand=list(target), types=len(options), states=0, columns=None,
                  scope="Necessary column histogram conditions at order 26. A packing does not certify a graph.")

    class Limit(Exception):
        pass

    @lru_cache(None)
    def pack(left, need):
        if result["states"] >= max_states:
            raise Limit
        result["states"] += 1
        if not left:
            return () if not any(need) else None
        total = sum(need)
        for col in options:
            if sum(col)*left < total:
                break  # possible first column of a largest-first ordering
            new = tuple(u-x for u, x in zip(need, col))
            if any(v < 0 or v > (left-1)*c for v, c in zip(new, counts)):
                continue
            more = pack(left-1, new)
            if more is not None:
                return (col,) + more
        return None

    try:
        solution = pack(d, target)
    except Limit:
        return dict(result, status="inconclusive")
    if solution is None:
        return dict(result, status="excluded")
    return dict(result, status="packed", columns=list(map(list, solution)))
