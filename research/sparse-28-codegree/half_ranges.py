"""Necessary residual edge ranges for a saturated sparse-half counterexample."""


def seed_bound(vertices, size):
    """A sufficient upper bound, with no graph search. None means no guarantee."""
    if (
        type(vertices) is not int
        or type(size) is not int
        or vertices < 1
        or not 0 <= size <= vertices
    ):
        raise ValueError("expected a positive order and an independent set size within it")
    r, p = vertices // 2 - size, size // 2
    if r <= 0:
        return 0
    if p >= max(r, 2 * r - 3):
        return r * p
    return None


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


def pivot_caps(n, d, weight_min, independent_min, whole_floors):
    """Upper bounds when every full pivot has at least weight_min incidences.

    A full vertex has degree d. In the case without a full edge, the
    independent full vertices can all be deleted with disjoint edge losses.
    """
    t = n - 1 - d
    counts = [p for p in range(1, n // 2) if 2 * (whole_floors[n - p] + d * p) <= n * (d - 1) + p]
    # In the independent case 2M+W <= (d-1)t+p-1. Also
    # M+d+W >= dp+B(n-p). Eliminate W using both lower bounds.
    limits = []
    for p in counts:
        cap = (d - 1) * t + p - 1
        limits.append(min((cap - independent_min) // 2, cap - d * (p - 1) - whole_floors[n - p]))
    isolated = max(limits) if limits else None
    pair = d * (n - 2 * d) // 2
    unrestricted = (d * t - weight_min) // 2
    return dict(
        degree=d,
        minimum_weight=weight_min,
        independent_full_counts=counts,
        independent_weight=independent_min,
        independent_upper_bounds=limits,
        without_full_edge=isolated,
        with_full_edge=pair,
        any_pivot=unrestricted,
        minimizing_pivot=min(unrestricted, max(pair, isolated) if counts else pair),
    )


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
    old26 = (
        [dict(row, edge_min=39, edge_max=41) for row in rows if row["degree"] == 8]
        if n == 26
        else None
    )
    minimum = [] if n == 26 else None
    caps = prior28 = prior17 = prior13 = lifted = None
    threshold = next(a for a in range(k + 1) if (cost := seed_bound(n, a)) is not None and cost < b)
    if n <= 26:
        remaining = []
        method = "finite computer-assisted verification through 27, with external enumeration"
    else:
        # High degrees have an explicit sparse half. At order 28 the
        # cut argument also excludes all degrees below eight.
        remaining = [
            dict(row, edge_min=max(row["edge_min"], refined[row["residual_order"]]))
            for row in rows
            if row["degree"] < threshold
            and (n != 28 or row["degree"] >= 8)
            and refined[row["residual_order"]] <= row["edge_max"]
        ]
        method = (
            "averaging, degree capacity, independent deletions and the independent-set construction"
        )
        if n == 28:
            method += ", the degree-ten search, neighbor deletion, column coverage, light-row extensions, weight and pivot bounds, and the cut argument using McKay's order-23 catalogue"
            whole = deletion_floors(k, b, n - 1)
            caps = [
                pivot_caps(n, d, w, a, whole)
                for d, w, a in [(8, 45, 45), (9, 60, 60), (10, 71, 72)]
            ]
            limits = {c["degree"]: c for c in caps}
            remaining = [
                dict(r, edge_max=min(r["edge_max"], limits[r["degree"]]["any_pivot"]))
                for r in remaining
            ]
            minimum = [
                dict(r, edge_max=min(r["edge_max"], limits[r["degree"]]["minimizing_pivot"]))
                for r in remaining
            ]
            prior28 = minimum
            from neighbor_floors import neighbor_floors

            lifted = neighbor_floors(13, 16, 19)["rows"]
            prior17 = [r for r in minimum if r["degree"] != 10]
            caps = [
                pivot_caps(n, d, w, a, whole)
                for d, w, a in [(8, 49, 49), (9, 62, 62), (10, 71, 72)]
            ]
            limits = {c["degree"]: c for c in caps}
            remaining = [
                dict(
                    r,
                    edge_min={8: 44, 9: 38}[r["degree"]],
                    edge_max=limits[r["degree"]]["any_pivot"],
                )
                for r in remaining
                if r["degree"] != 10
            ]
            minimum = [dict(r, edge_max=limits[r["degree"]]["minimizing_pivot"]) for r in remaining]
            prior13 = minimum
            minimum = [dict(r, edge_max=44) if r["degree"] == 9 else r for r in prior13]
            prior12 = minimum
            def exclude_38(rows):
                return [dict(r, edge_min=39) if r["degree"] == 9 else r for r in rows]
            remaining = exclude_38(remaining)
            minimum = exclude_38(minimum)
            before_local = minimum
            minimum = [dict(r, edge_max=47) if r["degree"] == 8 else r for r in minimum]
            method += ", the regular degree-nine and degree-eight four-cycle searches, and the four-fives and column intersection reductions (fork PRs 118 and 120), followed by the regular degree-eight codegree split"
    return dict(
        vertices=n,
        sufficient_independent_size=threshold,
        prior_order_28_reduction=prior28,
        after_degree_ten=prior17,
        after_incidence=prior13,
        # Necessary degree sequences only for a degree-nine pivot at order 28.
        residual_39_patterns=[
            sorted([6]*s + [5]*(p-s) + [4]*(18-p-len(low)) + low, reverse=True)
            for p,s,low in [(4,2,[]), (5,1,[]), (5,2,[3]), (6,0,[]),
                            (6,1,[3]), (6,2,[2]), (6,2,[3,3]), (7,0,[3]),
                            (7,1,[2]), (7,1,[3,3])]
        ] if n == 28 else None,
        after_regular_nine=prior12 if n == 28 else None,
        neighbor_deletion_floors=lifted,
        half=k,
        counterexample_floor=b,
        arithmetic_ranges=rows,
        independent_deletion_floors=[
            dict(residual_order=j, edge_min=floor) for j, floor in refined.items()
        ],
        prior_order_24_reduction=prior,
        remaining=remaining,
        prior_order_26_reduction=old26,
        minimum_pivot_ranges=minimum,
        nonregular_pivot_ranges=(
            [dict(r, edge_max=r["edge_max"] - 1) for r in exclude_38(prior13)] if n == 28 else None
        ),
        before_codegree_split=before_local if n == 28 else None,
        regular_cycle_bounds=(
            dict(
                degree=8,
                minimum=16,
                maximum=18,
                core_minimum=15,
                core_maximum=17,
                squared_deviation_from_three=[19, 35],
                cycles_with_even_incidence=17,
            )
            if n == 28
            else None
        ),
        regular_pivot_cases=[] if n == 28 else None,
        pivot_caps=caps,
        minimum_pivot_note=(
            "The paired load search excludes the last residual minimum of 39. "
            "The prior_order_26_reduction field records the earlier unrestricted pivot bounds."
            if n == 26
            else (
                "Minimize over maximum-degree vertices. If two are adjacent, the pair bound applies. "
                "Otherwise all such vertices form an independent set. The degree-ten search "
                "excludes both branches at that degree. Degree eight requires a full neighbor at every "
                "full vertex. The codegree split rules out a regular saturated counterexample. Degree eight has minimum 44 to 47. Degree nine is nonregular, "
                "with minimum from 39 to 44. The pivot_caps entries are arithmetic bounds before these restrictions."
                if n == 28
                else None
            )
        ),
        method=method,
        scope="necessary conditions after saturation",
        warning="A surviving range does not establish existence. Other results may narrow it.",
    )


if __name__ == "__main__":
    import json

    print(json.dumps(half_ranges(26), indent=2))
