"""Check column coverage around a pivot with a marked full neighbor."""
from itertools import combinations
from edge_anchors import _adjacency


def _bits(mask):
    while mask:
        low = mask & -mask
        yield low.bit_length()-1
        mask -= low


def _maximal(graph, marked, width):
    """Independent dominating sets specified by their intersection with the core."""
    all_rows = (1 << len(graph))-1
    core = all_rows ^ marked

    def extend(available, used, banned):
        if used.bit_count() > width:
            return
        if available:
            v = available & -available
            i = v.bit_length()-1
            yield from extend(available-v, used, banned)
            yield from extend((available-v) & ~graph[i], used | v, banned | graph[i])
            return
        forced = marked & ~banned
        col = used | forced
        if col.bit_count() > width:
            return
        hit = col | banned
        for j in _bits(forced):
            hit |= graph[j]
        if hit == all_rows:
            yield col

    yield from extend(core, 0, 0)


def _witness(graph, edges, keep, floor, column=None):
    """Seek a half with the pivot and optionally one owner. Recount on success."""
    n = len(graph)
    extra = column is not None
    c = column or 0
    if not 0 <= keep <= n:
        return None
    deg = [row.bit_count() + ((c >> i) & 1) for i, row in enumerate(graph)]
    order = sorted(range(n), key=deg.__getitem__, reverse=True)
    prefix = [0]
    for v in order:
        prefix.append(prefix[-1]+deg[v])

    def delete(at, left, removed, cost):
        if not left:
            return removed if cost < floor else None
        for j in range(at, n-left+1):
            if cost-(prefix[j+left]-prefix[j]) >= floor:
                break
            v = order[j]
            value = cost-deg[v]+(graph[v] & removed).bit_count()
            result = delete(j+1, left-1, removed | (1 << v), value)
            if result is not None:
                return result
        return None

    lost = delete(0, n-keep, 0, edges+int(extra)+c.bit_count())
    if lost is None:
        return None
    chosen = ((1 << n)-1) ^ lost
    actual = sum((graph[i] & chosen).bit_count() for i in _bits(chosen))//2
    actual += int(extra)+(c & chosen).bit_count()
    if actual >= floor or chosen.bit_count() != keep:
        raise ArithmeticError("witness recount failed")
    return dict(pivot=True, owner=extra, residual=list(_bits(chosen)), edges=actual)


def residual_cover(vertices, degree, edges, marked, floor=None, maximize_outside=False):
    """The pivot and the marked neighbor both have the given maximum degree.

    Marked lists the neighbor's support in the residual. Setting maximize_outside
    assumes this neighbor maximizes the edge count outside both neighborhoods
    among full neighbors of this fixed pivot. Columns may be repeated.
    """
    n, d = vertices, degree
    if (type(n) is not int or type(d) is not int or n < 4 or n % 2 or not 1 <= d < n//2
            or n-1-d > 17 or type(maximize_outside) is not bool):
        raise ValueError("expected an even order, degree below half and at most 17 residual vertices")
    b = n*n//50+1 if floor is None else floor
    t = n-1-d
    if type(b) is not int or b < 0:
        raise ValueError("the floor must be a nonnegative integer")
    if (type(marked) is not list or len(marked) != d-1
            or any(type(i) is not int or not 0 <= i < t for i in marked)
            or len(set(marked)) != len(marked)):
        raise ValueError("marked must list d-1 distinct residual labels")
    graph = [sum(1 << j for j in row) for row in _adjacency(t, edges)]
    known = sum(1 << j for j in marked)
    if any(graph[j] & known for j in marked):
        raise ValueError("marked support must be independent")
    e = len(edges)
    outside = e-sum(graph[i].bit_count() for i in marked)
    result = dict(residual_edges=e, outside_edges=outside, floor=b,
                  maximize_outside=maximize_outside, considered=0, columns=[],
                  forced=[], obstruction=None, scope="Necessary conditions for this marked residual "
                  "in a saturated triangle-free graph. Retention does not imply an extension.")

    def exclude(reason, **evidence):
        return dict(result, status="excluded", obstruction=dict(reason=reason, **evidence))

    for i, row in enumerate(graph):
        if row.bit_count() >= d:
            return exclude("no degree capacity for a shared neighbor with the pivot", vertex=i)
        if not (known >> i & 1 or row & known):
            return exclude("marked support fails to dominate", vertex=i)
    for owner in (None, known):
        w = _witness(graph, e, n//2-1-int(owner is not None), b, owner)
        if w is not None:
            return exclude("sparse half using the pivot", witness=w)

    # Unmet requirements consist of core vertices and nonedges with no
    # residual common neighbor and no marked owner covering both endpoints.
    pairs = [(1 << i) for i in range(t) if not known >> i & 1]
    pairs += [(1 << i) | (1 << j) for i, j in combinations(range(t), 2)
              if not (graph[i] >> j & 1 or graph[i] & graph[j]
                      or (known >> i & known >> j & 1))]
    rejected = {}
    for col in _maximal(graph, known, d-1):
        result["considered"] += 1
        # Take x, y, this owner and the entire core when they form a half.
        if t-len(marked)+3 == n//2:
            cost = outside+2+(col & ~known).bit_count()
            if cost < b:
                rejected[col] = dict(witness=dict(pivot=True, marked_owner=True, owner=True,
                                      residual=[i for i in range(t) if i not in marked], edges=cost))
                continue
        if maximize_outside and col.bit_count() == d-1:
            other = e-sum(graph[i].bit_count() for i in _bits(col))
            if other > outside:
                rejected[col] = dict(outside_edges=other)
                continue
        witness = _witness(graph, e, n//2-2, b, col)
        if witness is not None:
            rejected[col] = dict(witness=witness)
        else:
            result["columns"].append(col)
    result["columns"].sort()
    forced = set()
    for pair in pairs:
        choices = [c for c in result["columns"] if c & pair == pair]
        if not choices:
            return exclude("uncovered requirement", required=list(_bits(pair)),
                           rejected=[dict(mask=c, **rejected[c]) for c in sorted(rejected)
                                     if c & pair == pair])
        if len(choices) == 1:
            forced.add(choices[0])
    result["forced"] = sorted(forced)
    if len(forced) > d-1:
        return exclude("too many compulsory columns")
    for i, row in enumerate(graph):
        load = int(known >> i & 1) + sum(c >> i & 1 for c in forced)
        if load+row.bit_count() > d:
            return exclude("compulsory columns exceed degree capacity", vertex=i, load=load)
    if n == 26 and d == 8 and b >= 14:
        # PR 82 gives W >= 51 for the eight columns, including the marked one.
        bound = 7+sum(c.bit_count() for c in forced)+(7-len(forced))*7
        if bound < 51:
            return exclude("insufficient total column size", upper_bound=bound, minimum=51)
    return dict(result, status="retained")
