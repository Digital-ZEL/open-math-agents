"""Necessary residual degree-sum bounds for one independent pivot column."""

from half_ranges import deletion_floors


def column_bounds(vertices, degree, residual_edges, column_degrees=None):
    """Test a column using all or the highest residual degrees in it."""
    if any(type(i) is not int for i in (vertices, degree, residual_edges)):
        raise ValueError("integer parameters required")
    if vertices < 8 or vertices % 2 or not 1 <= degree < vertices // 2:
        raise ValueError("need even order at least eight and positive degree below half")
    t = vertices - 1 - degree
    if not 0 <= residual_edges <= t * t // 4:
        raise ValueError("residual edge count outside the triangle-free range")
    b, k = vertices * vertices // 50 + 1, vertices // 2 - 2
    floors = deletion_floors(k, b - 1, t)
    rows = []
    for c in range(min(t, degree - 1) + 1):
        r = min(t - k, c)
        # For r = c no marked vertices remain. Otherwise t-r = k,
        # and the full remainder contains exactly c-r marked vertices.
        cap = residual_edges - floors[t - r] + c - r
        rows.append(dict(size=c, largest=r, degree_sum_cap=cap))
    result = dict(
        residual_order=t,
        counterexample_floor=b,
        bounds=rows,
        scope="One column of a maximum-degree pivot. Passing this test does not prove realizability.",
    )
    if column_degrees is None:
        return dict(**result, status="bounds_only")
    if (
        type(column_degrees) is not list
        or len(column_degrees) >= len(rows)
        or any(type(v) is not int or not 0 <= v <= min(t - 1, degree - 1) for v in column_degrees)
    ):
        raise ValueError("expected a list of residual degrees for a possible column")
    row = rows[len(column_degrees)]
    total = sum(sorted(column_degrees, reverse=True)[: row["largest"]])
    return dict(
        **result,
        status="excluded" if total > row["degree_sum_cap"] else "survives",
        checked=row,
        largest_degree_sum=total
    )
