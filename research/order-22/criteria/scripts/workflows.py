"""Graph algorithms and example dispatch for order 22."""
import re

def integer(value, name, low=None, high=None):
    if type(value) is not int:
        raise ValueError(f"{name} must be a JSON integer")
    if (low is not None and value < low) or (high is not None and value > high):
        raise ValueError(f"{name} is outside the supported range [{low}, {high}]")
    return value


def _graph_rows(vertices, edges, triangle_free):
    n = integer(vertices, "vertices", 1, 22)
    if not isinstance(edges, list) or len(edges) > n * (n - 1) // 2:
        raise ValueError("supply a list of distinct unordered edges")
    adj = [0] * n
    for pair in edges:
        if not isinstance(pair, list) or len(pair) != 2:
            raise ValueError("each edge must be a two-element array")
        i, j = (integer(x, "endpoint", 0, n - 1) for x in pair)
        if i == j or adj[i] & (1 << j):
            raise ValueError("self-loop or duplicate edge")
        if triangle_free and adj[i] & adj[j]:
            raise ValueError("triangle present")
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    return adj


def triangle_cut(vertices, edges):
    """Exact max cut via an independent neighborhood and a fixed pivot color."""
    adj = _graph_rows(vertices, edges, True)
    n = len(adj)
    pivot = max(range(n), key=lambda x: adj[x].bit_count())
    neighbors = [i for i in range(n) if adj[pivot] >> i & 1]
    rest = [i for i in range(n) if i != pivot and i not in neighbors]
    # Only rest is enumerated. Gray code changes one color per step.
    free = sum(1 << i for i in rest)
    base = sum((adj[i] & free).bit_count() for i in rest) // 2
    best, side, tested = len(edges) + 1, 0, 0
    for step in range(1 << len(rest)):
        if step:
            v = rest[(step & -step).bit_length() - 1]
            row = adj[v] & free
            delta = 2 * (row & side).bit_count() - row.bit_count()
            base += -delta if side >> v & 1 else delta
            side ^= 1 << v
        tested += 1
        if base >= best:
            continue
        cost, chosen = base, side
        for i in neighbors:
            ones = (adj[i] & side).bit_count()
            zeros = adj[i].bit_count() - ones
            cost += min(ones, zeros)
            if ones < zeros:
                chosen |= 1 << i
        if cost < best:
            best, answer = cost, chosen
            if best == 0:
                break
    colors = [answer >> i & 1 for i in range(n)]
    uncut = [[i, j] for i, j in edges if colors[i] == colors[j]]
    if len(uncut) != best:
        raise ArithmeticError("cut reconstruction mismatch")
    return dict(scope="one supplied simple triangle-free graph", pivot=pivot,
                maximum_degree=len(neighbors), assignments_visited=tested,
                minimum_monochromatic=best, ordered_loss=2 * best,
                maximum_cut=len(edges) - best, colors=colors, monochromatic_edges=uncut)


def _minimum_selection(adj, edges, k):
    """Minimize pair conflicts. Equal open neighborhoods form independent classes."""
    n = len(adj)
    classes = {}
    for i, row in enumerate(adj):
        classes.setdefault(row, []).append(i)
    # Branch first on high-degree classes. For fixed total in a pair of
    # classes the cost is affine or concave, so at most one must be split.
    groups = []
    for row, members in sorted(classes.items(), key=lambda p: -p[0].bit_count()):
        prefixes = [0]
        for i in members:
            prefixes.append(prefixes[-1] | (1 << i))
        groups.append((row, len(members), prefixes))
    # Greedy feasible upper bound.
    mask = best = 0
    for _ in range(k):
        fee, _, i = min(((row & mask).bit_count(), row.bit_count(), i)
                        for i, row in enumerate(adj) if not (mask >> i & 1))
        mask |= 1 << i
        best += fee
    answer, nodes, pruned = mask, 0, 0

    def visit(j, left, need, mask, cost, split):
        nonlocal best, answer, nodes, pruned
        nodes += 1
        if cost >= best:
            return
        if need == 0:
            best, answer = cost, mask
            return
        # Relax the problem by discarding conflicts among future choices.
        # The need cheapest marginal costs give a safe lower bound.
        fees = []
        for t in range(j, len(groups)):
            row, width, _ = groups[t]
            fees.extend([(row & mask).bit_count()] * width)
        fees.sort()
        if cost + sum(fees[:need]) >= best:
            pruned += 1
            return
        row, size, prefixes = groups[j]
        fee = (row & mask).bit_count()
        rest = left - size
        low, high = max(0, need - rest), min(size, need)
        choices = range(high, low - 1, -1) if fee == 0 else range(low, high + 1)
        for take in choices:
            partial = 0 < take < size
            if partial and split:
                continue
            visit(j + 1, rest, need - take, mask | prefixes[take],
                  cost + fee * take, split or partial)
            if best == 0:
                break

    visit(0, n, k, 0, 0, False)
    chosen = [i for i in range(n) if answer >> i & 1]
    induced = [[i, j] for i, j in edges if i in chosen and j in chosen]
    if len(chosen) != k or len(induced) != best:
        raise ArithmeticError("selection reconstruction mismatch")
    return dict(subset_size=k, subset=chosen, induced_edges=induced,
                minimum_induced_edges=best, search_nodes=nodes,
                twin_classes=len(groups), lower_bound_prunes=pruned)


