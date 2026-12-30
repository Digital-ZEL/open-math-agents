import sys
from pathlib import Path
from itertools import combinations
import unittest

root = Path(__file__).resolve().parents[1]
if (root/"scripts").is_dir():
    sys.path.insert(0, str(root/"scripts"))
from half_certificate import half_certificate, lean_groups


class Certificate(unittest.TestCase):
    def test_reversed(self):
        job = dict(vertices=8, edges=[[2, 0], [1, 2], [3, 4]], subset=[7, 6, 0, 2])
        r = half_certificate(**job)
        self.assertEqual(int(r["graph_hex"], 16), (1 << 2)+(1 << 10)+(1 << 28))
        self.assertEqual(r["induced"], [[0, 2]])
        self.assertEqual(r["subset_hex"], "0xc5")
        self.assertEqual(r["status"], "source_generated")
        self.assertIn("by decide +kernel", r["lean"])
        self.assertIn("HasHalf 8", r["lean"])

    def test_orders_and_labels(self):
        for n in (1, 8, 13, 26, 27, 28, 127, 128):
            half = list(range(0, n-1, 2))
            edges = [[i, j] for i in range(n) for j in range(i) if (i^j) & 1]
            r = half_certificate(n, edges, half)
            g, h = int(r["graph_hex"], 16), int(r["subset_hex"], 16)
            self.assertEqual([i for i in range(n) if h >> i & 1], half)
            self.assertEqual({(j, i) for i, j in combinations(range(n), 2) if g >> (n*i+j) & 1},
                             set(map(tuple, edges)))
            self.assertEqual(r["edges"], 0)

    def test_groups(self):
        self.assertEqual(lean_groups(2, [(0, 1)]*65).count("theorem verified"), 3)
        for n, pairs, width in [(1, [], 1), (True, [(1, 0)], 1), (2, [(0, 1)], 0),
                                (2, [(0, "bad")], 1)]:
            with self.assertRaises(ValueError):
                lean_groups(n, pairs, width)

    def test_bad_input(self):
        for args in ((4, [[0, 1]], [1, 0]), (4, [], [True, 1]), (4, [], [0, 0]),
                     (4, [], [0, 4]), (4, [], [0]), (1, [], [0]), (129, [], []),
                     (4, [[1, 0], [0, 2], [1, 2]], [0, 3])):
            with self.assertRaises(ValueError):
                half_certificate(*args)
