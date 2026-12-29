"""Sparse line sums and incidence lower bound."""
def lower(N, t):
    # At most one empty line. An all-positive interval excludes it.
    if t <= 0:
        return N // 2
    R = max(0, (2*N + 1 - 2*t) // 3)
    exceptional = int(N % 2 == 1 and 4*t == N + 29)
    return max((N+1)//2 + exceptional, (5*N - R + 8)//9)


def indices(n, p):
    if type(p) is not int or not 0 <= p < n**3:
        raise ValueError("invalid position")
    x, yz = divmod(p, n*n)
    y, z = divmod(yz, n)
    return yz, n*n + x*n + z, 2*n*n + x*n + y


def sums(n, row, affine=False):
    used = set()
    totals = [0] * (3*n*n)
    slopes = [0] * len(totals)
    for item in row:
        if affine:
            p, value, slope = item
            if type(slope) is not int or slope not in (0, 1) or value <= 0:
                raise ValueError("invalid affine entry")
        else:
            p, value = item
            slope = 0
        if type(value) is not int or not value or p in used:
            raise ValueError("invalid or repeated nonzero entry")
        used.add(p)
        for i in indices(n, p):
            totals[i] += value
            slopes[i] += slope
    if affine and set(slopes) != {1}:
        raise ValueError("tail line with slope other than one")
    return sorted(totals)