def sparse_half(vertices, edges):
    adj = _graph_rows(vertices, edges, True)
    n = len(adj)
    result = _minimum_selection(adj, edges, n // 2)
    result.update(scope="one supplied simple triangle-free graph",
                  limit=n*n//50, meets_bound=50*result["minimum_induced_edges"] <= n*n)
    return result


def conflict_selection(vertices, edges, select):
    adj = _graph_rows(vertices, edges, False)
    k = integer(select, "select", 0, len(adj))
    return dict(scope="one supplied simple conflict graph", **_minimum_selection(adj, edges, k))


def ten_to_half(vertices, edges, seed):
    """Construct a feasible sparse half from a ten-set, with no optimality claim."""
    integer(vertices, "vertices", 22, 22)
    adj = _graph_rows(vertices, edges, True)
    if not isinstance(seed, list) or len(seed) != 10:
        raise ValueError("seed must be an array of ten distinct vertices")
    A = {integer(i, "seed vertex", 0, 21) for i in seed}
    if len(A) != 10:
        raise ValueError("duplicate seed vertex")
    V = set(range(22))
    B = V - A
    def neighbors(v, group):
        return {i for i in group if adj[v] >> i & 1}
    def induced(group):
        return [[i, j] for i, j in edges if i in group and j in group]
    initial = len(induced(A))
    if initial > 5:
        raise ValueError("the ten-set must span at most five edges")
    def finish(group, method):
        inside = induced(group)
        if len(group) != 11 or not group <= V or len(inside) > 9:
            raise ArithmeticError("sparse half witness failed recount")
        return dict(scope="one feasible 11-set, optimality not tested", method=method,
                    seed_edges=initial, subset=sorted(group), induced_edges=inside,
                    edge_count=len(inside))
    def extend(group, method):
        x = min(V - group, key=lambda i: (len(neighbors(i, group)), i))
        if len(induced(group)) + len(neighbors(x, group)) <= 9:
            return finish(group | {x}, method)
    answer = extend(A, "extend")
    if answer:
        return answer
    pivot = min(B, key=lambda i: (-len(neighbors(i, B)), i))
    if len(induced(B - {pivot})) <= 9:
        return finish(B - {pivot}, "delete from complement")
    # Every B-edge must split A into complementary five-sets.
    T = neighbors(pivot, A)
    Z = neighbors(pivot, B)
    if len(Z) >= 4:
        # Nine independent vertices. Among the 13 outside, any two
        # costing at most four each suffice, even with an edge between them.
        nine = T | set(sorted(Z)[:4])
        extra = sorted(V - nine, key=lambda i: (len(neighbors(i, nine)), i))[:2]
        if sum(len(neighbors(i, nine)) for i in extra) <= 8:
            return finish(nine | set(extra), "independent nine")
        # At least twelve have five or more neighbors in the same nine.
        heavy = sorted(i for i in V - nine if len(neighbors(i, nine)) >= 5)
        return finish(set(heavy[:11]), "majority neighbors")
    low = sorted((i for i in B if len(neighbors(i, T)) <= 2),
                 key=lambda i: (len(neighbors(i, T)), i))
    if len(Z) == 2:
        return finish(T | set(low[:6]), "alternating sides")
    # Degree three gives at least five low vertices including three zeros.
    answer = extend(T | set(low[:5]), "replace then extend")
    if not answer:
        raise ArithmeticError("replacement did not admit an extension")
    return answer


WORKFLOWS = {
    "ten-to-half": (ten_to_half, "Construct an 11-set with at most nine edges from a ten-set with at most five in a triangle-free graph of order 22.",
                    {"vertices":22,"edges":[[0,1],[2,3]],"seed":list(range(10))}),
    "conflict-selection": (conflict_selection, "Choose exactly select of 1–22 items with minimum pair conflicts. Triangles allowed.",
                           {"vertices": 5, "select": 3, "edges": [[0,1],[0,2],[1,2],[2,3],[3,4]]}),
    "sparse-half": (sparse_half, "Minimize induced edges on floor(n/2) vertices of one triangle-free graph of order 1 to 22.",
                    {"vertices": 6, "edges": [[0,1],[1,2],[2,3],[3,4],[4,0]]}),
    "triangle-cut": (triangle_cut, "Minimize monochromatic edges on one simple triangle-free graph of order 1 to 22.",
                     {"vertices": 5, "edges": [[0,1],[1,2],[2,3],[3,4],[4,0]]}),
}

def suggest(question):
    """Suggest a workflow for inspection. The solver must still bind its inputs."""
    q = " ".join(question.casefold().split())
    rules = {
        "ten-to-half": (r"ten[ -]to[ -]half|(?:10|ten)[ -]set.+(?:half|five edges)",),
        "conflict-selection": (r"conflict[ -]selection|select.+(?:conflict|incompatib)|minimum.+pair conflicts",),
        "sparse-half": (r"erd[oő]s #?128\b|sparse[ -]hal(?:f|ves)\b",),
        "triangle-cut": (r"triangle[ -]free|erd[oő]s #?23\b", r"max(?:imum)?[ -]?cut|monochromatic|two.colou?r|2.colou?r|pivot cut|cut loss"),
    }
    return [name for name, patterns in rules.items() if all(re.search(p, q) for p in patterns)]


def execute(name, data):
    import inspect
    function, _, _ = WORKFLOWS[name]
    if not isinstance(data, dict):
        raise ValueError("workflow input must be a JSON object")
    try:
        inspect.signature(function).bind(**data)
    except TypeError as error:
        raise ValueError(str(error)) from error
    return {"workflow": name, "inputs": data, "result": function(**data)}
