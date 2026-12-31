"""Lift an induced-edge lower bound using independent neighbors of a maximum vertex."""


def _ceil(a, b):
    return -(-a // b)


def _reject(n, m, a, floors, start):
    # Hypothesize a maximum vertex v of degree a. Its neighbors are independent.
    if 2 * m > n * a:
        return "average"
    if m - a < floors[n - 1]:
        return "delete_vertex"
    forced = 2 * m - n * (a - 1)
    for r, threshold in ((2, 3), (3, 6), (4, 9)):
        if n - r >= start and forced >= threshold and m - r * a < floors[n - r]:
            return "independent_maxima"
    if a == 0 or n - 2 < start:
        return None
    cap = min(a, m - a - floors[n - 2])
    if cap < 0 or 2 * (m - a) > (n - 1) * cap:
        return "remainder"
    total = 2 * m - a - (n - 1 - a) * cap
    for r in range(2, min(a, n - start) + 1):
        if m - _ceil(r * total, a) < floors[n - r]:
            return "independent_neighbors"
    return None


def neighbor_floors(start, minimum, stop):
    """Each start-subset of a triangle-free graph has at least minimum edges."""
    if (
        any(type(x) is not int for x in (start, minimum, stop))
        or not 2 <= start <= stop <= 128
        or not 0 <= minimum <= start * start // 4
    ):
        raise ValueError("need 2 <= start <= stop <= 128 and a floor within Mantel's bound")
    floors = {start: minimum}
    rows = [dict(order=start, floor=minimum, rejected=[])]
    for n in range(start + 1, stop + 1):
        rejected = []
        m = _ceil(n * floors[n - 1], n - 2)
        while m <= n * n // 4:
            reasons = {}
            # Include every integer maximum between the degree and deletion bounds.
            for a in range(_ceil(2 * m, n), min(m - floors[n - 1], n - 1) + 1):
                reason = _reject(n, m, a, floors, start)
                if reason is None:
                    break
                reasons[str(a)] = reason
            else:
                rejected.append(dict(edges=m, by_degree=reasons))
                m += 1
                continue
            break
        if m > n * n // 4:
            return dict(
                status="impossible",
                first_impossible=n,
                rows=rows,
                rejected=rejected,
                scope="No such triangle-free graph at this order or larger.",
            )
        floors[n] = m
        rows.append(dict(order=n, floor=m, rejected=rejected))
    return dict(
        status="bounds", rows=rows, scope="Necessary floors only. Equality need not be attainable."
    )
