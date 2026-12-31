"""Propagate prescribed internal degrees among vertices with known external contacts."""


def disjoint_degrees(supports, degrees):
    """Use only the supplied contacts and the triangle-free condition."""
    if (type(supports) is not list or type(degrees) is not list
            or not 1 <= len(supports) == len(degrees) <= 128
            or any(type(x) is not int or not 0 <= x < 1 << 128 for x in supports)
            or any(type(x) is not int or not 0 <= x < len(degrees) for x in degrees)):
        raise ValueError("need 1..128 nonnegative 128-bit masks and matching internal degrees in 0..n-1")
    n = len(supports)
    vertices = range(n)
    allowed = [{j for j in vertices if i != j and not supports[i] & supports[j]} for i in vertices]
    forced = [set() for _ in vertices]

    def report(issue=None, **details):
        return dict(status="excluded" if issue else "inconclusive", reason=issue,
                    witness=details, rounds=rounds,
                    forced=[sorted(v) for v in forced], possible=[sorted(v) for v in allowed],
                    scope="Exact degrees within the supplied rows of a triangle-free graph. "
                          "Masks are contacts with a separate set of owners. "
                          "Passing does not certify a graph.")

    rounds = 0
    if sum(degrees) % 2:
        return report("odd_degree_sum", total=sum(degrees))
    while True:
        rounds += 1
        for i in vertices:
            if len(allowed[i]) < degrees[i]:
                return report("available_degree", row=i, target=degrees[i], available=len(allowed[i]))
            if len(forced[i]) > degrees[i]:
                return report("forced_degree", row=i, target=degrees[i], mandatory=len(forced[i]))
        add = set()
        for i in vertices:
            if len(allowed[i]) == degrees[i]:
                for j in allowed[i] - forced[i]:
                    add.add((min(i, j), max(i, j)))
        for i, j in add:
            forced[i].add(j)
            forced[j].add(i)
        remove = []
        for i in vertices:
            for j in sorted(allowed[i]):
                if j <= i:
                    continue
                common = forced[i] & forced[j]
                if j in forced[i]:
                    if common:
                        return report("forced_triangle", triangle=sorted([i, j, min(common)]))
                elif common or len(forced[i]) == degrees[i] or len(forced[j]) == degrees[j]:
                    remove.append((i, j))
        if not add and not remove:
            return report()
        for i, j in remove:
            allowed[i].remove(j)
            allowed[j].remove(i)
