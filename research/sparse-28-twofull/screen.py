from functools import lru_cache
from itertools import combinations_with_replacement as multi
from collections import Counter
from weights import name


def possible(key):
    value=[int(x)for x in key if x!='+']
    value.extend([4]*(18-len(value)))
    counts=Counter(value)
    weights=sorted(counts)
    bank={7:[],8:[]}
    for size in (7,8):
        for v in multi(weights,size):
            c=Counter(v)
            if c-counts:continue
            if any(sum(v[:j])<m for j,m in [(3,6),(4,11),(5,16),(6,22)]):continue
            # For each size, minimum possible largest overlap is the balanced one.
            total=sum(v)-size
            h=(total+7)//8
            if size==7 and total-h<16:continue
            if size==8 and (total-h-(v[-1]-2)<16 or total-h-(total-h+6)//7<16):continue
            bank[size].append(tuple(c[w] for w in weights))
    quota=tuple(counts[w]*w for w in weights)
    @lru_cache(None)
    def visit(left,need):
        if not left:return not any(need)
        if any(n>left*counts[w] for n,w in zip(need,weights)):return False
        if not bank[7]:return False
        if any(n<left*min(x)or n>left*max(x)for n,x in zip(need,zip(*bank[7]))):return False
        j=next(i for i,n in enumerate(need) if n)
        for col in bank[7]:
            if col[j] and all(a>=b for a,b in zip(need,col))and visit(left-1,tuple(a-b for a,b in zip(need,col))):return True
        return False
    result=any(visit(8,tuple(x-y for x,y in zip(quota,c)))for c in bank[8])
    visit.cache_clear()
    return int(result)


def brute_lists(total):
    """An independent enumeration by a nondecreasing row word."""

    def rec(start, need, deficit, left, prefix):
        if need < left * start or need > 9 * left or deficit > 12:
            return
        if not left:
            if sum(prefix[:5]) >= 10:
                yield name([i for i in prefix if i < 4], [i for i in prefix if i > 4])
            return
        for v in range(start, min(9, need // left) + 1):
            yield from rec(v, need - v, deficit + max(0, 4 - v), left - 1, prefix + [v])

    return sorted(rec(1, total, 0, 18, []))


def required(light, p):
    """A lower bound on edges induced by the other rows."""
    k = len(light)
    if k <= 5:
        return {3: 22, 4: 19, 5: 16}[k]
    h = 9 * k - sum(light) - 2 * p
    numerator = (k - 5) * (k - 1) * h + (k - 5) * (k - 6) * p
    return 16 - numerator // (k * (k - 1))
