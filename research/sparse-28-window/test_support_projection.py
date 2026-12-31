import json
import sys
import unittest
from itertools import combinations, combinations_with_replacement
from pathlib import Path

here = Path(__file__).resolve().parent
scripts = here.parent / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from support_projection import support_projection, _limits
from edge_anchors import split_edge


def example(stem):
    path = (
        here.parent / ("examples/erdos128-" + stem + ".json")
        if scripts.is_dir()
        else here / (stem + ".json")
    )
    return json.loads(path.read_text())


class Projection(unittest.TestCase):
    def test_capacity(self):
        job = example("projection")
        r = support_projection(**job)
        self.assertEqual((r["status"], r["reason"], r["side"]), ("excluded", "projected_total", 1))
        self.assertEqual(r["required_per_side"], 29)
        self.assertEqual([s["maximum"] for s in r["sides"]], [35, 28])
        self.assertEqual([s["rejected_by_fees"] for s in r["sides"]], [74, 155])
        self.assertEqual(support_projection(**job, floor=0)["status"], "retained")

    def test_exception_prefixes(self):
        split, _ = split_edge(**example("eight"), anchors=[26, 27])
        loads = [[x.bit_count(), y.bit_count()] for x, y in split["rows"]]
        for i in range(13):
            r = support_projection(28, 8, split["core_edges"], loads, split["rows"][:i])
            self.assertEqual(r["status"], "retained")
            if i == 12:
                for side in r["sides"]:
                    self.assertEqual(side["maximum"], 29)
                    self.assertTrue(all(col["count"] == 1 for col in side["columns"]))

    def test_arithmetic(self):
        # All sorted width-seven fee lists with fees up to twelve.
        cases = 0
        for s in range(7, 13):
            k = 13 - s
            for fees in combinations_with_replacement(range(s + 1), 7):
                t = min(16, sum(fees[:k]))
                self.assertLessEqual(fees[-1], sum(fees) - t - (6 - k) * ((t + k - 1) // k))
                cases += 1
        self.assertEqual(cases, 122967)

    def test_direct(self):
        # Compare the subset transforms with checking every intersection.
        for z, width in [(3, 2), (5, 4), (7, 4)]:
            costs = [sum(1 for i in range(z - 1) if u >> i & 3 == 3) for u in range(1 << z)]
            for loads in ([1] * z, [1 + i % width for i in range(z)], [width] * z):
                for floor in range(9):
                    h = (2 * width + 2 + z) // 2
                    invalid, failure = _limits(z, width, h, floor, costs, loads)
                    bad = set()
                    impossible = False
                    for u, c in enumerate(costs):
                        k = h - 1 - u.bit_count()
                        if not 0 <= k <= width:
                            continue
                        total = sum(a for i, a in enumerate(loads) if u >> i & 1)
                        q, r = divmod(total, width)
                        fees = [q] * (width - r) + [q + 1] * r
                        impossible |= c + sum(fees[:k]) < floor
                        if not 0 < k < width:
                            continue
                        for v in range(1 << z):
                            if v.bit_count() > width:
                                continue
                            q, r = divmod(total - (u & v).bit_count(), width - 1)
                            other = [q] * (width - 1 - r) + [q + 1] * r
                            if c + sum(other[:k]) < floor:
                                bad.add(v)
                    self.assertEqual(bool(failure), impossible)
                    if not impossible:
                        self.assertEqual(
                            {u for u, b in enumerate(invalid) if b and u.bit_count() <= width}, bad
                        )

    def test_small(self):
        for n, d, edges in [
            (5, 2, [[i, (i + 1) % 5] for i in range(5)]),
            (6, 3, [[i, j] for i in range(3) for j in range(3, 6)]),
            (
                10,
                3,
                [[i, (i + 1) % 5] for i in range(5)]
                + [[i + 5, 5 + (i + 2) % 5] for i in range(5)]
                + [[i, i + 5] for i in range(5)],
            ),
        ]:
            for u, v in edges:
                data, _ = split_edge(n, edges, [u, v])
                loads = [[a.bit_count(), b.bit_count()] for a, b in data["rows"]]
                minima = []
                for x in (u, v):
                    outside = (
                        set(range(n)) - {x} - {a if b == x else b for a, b in edges if x in (a, b)}
                    )
                    minima.append(
                        min(
                            sum(a in q and b in q for a, b in edges)
                            for q in combinations(outside, n // 2 - 1)
                        )
                    )
                for i in range(len(loads) + 1):
                    r = support_projection(
                        n, d, data["core_edges"], loads, data["rows"][:i], min(minima)
                    )
                    self.assertEqual(r["status"], "retained")

    def test_inputs(self):
        job = example("projection")
        for override in [
            dict(vertices=True),
            dict(degree=1),
            dict(floor=False),
            dict(loads=[]),
            dict(rows=[[1, 3]]),
            dict(core_edges=[[1, 1]]),
            dict(loads=[[1, False]] * 12),
        ]:
            with self.assertRaises(ValueError):
                support_projection(**(job | override))
        self.assertEqual(support_projection(5, 2, [], [[1, 1]])["reason"], "cheapest_fees")
        self.assertEqual(support_projection(5, 2, [], [[0, 1]])["reason"], "row_degree")


if __name__ == "__main__":
    unittest.main()
