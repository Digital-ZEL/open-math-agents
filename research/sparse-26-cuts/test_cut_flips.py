from itertools import combinations
from pathlib import Path
import sys
import unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from cut_flips import cut_flips


def subsets(points):
    for size in range(len(points) + 1):
        for part in combinations(points, size):
            yield set(part)


class CutFlips(unittest.TestCase):
    def test_all_small_graphs_and_cuts(self):
        n = 5
        pairs = list(combinations(range(n), 2))
        admissible = 0
        for graph in subsets(pairs):
            if any(set(combinations(t, 2)) <= graph for t in combinations(range(n), 3)):
                continue
            admissible += 1
            edges = [list(e) for e in sorted(graph)]
            neighbors = [{j for j in range(n) if tuple(sorted((i, j))) in graph} for i in range(n)]

            def score(side):
                return sum((i in side) == (j in side) for i, j in graph), abs(n - 2 * len(side))

            for side in subsets(range(n)):
                best = score(side)
                for i in range(n):
                    across = {j for j in neighbors[i] if (i in side) != (j in side)}
                    for leaves in subsets(across):
                        best = min(best, score(side ^ ({i} | leaves)))
                r = cut_flips(n, edges, sorted(side))
                self.assertEqual(best, (r["new_loss"], r["new_imbalance"]))
                self.assertEqual(best, score(set(r["new_side"])))
                self.assertEqual(set(r["new_side"]), side ^ set(r["flipped"]))
                self.assertEqual(bool(r["flipped"]), best < score(side))
                if r["flipped"]:
                    c = r["center"]
                    self.assertEqual(c, r["flipped"][0])
                    for j in r["flipped"][1:]:
                        self.assertIn(j, neighbors[c])
                        self.assertNotEqual(j in side, c in side)
        self.assertEqual(admissible, 388)

    def test_large_star(self):
        r = cut_flips(101, [[0, i] for i in range(1, 101)], list(range(51)))
        self.assertEqual(r["new_loss"], 0)
        self.assertEqual(len(r["flipped"]), 51)

    def test_balance(self):
        r = cut_flips(4, [], [0])
        self.assertEqual((r["loss"], r["new_loss"], r["new_imbalance"]), (0, 0, 0))
        self.assertEqual(cut_flips(2, [[0, 1]], [0])["status"], "locally_optimal")

    def test_invalid(self):
        for bad in (True, 0, -1, 2.5):
            with self.assertRaises(ValueError):
                cut_flips(bad, [], [])
        for side in ([2, 2], [-1], [3], [False], (0,)):
            with self.assertRaises(ValueError):
                cut_flips(3, [], side)
        for bad in (
            [[0, 1], [1, 2], [0, 2]],
            [[0, 0]],
            [[3, 0]],
            [[1, 2], [2, 1]],
            [[False, 1]],
            [[0]],
            None,
        ):
            with self.assertRaises(ValueError):
                cut_flips(3, bad, [])


if __name__ == "__main__":
    unittest.main()
