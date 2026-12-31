from itertools import combinations, product
from pathlib import Path
import sys
import unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from disjoint_degrees import disjoint_degrees


class Degrees(unittest.TestCase):
    def test_star(self):
        x = disjoint_degrees([15]*3 + [240]*3 + [51]*3 + [204]*3 + [48, 200, 7], [4]*12 + [6, 5, 5])
        self.assertEqual(x["status"], "excluded")
        self.assertEqual(x["reason"], "forced_triangle")
        self.assertEqual(x["witness"]["triangle"], [12, 13, 14])

    def test_all_small_realizations(self):
        # Every triangle-free labeled graph on four rows with two external owners.
        pairs = list(combinations(range(4), 2))
        seen = 0
        for edge_bits in range(64):
            edges = [set() for _ in range(4)]
            for k, (i, j) in enumerate(pairs):
                if edge_bits >> k & 1:
                    edges[i].add(j)
                    edges[j].add(i)
            if any(edges[i] & edges[j] for i in range(4) for j in edges[i]):
                continue
            for masks in product(range(4), repeat=4):
                if any(masks[i] & masks[j] for i in range(4) for j in edges[i]):
                    continue
                seen += 1
                row = disjoint_degrees(list(masks), list(map(len, edges)))
                self.assertEqual(row["status"], "inconclusive")
                for i in range(4):
                    self.assertTrue(set(row["forced"][i]) <= edges[i] <= set(row["possible"][i]))
        self.assertGreater(seen, 1000)

    def test_controls(self):
        self.assertEqual(disjoint_degrees([1, 1], [1, 1])["reason"], "available_degree")
        self.assertEqual(disjoint_degrees([0, 0], [1, 0])["reason"], "odd_degree_sum")
        self.assertEqual(disjoint_degrees([0, 0, 0], [2, 0, 0])["reason"], "forced_degree")
        self.assertEqual(disjoint_degrees([1, 2, 4], [2, 1, 1])["status"], "inconclusive")

    def test_invalid(self):
        for masks, degrees in [([], []), ([1], [1]), ([False], [0]), ([0], [True]),
                               ([1], []), ([-1], [0]), ([1 << 128], [0]), ([0]*129, [0]*129)]:
            with self.assertRaises(ValueError):
                disjoint_degrees(masks, degrees)
