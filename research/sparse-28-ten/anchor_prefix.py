"""Find a sparse half whose edge count is fixed by a partial marked-edge assignment."""
from edge_anchors import _adjacency


def anchor_prefix(vertices, left, right, core_edges, rows, floor=None, all_subsets=False):
    """Label the core first, then the two sides, then the two endpoints x and y.

    The left side sees y, the right side sees x. The core sees neither endpoint.
    Prefixes or all subsets of assigned rows can be tested. No cross edges enter
    the witness, and no assumptions are needed about the unassigned masks.
    """
    n = vertices
    if (any(type(j) is not int for j in (n, left, right))
            or not 4 <= n <= 512 or min(left, right) < 0 or left+right+2 > n
            or type(rows) is not list or type(all_subsets) is not bool):
        raise ValueError("expected two nonnegative side sizes, 4..512 vertices and a mask list")
    z, k = n-2-left-right, n//2
    if len(rows) > min(z, 14 if all_subsets else 128):
        raise ValueError("too many assigned rows for core or mode")
    limit = n*n//50+1 if floor is None else floor
    if type(limit) is not int or not 0 <= limit <= k*(k-1)//2+1:
        raise ValueError("invalid half floor")
    graph = _adjacency(z, core_edges)
    for i, pair in enumerate(rows):
        if (type(pair) is not list or len(pair) != 2 or any(
                type(mask) is not int or not 0 <= mask < 1 << size
                for mask, size in zip(pair, (left, right)))):
            raise ValueError("two masks fitting the sides are required per assigned row")
        if any(pair[s] & rows[j][s] for j in graph[i] if j < i for s in (0, 1)):
            raise ValueError("adjacent rows share an owner")
    groups = range(1 << len(rows)) if all_subsets else ((1 << j)-1 for j in range(len(rows)+1))
    result = dict(vertices=n, half=k, floor=limit, assigned=len(rows), checked=0,
                  scope="Only one side and its nonneighbor endpoint are used. "
                        "Retention does not imply that a completion exists.")
    for group in groups:
        chosen = [i for i in range(len(rows)) if group >> i & 1]
        keep = k-1-len(chosen)
        if not 0 <= keep <= max(left, right):
            continue
        inner = [[i, j] for j in chosen for i in chosen if i < j and i in graph[j]]
        for side, (start, size, pivot) in enumerate(((z, left, n-2), (z+left, right, n-1))):
            if keep > size:
                continue
            costs = sorted((sum((rows[i][side] >> j) & 1 for i in chosen), j) for j in range(size))
            best = costs[:keep]
            result["checked"] += 1
            value = len(inner)+sum(c for c, _ in best)
            if value >= limit:
                continue
            selected = [start+j for _, j in best]
            induced = inner+[[i, start+j] for i in chosen for _, j in best if rows[i][side] >> j & 1]
            subset = sorted(chosen+selected+[pivot])
            if len(subset) != k or len(induced) != value:
                raise ArithmeticError("invalid fee witness")
            return dict(result, status="excluded", side=("left", "right")[side],
                        selected_rows=chosen, owners=selected, pivot=pivot, fees=[c for c, _ in best],
                        subset=subset, induced=induced, edges=value)
    return dict(result, status="retained")
