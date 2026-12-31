"""Generate colored cores. Independently check them by counting fully labeled realizations."""

from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, permutations
from math import factorial, prod
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PERMS = list(permutations(range(5)))
PAIRS = list(combinations(range(5), 2))


def require(test, why):
    if not test:
        raise ValueError(why)


def decode(line):
    require(len(line) == 3 and line[0] == "D", "graph6")
    g = [0] * 5
    for k, (j, i) in enumerate((j, i) for i in range(5) for j in range(i)):
        if (ord(line[1 + k // 6]) - 63) >> (5 - k % 6) & 1:
            g[i] |= 1 << j
            g[j] |= 1 << i
    return tuple(g)


def generate():
    for code in (ROOT / "five.txt").read_text().splitlines():
        g = decode(code)
        c = sum(x.bit_count() for x in g) // 2
        if not c:
            continue
        masks = [u for u in range(32) if not any(u & g[i] for i in range(5) if u >> i & 1)]
        autos = [
            p for p in PERMS if all((g[i] >> j & 1) == (g[p[i]] >> p[j] & 1) for i, j in PAIRS)
        ]
        images = [
            {u: sum(1 << p[i] for i in range(5) if u >> i & 1) for u in masks} for p in autos[1:]
        ]
        for o in combinations_with_replacement(masks, 6):
            d = sum(x.bit_count() for x in o)
            if not 6 <= d <= 10 or c + d < 11:
                continue
            w = [sum(x >> i & 1 for x in o) for i in range(5)]
            if not min(w) or any(w[i] + g[i].bit_count() > 6 for i in range(5)):
                continue
            if any(tuple(sorted(r[x] for x in o)) < o for r in images):
                continue
            yield (" ".join(map(str, g + o)) + "\n").encode()


def labeled(g):
    # Add six distinct vertices. Group partial choices only by the five hit counts.
    choices = [
        t
        for n in range(6)
        for t in combinations(range(5), n)
        if not any(g[i] >> j & 1 for i, j in combinations(t, 2))
    ]
    state = {(0,) * 5: 1}
    for _ in range(6):
        nxt = defaultdict(int)
        for w, count in state.items():
            for t in choices:
                if sum(w) + len(t) > 10 or any(w[i] + g[i].bit_count() >= 6 for i in t):
                    continue
                nxt[tuple(v + int(i in t) for i, v in enumerate(w))] += count
        state = nxt
    c = sum(x.bit_count() for x in g) // 2
    return sum(
        count for w, count in state.items() if min(w) > 0 and sum(w) >= 6 and sum(w) + c >= 11
    )


def verify(lines):
    # Ignore the graph6 source. Generate every labeled five-vertex graph.
    valid = set()
    for bits in range(1, 1024):
        g = [0] * 5
        for k, (i, j) in enumerate(PAIRS):
            if bits >> k & 1:
                g[i] += 1 << j
                g[j] += 1 << i
        if not any(g[i] >> j & 1 and g[i] & g[j] for i, j in PAIRS):
            valid.add(tuple(g))
    by_graph = defaultdict(list)
    for line in lines:
        t = tuple(map(int, line.split()))
        require(len(t) == 11 and t[:5] in valid and all(0 <= v < 32 for v in t[5:]), "core syntax")
        by_graph[t[:5]].append(t[5:])
    total = 0
    for g, rows in sorted(by_graph.items()):
        orbit = set()
        autos = []
        for p in PERMS:
            table = [sum(1 << j for j, i in enumerate(p) if m >> i & 1) for m in range(32)]
            h = tuple(table[g[i]] for i in p)
            orbit.add(h)
            if h == g:
                autos.append(table)
        require(orbit <= valid, "repeated or invalid five-vertex representative")
        valid -= orbit
        count = 0
        seen = set()
        for o in rows:
            cols = [sum(1 << j for j, v in enumerate(o) if v >> i & 1) for i in range(5)]
            require(
                all(v and v.bit_count() + g[i].bit_count() <= 6 for i, v in enumerate(cols)),
                "coverage",
            )
            require(not any(g[i] >> j & 1 and cols[i] & cols[j] for i, j in PAIRS), "triangle")
            d = sum(v.bit_count() for v in cols)
            require(
                6 <= d <= 10 and 2 * d + sum(v.bit_count() for v in g) >= 22, "incidence bounds"
            )
            images = {tuple(sorted(f[x] for x in o)) for f in autos}
            require(seen.isdisjoint(images), "repeated colored orbit")
            seen.update(images)
            count += len(images) * (
                factorial(6) // prod(factorial(k) for k in Counter(o).values())
            )
        require(count == labeled(g), "missing colored orbit")
        total += count * len(orbit)
    require(not valid, "missing five-vertex graph")
    return total


if __name__ == "__main__":
    lines = list(generate())
    print(len(lines), verify(lines))
