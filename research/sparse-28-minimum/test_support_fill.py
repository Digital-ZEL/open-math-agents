"""Check the cut solver against all labeled graphs of orders two through five."""

from collections import Counter
from itertools import combinations, product
from pathlib import Path
import sys, unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from support_fill import support_fill


def brute(n):
    edges = list(combinations(range(n), 2))
    counts = Counter()
    for m in range(1 << len(edges)):
        g = [set() for _ in range(n)]
        for i, (x, y) in enumerate(edges):
            if m >> i & 1:
                g[x].add(y)
                g[y].add(x)
        if not all((i in g[j]) == (not g[i] & g[j]) for i, j in edges):
            continue
        d = max(map(len, g))
        f = sum(len(row) < d for row in g)
        if not f or any(len(row) < d for row in g[f:]):
            continue
        q = tuple(d - len(row) for row in g[:f])
        cross = tuple(tuple(sorted(j for j in row if j < f)) for row in g[f:])
        counts[d, q, cross] += 1
    return counts


class Fill(unittest.TestCase):
    def test_small(self):
        for n in range(2, 6):
            found = brute(n)
            # Include impossible targets too. Enumerate all cuts for each
            # positive target signature occurring in a maximal graph.
            for d, q in sorted({(d, q) for d, q, _ in found}):
                f = len(q)
                options = [tuple(i for i in range(f) if m >> i & 1) for m in range(1 << f)]
                for rows in product(options, repeat=n - f):
                    result = support_fill(d, list(q), list(map(list, rows)), True)
                    self.assertEqual(result["count"], found[d, q, rows])
                    self.assertTrue(result["exhaustive"])
                    self.assertEqual(
                        result["status"], "completed" if found[d, q, rows] else "excluded"
                    )

    def test_degrees(self):
        self.assertEqual(support_fill(2, [1, 1], [[0, 1]], True)["edges"], [[0, 2], [1, 2]])
        self.assertEqual(support_fill(2, [1, 1], [[0]], True)["count"], 0)
        self.assertEqual(support_fill(2, [2, 1], [[1]], True)["count"], 0)

    def test_budget(self):
        result = support_fill(2, [1, 1], [[0, 1]], True, 0)
        self.assertEqual(result["status"], "inconclusive")
        self.assertIsNone(result["count"])
        self.assertFalse(result["exhaustive"])
        self.assertIsNone(result["edges"])
        result = support_fill(2, [1, 1], [[0, 1]])
        self.assertEqual(result["status"], "completed")
        self.assertIsNone(result["count"])

    def test_invalid(self):
        for change in (
            dict(degree=True),
            dict(degree=3),
            dict(deficits=[]),
            dict(deficits=[0, 1]),
            dict(deficits=[1, 3]),
            dict(deficits=[1, False]),
            dict(supports=[[0, 0]]),
            dict(supports=[[-1]]),
            dict(supports=[[2]]),
            dict(supports=[[True]]),
            dict(supports=[[]] * 63),
            dict(count_all=1),
            dict(max_nodes=-1),
            dict(max_nodes=True),
        ):
            job = dict(degree=2, deficits=[1, 1], supports=[[0, 1]])
            with self.assertRaises(ValueError):
                support_fill(**(job | change))


if __name__ == "__main__":
    unittest.main()
