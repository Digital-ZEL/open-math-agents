"""Additional necessary conditions on the order-28 cuts retained in PR 151."""
from functools import lru_cache

from neighbor_floors import neighbor_floors


@lru_cache(None)
def full_floor(p, t):
    if p < 14:
        return 0
    result = neighbor_floors(14, 16 + t, p)
    if result["status"] != "bounds":
        return p * p + 1
    return result["rows"][-1]["floor"]


def cut_reason(d, m, edges, f, b):
    """Internal screen on the earlier admissible rows. None means inconclusive."""
    p = 28 - f
    t = 14 * d - edges
    a = edges - (d * f - 2 * t - 2 * b) - b
    r = m - edges + d * d
    extra = 2 * t - f
    g = d - 7
    if a < full_floor(p, t):
        return "complement"
    limit = 2 * (d - r) + extra
    low = max(g, d - r, (2 * a + p - 1) // p)
    high = min(d - int(r > 0), p - 1, d - r + extra, a - full_floor(p - 1, t))
    for z in range(low, high + 1):
        cap = min(z, limit - z, a - z + 1 - full_floor(p - 2, t))
        n = p - 1 - z
        lower = max(z * g, 2 * a - z - n * z, a - n * n // 4)
        upper = min(a - full_floor(n, t), z * cap, 2 * a - z - n * g)
        if lower <= upper:
            break
    else:
        return "pivot"
    if d == 9 and edges == 122 and f == 8 and b < 3:
        return "eight"
    return None
