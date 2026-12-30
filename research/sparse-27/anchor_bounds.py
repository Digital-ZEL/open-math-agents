"""Screen a ten-vertex core of a minimizing degree-eight pivot at order 26."""
from edge_anchors import _adjacency


def anchor_bounds(core_edges):
    """Replay the historical bound before the paired search. Assume x minimizes the residual among full vertices, and choose a full neighbor
    y maximizing the number of edges outside the two neighborhoods. The remaining
    graph there is the supplied core. Both sides have size seven.
    """
    adj = _adjacency(10, core_edges)
    graph = [sum(1 << j for j in row) for row in adj]
    e = len(core_edges)
    out = dict(core_edges=e, residuals=[], obstruction=None,
               scope="Historical relaxation before the paired search closed order 26. Necessary for a nonregular saturated order-26 obstruction of degree eight "
                     "with the specified minimizing pivot and maximizing full neighbor.")
    if e >= 12:
        return dict(out, status="excluded", obstruction=dict(
            reason="the only remaining minimum is 39 and the maximizing core has at most 11 edges",
            core_edges=e, maximum=11))
    all_rows = 1023
    floors = [0]*12+[14, 17, 20, 25, 30, 34]
    low, cap, cost = [0]*1024, [0]*1024, [0]*1024
    for mask in range(1, 1024):
        rest = mask & (mask-1)
        i = (mask ^ rest).bit_length()-1
        cap[mask] = cap[rest]+8-len(adj[i])
        cost[mask] = cost[rest]+(graph[i] & rest).bit_count()
        s = mask.bit_count()
        bound = max(s, floors[7+s]-cost[mask])
        if s == 4:
            bound = max(bound, 9-cost[mask])
        if s >= 4:
            # Use both marked endpoints and the cheapest 11-s owners.
            k = 11-s
            need = max(0, 13-k-cost[mask])
            bound = max(bound, need+(7-k)*((need+k-1)//k))
        if s >= 5:
            # Keep the 12-s cheapest of seven owners, and their nonneighbor pivot.
            k = 12-s
            need = max(0, 14-cost[mask])
            bound = max(bound, need+(7-k)*((need+k-1)//k))
        if s > 1:
            # Every row is counted s-1 times upon deleting one row.
            deleted = sum(low[mask ^ (1 << j)] for j in range(10) if mask >> j & 1)
            bound = max(bound, (deleted+s-2)//(s-1))
            # One member of each unordered split contains the least bit.
            part = rest
            while part:
                bound = max(bound, low[part]+low[mask ^ part])
                part = (part-1) & rest
        low[mask] = bound
        if 2*bound > cap[mask]:
            return dict(out, status="excluded", obstruction=dict(
                rows=[j for j in range(10) if mask >> j & 1],
                per_side=bound, capacity=cap[mask]))
    candidates = [m for m in (39,) if m-e >= low[all_rows] and m-e <= 31]
    return dict(out, status="retained" if candidates else "excluded", residuals=candidates,
                minimum_incidence=low[all_rows], maximum_incidence=31)
