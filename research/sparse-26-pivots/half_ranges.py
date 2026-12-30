"""Necessary residual edge ranges for a saturated sparse-half counterexample."""


def _ceil(a, b):
    return -(-a // b)


def deletion_floors(start, minimum, stop):
    """Lift an edge floor by deleting independent maximum-degree vertices."""
    if any(type(x) is not int for x in (start, minimum, stop)) or not (
        2 <= start <= stop and 0 <= minimum <= start * (start - 1) // 2
    ):
        raise ValueError("need a valid initial order, edge floor and final order")
    floors = {start: minimum}
    ramsey = [(2, 3), (3, 6), (4, 9)]
    for j in range(start + 1, stop + 1):
        base = floors[j - 1]
        edges = _ceil(j * base, j - 2)
        while True:
            degree_cap = edges - base
            forced = 2 * edges - j * (degree_cap - 1)
            if not any(
                j - size >= start
                and forced >= threshold
                and edges - size * degree_cap < floors[j - size]
                for size, threshold in ramsey
            ):
                break
            edges += 1
        floors[j] = edges
    return floors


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
    refined = deletion_floors(k - 1, b, n - 2) if k >= 3 else {}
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
        caps = {8: 42, 9: 41}
        lower = {8: 36, 9: 34}
        remaining = [
            dict(
                row,
                edge_min=max(row["edge_min"], refined[row["residual_order"]], lower[row["degree"]]),
                edge_max=min(row["edge_max"], caps[row["degree"]]),
            )
            for row in rows
            if row["degree"] in caps
        ]
        method = "order-26 independent deletions, column and weight bounds, residual completions at degree nine and computer-assisted exclusions of degree ten and saturated degree seven"
    else:
        remaining = [
            dict(row, edge_min=max(row["edge_min"], refined[row["residual_order"]]))
            for row in rows
            if refined[row["residual_order"]] <= row["edge_max"]
        ]
        method = "averaging, degree capacity and independent deletions"
    return dict(
        vertices=n,
        half=k,
        counterexample_floor=b,
        arithmetic_ranges=rows,
        independent_deletion_floors=[
            dict(residual_order=j, edge_min=floor) for j, floor in refined.items()
        ],
        prior_order_24_reduction=prior,
        remaining=remaining,
        minimum_pivot_ranges=(
            [dict(row, edge_max={8: 40, 9: 36}[row["degree"]]) for row in remaining]
            if n == 26 else None
        ),
        minimum_pivot_note=(
            "Minimize residual edges among maximum-degree vertices. At degree eight, "
            "a minimum of 40 requires an 8-regular graph. The remaining field covers any pivot."
            if n == 26 else None
        ),
        method=method,
        scope="necessary conditions after saturation",
        warning="A surviving range does not establish existence. Other results may narrow it.",
    )


if __name__ == "__main__":
    import json

    print(json.dumps(half_ranges(26), indent=2))
