"""Check the graph bound against all labeled graphs through order five."""

from itertools import combinations, combinations_with_replacement
from pathlib import Path
import sys
import unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from weighted_mantel import weighted_mantel


def degrees(n):
    pairs = list(combinations(range(n), 2))
    for code in range(1 << len(pairs)):
        graph = [set() for _ in range(n)]
        for bit, (i, j) in enumerate(pairs):
            if (code >> bit) & 1:
                if graph[i] & graph[j]:
                    break
                graph[i].add(j)
                graph[j].add(i)
        else:
            yield tuple(map(len, graph))


class WeightedMantel(unittest.TestCase):
    def test_all_small(self):
        for n in range(1, 6):
            patterns = set(degrees(n))
            for weights in combinations_with_replacement(range(4), n):
                value = max(sum(w*d for w, d in zip(weights, row)) for row in patterns)
                self.assertEqual(value, weighted_mantel(list(weights))["maximum"])

    def test_example(self):
        weights = [1, 1, 1, 2, 3]
        got = weighted_mantel(weights, 22)
        self.assertEqual((got["maximum"], got["status"]), (21, "excluded"))
        self.assertEqual(got["parts"], [[3, 4], [0, 1, 2]])
        self.assertEqual(weighted_mantel(weights, 21)["status"], "attainable")
        self.assertEqual(weighted_mantel([3, 1, 2, 1, 1])["parts"], [[0, 2], [1, 3, 4]])

    def test_equal_and_skew(self):
        for n in range(1, 50):
            self.assertEqual(weighted_mantel([1]*n)["maximum"], 2*(n*n//4))
        self.assertEqual(weighted_mantel([1000, 0, 0, 0])["maximum"], 3000)
        self.assertEqual(weighted_mantel([0])["status"], "exact")

    def test_eight_deficits(self):
        counts = []
        for f in range(3, 9):
            for q in combinations_with_replacement((1, 2, 3), f):
                if sum(q) != 8:
                    continue
                weighted = weighted_mantel(list(q))["maximum"]
                excess = sum(w*(9-w) for w in q) - weighted - (28-f)
                counts.append(("".join(map(str, q)), weighted, excess))
        self.assertEqual(counts, [
            ("233",11,14), ("1133",16,12), ("1223",16,14), ("2222",16,16),
            ("11123",21,12), ("11222",20,15), ("111113",24,12),
            ("111122",24,14), ("1111112",28,13), ("11111111",32,12),
        ])

    def test_invalid(self):
        for val in [[], [True], [1, 0.5], [1, -1], None, "123", (3, 2)]:
            with self.assertRaises(ValueError):
                weighted_mantel(val)
        for threshold in [-1, 1.0, False]:
            with self.assertRaises(ValueError):
                weighted_mantel([1], threshold)
