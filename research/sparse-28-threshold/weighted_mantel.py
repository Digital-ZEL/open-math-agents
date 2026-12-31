"""Exact maximum of a nonnegative weighted degree sum on triangle-free graphs."""

def weighted_mantel(weights, required=None):
    """Return a maximizing complete bipartite graph, with labels in input order.

    The objective is sum_i weights[i] * degree(i). The optional required
    value is a lower bound. A feasible extremum need not satisfy other
    constraints on the graph.
    """
    if (type(weights) is not list or not weights
            or any(type(w) is not int or w < 0 for w in weights)):
        raise ValueError("expected a nonempty list of nonnegative integer weights")
    if required is not None and (type(required) is not int or required < 0):
        raise ValueError("expected a nonnegative integer lower bound")
    n = len(weights)
    order = sorted(range(n), key=lambda i: (-weights[i], i))
    total = sum(weights)
    prefix = 0
    maximum, size = 0, 0
    # The smaller side can be assigned the largest weights.
    for k in range(1, n // 2 + 1):
        prefix += weights[order[k-1]]
        value = (n-k)*prefix + k*(total-prefix)
        if value > maximum:
            maximum, size = value, k
    small, large = sorted(order[:size]), sorted(order[size:])
    if len(large)*sum(weights[i] for i in small) + len(small)*sum(weights[i] for i in large) != maximum:
        raise ArithmeticError("partition does not attain the maximum")
    return dict(
        maximum=maximum,
        parts=[small, large],
        edges=size*(n-size),
        required=required,
        status=("exact" if required is None else
                "excluded" if required > maximum else "attainable"),
        scope="All simple triangle-free graphs on the supplied labels. "
              "No other degree, edge or neighborhood restrictions imposed.",
    )
