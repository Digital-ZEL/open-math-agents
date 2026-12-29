"""Necessary residual edge ranges for a saturated sparse-half counterexample."""


def _ceil(a, b):
    return -(-a // b)


def half_ranges(vertices):
    """Separate necessary arithmetic bounds from completed finite checks."""
    n = vertices
    if type(n) is not int or n < 4 or n % 2:
        raise ValueError("an even integer order of at least four is required")
    k, b = n // 2, n * n // 50 + 1
    floors = {k - 1: b}
    for j in range(k, n - 1):
        if j > 2:
            floors[j] = _ceil(j * floors[j - 1], j - 2)
    rows = []
    for d in range(1, k):
        t, r = n - 1 - d, k - d
        if t > d * (d - 1):
            continue
        # Lower bound after substituting the column capacity d(d-1).
        rhs = b * t * (t - 1) - r * (t - 1) * d * (d - 1)
        if r == 1 and rhs > 0:
            continue
        low = max(floors[t], _ceil(rhs, r * (r - 1)) if r > 1 else 0)
        # Upper bound after substituting the residual capacity td-2M.
        high = min(t * (d - 1) // 2, (t * (t - 1) * (r * d - b)) // (r * (2 * t - r - 1)))
        if low <= high:
            rows.append(dict(degree=d, residual_order=t, edge_min=low, edge_max=high))
    prior = None
    if n == 24:
        prior = [
            dict(row, edge_max=min(row["edge_max"], {7: 40, 8: 39}[row["degree"]]))
            for row in rows
            if row["degree"] in (7, 8)
        ]
    if n <= 24:
        remaining = []
        method = "finite computer-assisted verification through 25, outside Lean"
    elif n == 26:
        caps = {7: 48, 8: 47, 9: 44}
        remaining = [
            dict(row, edge_max=min(row["edge_max"], caps[row["degree"]]))
            for row in rows
            if row["degree"] in caps
        ]
        method = "order-26 size bounds and computer-assisted degree-ten exclusion"
    else:
        remaining = [dict(row) for row in rows]
        method = "averaging and degree capacity only"
    return dict(
        vertices=n,
        half=k,
        counterexample_floor=b,
        arithmetic_ranges=rows,
        prior_order_24_reduction=prior,
        remaining=remaining,
        method=method,
        scope="necessary conditions after saturation",
        warning="A surviving range does not establish existence. Other results may narrow it.",
    )


if __name__ == "__main__":
    import json

    print(json.dumps(half_ranges(26), indent=2))
