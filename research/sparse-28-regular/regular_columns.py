"""Check necessary column sizes for a partially assigned regular graph."""

from functools import lru_cache
from edge_anchors import _adjacency


def regular_columns(vertices, degree, core_edges, rows):
    """Use the labels of edge-anchors. Only an exclusion is conclusive."""
    n, d = vertices, degree
    if (
        type(n) is not int
        or type(d) is not int
        or not 2 <= d <= 64
        or not 0 <= n - 2 * d <= 20
        or n * d % 2
        or type(rows) is not list
        or len(rows) > n - 2 * d
    ):
        raise ValueError("need 2..64 for d, even n*d and up to 20 outside vertices")
    z = n - 2 * d
    adj = _adjacency(z, core_edges)
    masks = [sum(1 << i for i in ns) for ns in adj]
    width = d - 1
    for i, pair in enumerate(rows):
        if (
            type(pair) is not list
            or len(pair) != 2
            or any(type(a) is not int or not 0 <= a < 1 << width for a in pair)
        ):
            raise ValueError("expected pairs of side masks")
        if any(j < i and (rows[j][0] & pair[0] or rows[j][1] & pair[1]) for j in adj[i]):
            raise ValueError("adjacent rows cannot have a common owner")

    @lru_cache(None)
    def alpha(mask):
        if not mask:
            return 0
        v = (mask & -mask).bit_length() - 1
        other = mask ^ (1 << v)
        return max(alpha(other), 1 + alpha(other & ~masks[v]))

    q = n * d // 2 - d * d - len(core_edges)
    free = ((1 << z) - 1) ^ ((1 << len(rows)) - 1)
    failures = []
    for i, neighbors in enumerate(adj):
        if d - len(neighbors) < 2 or (
            i < len(rows)
            and (not all(rows[i]) or sum(m.bit_count() for m in rows[i]) != d - len(neighbors))
        ):
            failures.append(dict(reason="row_degree", row=i))
    sides = []
    for side in (0, 1):
        columns = []
        for j in range(width):
            support = [i for i, pair in enumerate(rows) if pair[side] >> j & 1]
            forbidden = 0
            available = free
            for i in support:
                available &= ~masks[i]
                forbidden |= rows[i][1 - side]
            low = max(len(support), forbidden.bit_count())
            high = min(width, len(support) + alpha(available))
            columns.append(dict(support=support, forbidden=forbidden, minimum=low, maximum=high))
            if low > high:
                failures.append(dict(reason="support_capacity", side=side, column=j))
            for i, pair in enumerate(rows):
                if i in support or any(k in adj[i] for k in support):
                    continue
                if not (pair[1 - side] & ~forbidden or available & masks[i]):
                    failures.append(dict(reason="no_common_neighbor", side=side, column=j, row=i))
        lower = sum(c["minimum"] for c in columns)
        upper = sum(c["maximum"] for c in columns)
        if not lower <= q <= upper:
            failures.append(dict(reason="side_total", side=side))
        sides.append(dict(columns=columns, minimum=lower, maximum=upper))
    return dict(
        status="excluded" if failures else "retained",
        required_per_side=q,
        sides=sides,
        failures=failures,
        scope="Necessary conditions for a saturated regular triangle-free completion. Retained does not imply existence.",
    )
