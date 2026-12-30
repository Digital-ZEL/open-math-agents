"""Bound available column slots and total size using a small subset of rows."""
from itertools import combinations, combinations_with_replacement
from residual_cover import residual_cover


def capacity_cut(room, columns, slots, need, max_rows=3):
    """For each tested J, every new column consumes capacity in J.
    The sum of all new sizes is also bounded by capacity inside J plus
    the largest attainable contribution outside J for each remaining slot.
    """
    if (type(room) is not list or len(room) > 17 or type(columns) is not list
            or any(type(v) is not int or v < 0 for v in [*room, slots, need, max_rows])
            or max_rows > 5 or any(type(c) is not int or not 0 <= c < 1 << len(room)
                                   for c in columns)):
        raise ValueError("expected up to 17 capacities, column masks and nonnegative targets, max_rows 0..5")
    blocked = sum(1 << i for i, r in enumerate(room) if not r)
    options = [c for c in columns if not c & blocked]
    if slots and not options:
        return dict(reason="no available column", rows=[], blocked=blocked)
    if not slots:
        return dict(reason="insufficient total size", rows=[], capacity=0, upper=0,
                    outside=0, need=need) if need else None
    tight = [i for i, r in enumerate(room) if 0 < r < slots]
    for k in range(min(max_rows, len(tight))+1):
        for group in combinations(tight, k):
            mask = sum(1 << i for i in group)
            cap = sum(room[i] for i in group)
            minimum = min((c & mask).bit_count() for c in options)
            if slots*minimum > cap:
                return dict(reason="too many required hits", rows=list(group), capacity=cap,
                            per_column=minimum, required=slots*minimum)
            outside = max((c & ~mask).bit_count() for c in options)
            if cap+slots*outside < need:
                return dict(reason="insufficient total size", rows=list(group), capacity=cap,
                            outside=outside, upper=cap+slots*outside, need=need)
    return None


def column_capacity(vertices, degree, edges, marked, floor=None, maximize_outside=False, max_rows=3,
                    max_multisets=0):
    """Require column coverage first. Charge the marked and compulsory columns once."""
    if type(max_multisets) is not int or max_multisets < 0:
        raise ValueError("max_multisets must be a nonnegative integer")
    if type(max_rows) is not int or not 0 <= max_rows <= 5:
        raise ValueError("max_rows must be an integer from 0 to 5")
    out = residual_cover(vertices, degree, edges, marked, floor, maximize_outside)
    out["max_rows"] = max_rows
    if out["status"] == "excluded":
        out["stage"] = "coverage"
        return out
    n, d = vertices, degree
    t = n-1-d
    room = [d]*t
    for i, j in edges:
        room[i] -= 1
        room[j] -= 1
    for i in marked:
        room[i] -= 1
    for col in out["forced"]:
        for i in range(t):
            room[i] -= col >> i & 1
    slots = d-1-len(out["forced"])
    # Maximality requires each residual vertex in a column. At the stated
    # order, degree and floor, PR 82 strengthens the total to 51.
    minimum = 51 if n == 26 and d == 8 and out["floor"] >= 14 else t
    paid = len(marked)+sum(c.bit_count() for c in out["forced"])
    need = max(0, minimum-paid)
    cut = capacity_cut(room, out["columns"], slots, need, max_rows)
    result = dict(out, stage="capacity", status="excluded" if cut else "retained",
                slots=slots, room=room, minimum_total=minimum, paid=paid,
                minimum_extra=need, obstruction=cut)

    if cut or not max_multisets:
        return result
    # This relaxation tests capacities and total size only. A feasible
    # multiset does not certify a graph or even simultaneous coverage.
    result.update(stage="multisets", checked=0)
    for choice in combinations_with_replacement(out["columns"], slots):
        if result["checked"] >= max_multisets:
            return dict(result, status="inconclusive")
        result["checked"] += 1
        if sum(c.bit_count() for c in choice) < need:
            continue
        if all(sum(c >> i & 1 for c in choice) <= room[i] for i in range(t)):
            return dict(result, example_extra=list(choice))
    return dict(result, status="excluded", obstruction=dict(reason="no capacity-feasible multiset"))
