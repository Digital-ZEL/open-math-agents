"""Search all saturated triangle-free extensions of a supplied pivot residual."""
from itertools import combinations


def pivot_completion(vertices, degree, edges, floor=None, max_nodes=100000, max_checks=2000000):
    """Look for an extension in which every half spans at least floor edges.

    Residual labels are 0 through t-1, owners are t through vertices-2,
    and the pivot is vertices-1. The two budgets limit multiset search nodes
    and residual masks checked during the final half search, respectively.
    """
    n, d = vertices, degree
    if type(n) is not int or type(d) is not int or n < 4 or n % 2 or not 1 <= d < n // 2:
        raise ValueError("expected an even order and positive degree below half")
    t, k = n - 1 - d, n // 2
    if t > 16 or type(edges) is not list:
        raise ValueError("an edge list on at most 16 residual vertices is required")
    b = n*n // 50 + 1 if floor is None else floor
    if type(b) is not int or b < 0 or any(type(x) is not int or x < 0 for x in (max_nodes, max_checks)):
        raise ValueError("floor and both budgets must be nonnegative integers")
    adj = [0]*t
    for pair in edges:
        if type(pair) is not list or len(pair) != 2 or any(type(i) is not int or not 0 <= i < t for i in pair):
            raise ValueError("invalid residual edge")
        i, j = pair
        if i == j or adj[i] >> j & 1 or adj[i] & adj[j]:
            raise ValueError("loop, duplicate edge or triangle")
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    out = dict(vertices=n, degree=d, residual_order=t, floor=b, nodes=0, checks=0,
               terminals=0, columns=None, extension=None, example=None,
               scope="All saturated triangle-free extensions of this labeled residual with a maximum-degree pivot.")
    def answer(status, reason):
        return dict(out, status=status, reason=reason)

    cap = [d-a.bit_count() for a in adj]
    if min(cap) < 1:
        return answer("excluded", "a residual vertex cannot share a neighbor with the pivot")
    full = (1 << t) - 1
    cost, closed = [0]*(full+1), [0]*(full+1)
    columns, tests = [], []
    for m in range(full+1):
        if m:
            r = m & (m-1)
            i = (m-r).bit_length()-1
            cost[m] = cost[r] + (adj[i] & r).bit_count()
            closed[m] = closed[r] | adj[i] | (1 << i)
        size = m.bit_count()
        if size == k-1 and cost[m] < b:
            out["example"] = dict(residual_mask=m, pivot=True, edges=cost[m])
            return answer("excluded", "the pivot and a residual subset violate the floor")
        if size == k-2 and cost[m] + 1 < b:
            tests.append((m, b-1-cost[m]))
        if cost[m] == 0 and size < d and closed[m] == full:
            columns.append(m)
    tests.sort(key=lambda z: -z[1])
    columns = [c for c in columns if all((c & m).bit_count() >= need for m, need in tests)]
    columns.sort(key=lambda c: (-c.bit_count(), c))
    out["columns"] = len(columns)
    if not columns:
        return answer("excluded", "no possible column")
    # Maximality requires one shared column on each missing pair with no internal two-step path.
    needs = [(1 << i) | (1 << j) for i, j in combinations(range(t), 2)
             if not (adj[i] >> j & 1 or adj[i] & adj[j])]
    needs += [1 << i for i in range(t)]
    hit = [sum(1 << j for j, p in enumerate(needs) if c & p == p) for c in columns]
    suffix = [0]*(len(columns)+1)
    for j in reversed(range(len(columns))):
        suffix[j] = suffix[j+1] | hit[j]
    missing = (1 << len(needs))-1
    if suffix[0] != missing:
        return answer("excluded", "no column covers a required vertex or pair")
    members = [[i for i in range(t) if c >> i & 1] for c in columns]
    weights, chosen = [0]*t, []
    # The special order-26 inequality is used only where its hypotheses hold.
    truncated = n == 26 and d == 9 and b >= 14
    half_masks = [m for m in range(full+1) if k-d-1 <= m.bit_count() <= k and cost[m] < b]

    class Limit(Exception):
        pass

    def examine():
        out["terminals"] += 1
        for m in half_masks:
            if out["checks"] == max_checks:
                raise Limit("half check budget exceeded")
            out["checks"] += 1
            fees = sorted(((m & c).bit_count(), i) for i, c in enumerate(chosen))
            for pivot in (0, 1):
                need = k-m.bit_count()-pivot
                if not 0 <= need <= d:
                    continue
                value = cost[m] + pivot*need + sum(f for f, _ in fees[:need])
                if value < b:
                    if out["example"] is None:
                        subset = [i for i in range(t) if m >> i & 1]
                        subset += [t+i for _, i in fees[:need]] + ([n-1] if pivot else [])
                        out["example"] = dict(column_masks=chosen.copy(), subset=sorted(subset), edges=value)
                    return False
        out["extension"] = dict(column_masks=chosen.copy(), pivot=n-1)
        return True

    def visit(start, miss):
        if out["nodes"] == max_nodes:
            raise Limit("column search budget exceeded")
        out["nodes"] += 1
        left = d-len(chosen)
        if not left:
            return not miss and examine()
        filled = sum(min(4, v) for v in weights)
        for j in range(start, len(columns)):
            if miss & ~suffix[j] or (truncated and filled + left*len(members[j]) < 56):
                break
            if any(weights[i] == cap[i] for i in members[j]):
                continue
            chosen.append(columns[j])
            for i in members[j]:
                weights[i] += 1
            if visit(j, miss & ~hit[j]):
                return True
            for i in members[j]:
                weights[i] -= 1
            chosen.pop()
        return False

    try:
        if visit(0, missing):
            return answer("extension", "one saturated extension meets the requested floor")
    except Limit as exc:
        return answer("inconclusive", str(exc))
    return answer("excluded", "no saturated extension meets the requested floor")
