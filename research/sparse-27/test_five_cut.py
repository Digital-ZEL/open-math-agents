from pathlib import Path
from itertools import combinations
import random
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root/"scripts").is_dir():
    sys.path.insert(0, str(root/"scripts"))
from five_cut import five_cut


def square():
    # Seven neighbors of 0, represented by 1..7. Twenty pair-vertices
    # subdivide the edges of K7 except the edge 12.
    pairs = list(combinations(range(1, 8), 2))[1:]
    edges = [[0, v] for v in range(1, 8)]+[[i, u] for i, pair in enumerate(pairs, 8) for u in pair]
    # Give vertex 8 five more neighbors, realizing the upper bound of 23.
    return edges+[[8, i] for i, pair in enumerate(pairs, 8) if set(pair).isdisjoint(pairs[0])][:5]


class FiveCut(unittest.TestCase):
    def check_cut(self, edges, method=None):
        r = five_cut(28, edges)
        self.assertEqual(r["status"], "cut")
        if method:
            self.assertEqual(r["method"], method)
        a, b = map(set, r["block"])
        self.assertEqual(len(a | b), 5)
        self.assertFalse(a & b)
        self.assertFalse(any(set(edge) <= side for side in (a, b) for edge in edges))
        self.assertEqual(sum(len(set(edge) & (a | b)) == 1 for edge in edges), r["boundary"])
        self.assertLessEqual(r["boundary"], 23)
        side = set(r["side"])
        self.assertEqual(r["loss"], sum((i in side) == (j in side) for i, j in edges))
        self.assertLessEqual(r["loss"], 30)
        self.assertEqual(sum(r["orientation_losses"]), 2*r["residual_loss"]+r["boundary"])
        return r

    def test_shapes(self):
        self.check_cut([], "independent")
        self.check_cut([[0, i] for i in range(1, 8)], "star")
        self.check_cut([[i, j] for i in range(7) for j in range(7, 14)], "complete bipartite")
        r = self.check_cut(square(), "extended square")
        self.assertEqual(r["boundary"], 23)

    def test_insertions(self):
        rng = random.Random(28)
        pairs = list(combinations(range(28), 2))
        for _ in range(120):
            rng.shuffle(pairs)
            adj = [set() for _ in range(28)]
            edges = []
            for i, j in pairs:
                if len(adj[i]) < 7 and len(adj[j]) < 7 and not adj[i] & adj[j]:
                    edges.append([i, j])
                    adj[i].add(j)
                    adj[j].add(i)
            self.check_cut(edges)

    def test_budget_and_input(self):
        r = self.check_cut(square())
        self.assertEqual(five_cut(28, square(), r["nodes"]), r)
        self.assertEqual(five_cut(28, square(), r["nodes"]-1)["status"], "inconclusive")
        for args in [(27, []), (28, [[0, j] for j in range(1, 9)]), (28, [], -1),
                     (28, [], False), (28, [[0, 1], [1, 2], [0, 2]])]:
            with self.assertRaises(ValueError):
                five_cut(*args)
