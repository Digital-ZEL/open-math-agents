"""Bound possible independent column supports at an edge with fixed row loads."""

from edge_anchors import _adjacency
from regular_columns import regular_columns


def _limits(z, width, half, floor, costs, loads):
    """A side's exact per-column cap after balancing all the other fees."""
    total = [0] * (1 << z)
    caps = [width] * (1 << z)
    for mask, c in enumerate(costs):
        if mask:
            total[mask] = total[mask & (mask - 1)] + loads[(mask & -mask).bit_length() - 1]
        k = half - 1 - mask.bit_count()
        target = max(0, floor - c)
        if not 0 <= k <= width or not target:
            continue
        if not k:
            return None, dict(rows=mask, count=k, required=target, available=0)
        tail = (target + k - 1) // k
        required = target + (width - k) * tail
        if total[mask] < required:
            return None, dict(rows=mask, count=k, required=required, available=total[mask])
        if k < width:
            caps[mask] = min(width, total[mask] - required + tail)
    # Minimize over supersets. When a subset H violates its cap, so does
    # every proposed support containing H. Propagate those failures upwards.
    for i in range(z):
        bit = 1 << i
        for mask in range(1 << z):
            if mask & bit:
                caps[mask ^ bit] = min(caps[mask ^ bit], caps[mask])
    invalid = [h.bit_count() > bound for h, bound in enumerate(caps)]
    for i in range(z):
        bit = 1 << i
        for mask in range(1 << z):
            if mask & bit and invalid[mask ^ bit]:
                invalid[mask] = True
    return invalid, None


def support_projection(vertices, degree, core_edges, loads, rows=None, floor=None):
    """Necessary conditions when neither endpoint can be isolated below floor."""
    n, d = vertices, degree
    if (
        type(n) is not int
        or type(d) is not int
        or not 2 <= d <= 64
        or n * d % 2
        or not 0 <= n - 2 * d <= 14
    ):
        raise ValueError("expected degree 2..64, even n*d and 0..14 outside rows")
    z, width = n - 2 * d, d - 1
    rows = [] if rows is None else rows
    floor = n * n // 50 + 1 if floor is None else floor
    if type(floor) is not int or floor < 0:
        raise ValueError("floor must be a nonnegative integer")
    if (
        type(loads) is not list
        or len(loads) != z
        or any(
            type(pair) is not list
            or len(pair) != 2
            or any(type(t) is not int or not 0 <= t <= width for t in pair)
            for pair in loads
        )
    ):
        raise ValueError("one pair of load counts per outside row is required")
    prior = regular_columns(n, d, core_edges, rows)
    if any([m.bit_count() for m in pair] != loads[i] for i, pair in enumerate(rows)):
        raise ValueError("prefix masks disagree with loads")
    q = prior["required_per_side"]
    adj = _adjacency(z, core_edges)
    graph = [sum(1 << j for j in s) for s in adj]
    result = dict(
        status="excluded",
        floor=floor,
        required_per_side=q,
        sides=[],
        scope="Necessary conditions for a maximal regular triangle-free completion in which both isolated-endpoint minima reach the floor. Retained is inconclusive.",
    )
    if prior["failures"]:
        return dict(result, reason="partial_columns", failures=prior["failures"])
    for i, (a, b) in enumerate(loads):
        if min(a, b) < 1 or a + b + len(adj[i]) != d:
            return dict(result, reason="row_degree", row=i)
        for j in sorted(adj[i]):
            if any(loads[i][side] + loads[j][side] > width for side in (0, 1)):
                return dict(result, reason="adjacent_loads", pair=[i, j])
    if any(sum(pair[side] for pair in loads) != q for side in (0, 1)):
        return dict(result, reason="side_total")
    costs = [0] * (1 << z)
    for u in range(1, 1 << z):
        v = (u & -u).bit_length() - 1
        costs[u] = costs[u & (u - 1)] + (graph[v] & u).bit_count()
    prefix = (1 << len(rows)) - 1
    for side in (0, 1):
        own = [p[side] for p in loads]
        opposite = [p[1 - side] for p in loads]
        invalid, failure = _limits(z, width, n // 2, floor, costs, own)
        if failure:
            return dict(result, reason="cheapest_fees", side=side, conflict=failure)
        candidates = []
        rejected = 0
        for u, c in enumerate(costs):
            size = u.bit_count()
            if c or size > width or any(b > size and u >> i & 1 for i, b in enumerate(opposite)):
                continue
            if invalid[u]:
                rejected += 1
            else:
                candidates.append(u)
        columns = []
        for col in prior["sides"][side]["columns"]:
            fixed = sum(1 << i for i in col["support"])
            choices = [
                u for u in candidates if u & prefix == fixed and u.bit_count() >= col["minimum"]
            ]
            upper = max((t.bit_count() for t in choices), default=-1)
            columns.append(dict(prefix=fixed, count=len(choices), maximum=upper))
        maximum = sum(col["maximum"] for col in columns)
        summary = dict(
            independent_after_fees=len(candidates),
            rejected_by_fees=rejected,
            columns=columns,
            maximum=maximum,
        )
        result["sides"].append(summary)
        if any(not c["count"] for c in columns):
            return dict(result, reason="empty_column", side=side)
        if maximum < q:
            return dict(result, reason="projected_total", side=side)
        # Exactly own[i] columns contain row i. Bound both groups separately.
        for i, a in enumerate(own):
            hit = max((u.bit_count() for u in candidates if u >> i & 1), default=-1)
            miss = max((u.bit_count() for u in candidates if not u >> i & 1), default=-1)
            upper = a * hit + (width - a) * miss
            if hit < 0 or (a < width and miss < 0) or upper < q:
                return dict(
                    result, reason="row_capacity", side=side, row=i, hit=hit, miss=miss, upper=upper
                )
    return dict(result, status="retained")
