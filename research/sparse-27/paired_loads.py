"""List the possible opposite row loads at an edge joining maximum-degree vertices."""
from edge_anchors import _adjacency
from half_ranges import deletion_floors


def _fees(owners, k, target):
    """Minimum total if the k cheapest of the given owners must pay target."""
    if target <= 0:
        return 0
    return target+(owners-k)*((target+k-1)//k)


def paired_loads(vertices, degree, core_edges, loads, minimum_other=None, floor=None,
                 max_nodes=100000):
    """A fixed order of the core and a fixed first load vector are used.

    The optional minimum_other bounds the residual at the opposite endpoint.
    In particular, use the first residual when the first endpoint minimizes.
    This is a relaxation. No permutations of rows have been factored out.
    """
    n, d = vertices, degree
    if (type(n) is not int or type(d) is not int or n % 2 or not 2 <= d < n//2
            or not 2 <= n-2*d <= 14 or d > 32):
        raise ValueError("expected even order, degree 2..32 below half and 2..14 core vertices")
    k, p, z = n//2, d-1, n-2*d
    adj = _adjacency(z, core_edges)
    b = n*n//50+1 if floor is None else floor
    if (type(b) is not int or not 0 <= b <= (k-1)*(k-2)//2
            or type(max_nodes) is not int or max_nodes < 0
            or (minimum_other is not None and (type(minimum_other) is not int or minimum_other < 0))):
        raise ValueError("invalid half floor, residual lower bound or node budget")
    if type(loads) is not list or len(loads) != z or any(
            type(a) is not int or not 1 <= a <= p for a in loads):
        raise ValueError("one positive first-side load per core vertex is required")
    e = len(core_edges)
    first = e+sum(loads)
    floors = deletion_floors(k-1, b, z+p)
    other = max(floors[z+p], minimum_other or 0)
    # The other endpoint and p vertices on one side can be completed by
    # k-p-1 owners on the other. The endpoint contributes one per such owner.
    cross = 0
    for endpoint in (0, 1):
        h = k-p-endpoint
        if 1 <= h <= p:
            cross = max(cross, _fees(p, h, b-endpoint*h))
    room = [d-len(row)-a for row, a in zip(adj, loads)]
    upper = min(d*z-first, p*p-cross+e)
    out = dict(first_residual=first, minimum_other=other, maximum_other=upper,
               core_deficit_limit=d*z-first-other, minimum_cross=cross,
               first_side_deficit_limit=p*p-cross-sum(loads), nodes=0, profiles=[],
               scope="Paired load inequalities only. Retention does not imply a graph. "
                     "A budget cutoff is inconclusive, even with partial results.")

    def exclude(reason):
        return dict(out, status="excluded", reason=reason)

    if other > upper or min(room) < 1 or sum(loads)+cross > p*p:
        return exclude("residual or degree capacity")
    if any(loads[i]+loads[j] > p for i, j in core_edges):
        return exclude("adjacent first-side loads")
    # A (k-1)-set with f edges sends at least (n-k+1)(b-f) edges out
    # and at most d(k-1)-2f. The two endpoints can improve this floor.
    den = n-k-1
    whole = -((d*(k-1)-(n-k+1)*b)//den)
    masks = [sum(1 << i for i in row) for row in adj]
    size = 1 << z
    inside, lower, total = [0]*size, [0]*size, [0]*size
    for u in range(1, size):
        rest = u & (u-1)
        i, s = (u ^ rest).bit_length()-1, u.bit_count()
        inside[u] = inside[rest]+(masks[i] & rest).bit_count()
        total[u] = total[rest]+loads[i]
        need = max(s, floors.get(p+s, 0)-inside[u])
        if p+s == k-2:
            need = max(need, whole-inside[u])
        for h in (0, 1):
            take = k-1-s-h
            if 1 <= take <= p:
                need = max(need, _fees(p, take, b-inside[u]-h*(take+1)))
            elif take == 0 and inside[u]+h < b:
                return exclude("core subset with endpoints")
        lower[u] = need
        if total[u] < need:
            return exclude("first-side subset")
    sums, chosen = [0]*size, []
    suffix = [sum(room[i:]) for i in range(z+1)]

    def visit(i, paid):
        if out["nodes"] >= max_nodes:
            return False
        out["nodes"] += 1
        if paid+suffix[i]+e < other or paid+z-i+e > upper:
            return True
        if i == z:
            out["profiles"].append(dict(loads=chosen.copy(), residual=e+paid,
                                        deficit=d*z-first-e-paid))
            return True
        top = min([p, room[i]] + [p-chosen[j] for j in adj[i] if j < i])
        bit = 1 << i
        least = max(1, other-e-paid-suffix[i+1],
                    max(lower[bit+u]-sums[u] for u in range(bit)))
        for val in range(least, top+1):
            for u in range(bit):
                sums[bit+u] = sums[u]+val
            chosen.append(val)
            if not visit(i+1, paid+val):
                return False
            chosen.pop()
        return True

    if not visit(0, 0):
        return dict(out, status="inconclusive")
    if not out["profiles"]:
        return exclude("no opposite load vector")
    return dict(out, status="retained")
