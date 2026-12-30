"""Independent local search, using immutable pending lists and direct simple paths."""
from itertools import product
from collections import Counter


def cycle(matching, start, goal):
    # Ignore the older portion beyond the last attachment (a bridge).
    last = max([0, start[0], goal[0]] +
               [j for (i, _), (j, _) in matching.items() if i <= 0])
    used = {start}

    def visit(p):
        i, x = p
        for q in ((i, (x+1) % 9), (i, (x-1) % 9), matching.get(p)):
            if q is None or q[0] > last or q in used:
                continue
            if q == goal:
                if len(used)+1 in (4, 8, 16, 32, 64, 128):
                    return True
            else:
                used.add(q)
                if visit(q):
                    return True
                used.remove(q)
        return False
    return visit(start)


def survives(mates, todo, oldest, fresh):
    counts[oldest] += 1
    if not todo:
        return True
    (i, x), *rest = todo
    u = i, x
    if u in mates:
        targets = [mates[u]]
    else:
        targets = [(j, y) for j in range(-fresh if i == 0 else 0, oldest+1)
                   if j != i for y in range(9) if (j, y) not in mates]
        if i == 0:
            targets.append((-fresh-1, 0))
    for v in targets:
        j, y = v
        if u not in mates and j >= -fresh and cycle(mates, u, v):
            continue
        extra = [(j, (y-1) % 9), (j, (y+1) % 9)] if j < 0 else []
        if survives({**mates, u:v, v:u}, extra + rest, oldest, max(fresh, -j)):
            return True
    return False


def costs(ds):
    s = {0}
    for d in ds:
        s = {x+y for x in s for y in (1+d, 10-d)}
    return s


if __name__ == '__main__':
    counts = Counter()
    assert cycle({(0,0):(1,0), (1,0):(0,0)}, (0,1), (1,1))
    assert not cycle({(0,0):(1,0), (1,0):(0,0)}, (0,1), (1,2))
    assert survives({(0,1):(1,0), (1,0):(0,1)}, [(0,3)], 1, 0)
    counts.clear()
    for h in range(5,12):
        for i in range(h+1):
            ds = [1]*h + [2]*i + [3]*(h-i)
            if h == 11:
                s = costs(ds)
                assert any(set(range(x,2*x+6)) <= s for x in s)
            else:
                for b,c in product(range(5),range(1,5)):
                    assert costs(ds+([b] if b else [])+[c]) & {16,32,64,128}
    for n in range(10):
        for w in product(*[(1,) if i%2 == 0 else (2,3) for i in range(n)]):
            mates = {}
            for i, d in enumerate(w):
                mates[i,d] = (i+1,0)
                mates[i+1,0] = (i,d)
            assert not survives(mates, [(0,p) for p in (7,4,8,3)], n, 0)
        print(n, 2**(n//2), counts[n], flush=True)
