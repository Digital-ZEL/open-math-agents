"""Recount the construction and test every prefix of the saved assignments."""

from collections import Counter
from itertools import combinations
from audit import audit, require, core, ROOT
import json
from cycle_half import cycle_half
from regular_columns import regular_columns


def survey():
    # Audit the marked edge directly, without calling either search program.
    groups = [
        (sum(1 << i for i in subset), 13 - size)
        for size in range(5, 11)
        for subset in combinations(range(10), size)
    ]
    marked = Counter()
    failures = []
    costs = Counter()
    tested = 0
    for idx, g, *rest in audit():
        edges = [[i, j] for i, j in combinations(range(28), 2) if g[i] >> j & 1]
        answer = cycle_half(28, edges)
        require(
            answer["guaranteed_family"] and answer["complete"] and answer["status"] == "witness",
            "construction",
        )
        require(answer["checked"] == 1276, "family size")
        costs[answer["edges"]] += 1
        best = 100
        for mask, take in groups:
            inside = sum((mask & g[i]).bit_count() for i in range(10) if mask >> i & 1) // 2
            for side in (10, 18):
                fees = sorted((mask & g[j]).bit_count() for j in range(side, side + 8))
                best = min(best, inside + sum(fees[:take]))
        marked[best] += 1
        if best > 15:
            failures.append(idx)
            example = json.loads((ROOT / "exception.json").read_text())
            require(example == dict(vertices=28, edges=edges, pivot=26), "exception graph")
            bad = []
            for vertex in range(28):
                available = [v for v in range(28) if vertex != v and not g[vertex] >> v & 1]

                def sparse(group):
                    return sum((g[i] >> j) & 1 for i, j in combinations(group, 2)) <= 15

                if not any(sparse(s) for s in combinations(available, 13)):
                    bad.append(vertex)
            require(bad == [26, 27], "exceptional vertices")
            for u in (26, 27):
                residual = [v for v in range(28) if v != u and not g[u] >> v & 1]

                def cost(group):
                    return sum((g[i] >> j) & 1 for i, j in combinations(group, 2))

                require(
                    len(residual) == 18 and min(map(cost, combinations(residual, 13))) == 16,
                    "direct census",
                )

                def cycles(v):
                    # Count cross edges directly between the two open neighborhoods.
                    return sum(
                        (g[i] & g[v]).bit_count() - 1 for i in range(28) if i != v and g[u] >> i & 1
                    )

                scores = sorted(cycles(v) for v in range(28) if g[u] >> v & 1)
                require(
                    cycles(53 - u) == 32 and scores == [25] * 4 + [26] * 2 + [32] * 3,
                    "exception scores",
                )
                rooted = cycle_half(28, edges, pivot=u)
                require(
                    rooted["four_cycles"] == 25 and rooted["status"] == "witness",
                    "rooted construction",
                )
        pairs = [[(m >> 10) & 255, (m >> 18) & 255] for m in g[:10]]
        for k in range(11):
            require(regular_columns(28, 9, core(idx), pairs[:k])["status"] == "retained", "prefix")
            tested += 1
    require(failures == [2675] and marked[16] == 1, "exception")
    print("Marked edge costs", sorted(marked.items()), "exceptional core", failures[0])
    print("All", tested, "prefixes retained. Construction costs", sorted(costs.items()))


if __name__ == "__main__":
    survey()
