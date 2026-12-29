"""Exact minimum and number of minimizing floor halves via one neighborhood."""
from itertools import combinations
from math import comb


def pivot_half(vertices, edges, pivot=None, max_subsets=1000000):
    """Count labeled optima. Each residual choice has two cheap completions."""
    n = vertices
    if type(n) is not int or n < 1 or type(edges) is not list:
        raise ValueError("positive vertex count and an edge list required")
    if pivot is not None and (type(pivot) is not int or not 0 <= pivot < n):
        raise ValueError("pivot must be a vertex")
    if max_subsets is not None and (type(max_subsets) is not int or max_subsets < 0):
        raise ValueError("max_subsets must be a nonnegative integer or null")
    adj = [0]*n
    for pair in edges:
        if type(pair) is not list or len(pair)!=2 or any(type(i) is not int or not 0<=i<n for i in pair):
            raise ValueError("expected pairs of vertices numbered from zero")
        i,j = pair
        if i == j or (adj[i] >> j) & 1:
            raise ValueError("loop or duplicate edge")
        if adj[i] & adj[j]:
            raise ValueError("triangle present")
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    if pivot is None:
        pivot = max(range(n),key=lambda i:adj[i].bit_count())
    around = [i for i in range(n) if adj[pivot] >> i & 1]
    free = [i for i in range(n) if i != pivot and not (adj[pivot] >> i & 1)]
    d,t,k = len(around),len(free),n//2
    sizes = range(max(0,k-d-1), min(k,t)+1)
    work = sum(comb(t,s) for s in sizes)
    meta = dict(pivot=pivot, degree=d, residual_order=t, residual_subsets=work,
                subset_size=k, limit=n*n//50, scope="one supplied triangle-free graph")
    if max_subsets is not None and work > max_subsets:
        return dict(**meta,status="inconclusive",reason="residual subset budget exceeded",
                    minimum_induced_edges=None,optimal_subsets=None,meets_bound=None)
    best, ways, visited = len(edges)+1,0,0
    for s in sizes:
        for chosen in combinations(free,s):
            visited += 1
            mask = cost = 0
            for i in chosen:
                cost += (adj[i]&mask).bit_count()
                mask |= 1<<i
            if cost > best:
                continue
            fees = sorted(((adj[i]&mask).bit_count(),i) for i in around)
            for take_v in (0,1):
                r = k-s-take_v
                if not 0 <= r <= d:
                    continue
                value = cost+take_v*r+sum(f for f,i in fees[:r])
                if value > best:
                    continue
                if r and r<d and fees[r-1][0] == fees[r][0]:
                    boundary = fees[r][0]
                    tied = sum(f==boundary for f,i in fees)
                    cheaper = sum(f<boundary for f,i in fees)
                    count = comb(tied,r-cheaper)
                else:
                    count = 1
                if value < best:
                    best,ways = value,0
                    example = sorted(list(chosen)+[i for f,i in fees[:r]]+([pivot] if take_v else []))
                ways += count
    selected = set(example)
    inside = [[x,y] for x,y in edges if x in selected and y in selected]
    if len(selected)!=k or len(inside)!=best or visited!=work or not 1<=ways<=comb(n,k):
        raise ArithmeticError("invalid pivot reconstruction")
    return dict(**meta,status="exact",minimum_induced_edges=best,optimal_subsets=ways,
                subset=example,induced_edges=inside,meets_bound=50*best<=n*n)
