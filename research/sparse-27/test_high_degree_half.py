from itertools import combinations
from pathlib import Path
import sys
import json
import unittest

root = Path(__file__).resolve().parents[1]
if (root/"scripts").is_dir():
    sys.path.insert(0, str(root/"scripts"))
from high_degree_half import high_degree_half


def example():
    f = Path(__file__).with_name("high.json")
    if not f.exists():
        f = root/"examples/erdos128-high.json"
    return json.loads(f.read_text())


class HighDegree(unittest.TestCase):
    def witness(self, n, edges, method=None):
        r = high_degree_half(n, edges)
        self.assertTrue(r["guaranteed"])
        self.assertEqual(r["status"], "witness")
        if method:
            self.assertEqual(r["method"], method)
        s = set(r["subset"])
        self.assertEqual(len(s), n//2)
        induced = [p for p in edges if set(p) <= s]
        self.assertEqual(r["induced"], induced)
        self.assertEqual(len(induced), r["edges"])
        self.assertLessEqual(50*len(induced), n*n)
        return r

    def test_branches(self):
        for n in (28, 29, 30, 37, 38, 39, 80, 511, 512):
            k = n//2
            for r, method in enumerate(["independent neighborhood", "one extra vertex",
                                        "independent residual", "independent low set",
                                        "independent low set"]):
                if k < 19 and r == 4:
                    continue
                self.witness(n, [[0, i] for i in range(1, k-r+1)], method)
            edges = [[0, i] for i in range(1, k-1)]+[[k, k+1]]
            self.witness(n, edges, "disjoint supports on an edge")

    def test_heavy_and_light(self):
        job = example()
        r = self.witness(28, job["edges"], "heavy residual and pivot")
        self.assertEqual(r["induced"], [[17, 23], [19, 24]])
        # The final five vertices have weight four and induce a five-cycle.
        edges = [p for p in job["edges"] if p[1] < 23]
        for i in range(5):
            edges += [[1+(4*i+j) % 11, 23+i] for j in range(4)]
        edges += [[23+i, 23+(i+1) % 5] for i in range(5)]
        self.witness(28, edges, "lighter vertices")

    def test_eight_lows(self):
        # A triangle-free eight-vertex circulant with no independent four-set.
        d = 15
        edges = [[0, j+1] for j in range(d)]
        for i in range(8):
            edges.extend([[16+i, 16+(i+1)%8], [16+i, 16+(i+4)%8]] if i < 4
                         else [[16+i, 16+(i+1)%8]])
        # Lows may also have weight below p. This forces the lighter branch.
        for i in range(14):
            edges.extend([[1+(i+j)%15, 24+i] for j in range(8)])
        self.witness(38, edges, "lighter vertices")
        for i in (0, 1, 2, 4, 5):
            offset = 7 if i in (1, 4) else 0
            edges.extend([[1+offset+j, 16+i] for j in range(7)])
        r = self.witness(38, edges, "heavy residual and pivot")
        self.assertEqual(r["edges"], 3)

    def test_ramsey_six(self):
        # All labeled triangle-free graphs on six low vertices. The pivot
        # has eleven neighbors and every assigned low has weight zero.
        pairs = list(combinations(range(6), 2))
        triples = [sum(1 << pairs.index(e) for e in combinations(t, 2))
                   for t in combinations(range(6), 3)]
        base = [[0, i] for i in range(1, 12)]
        count = 0
        for mask in range(1 << len(pairs)):
            if any(mask & x == x for x in triples):
                continue
            links = [[12+i, 12+j] for b, (i, j) in enumerate(pairs) if mask >> b & 1]
            self.witness(28, base+links, "independent low set")
            count += 1
        self.assertEqual(count, 5789)

    def test_four_heavy(self):
        # Five independent low vertices. Each of the 17 remaining rows
        # has weight eight. The chosen half uses one low vertex.
        edges = [[0, i] for i in range(1, 16)]
        for i in range(17):
            edges.extend([[1+(i+j)%15, 16+i] for j in range(8)])
        for i in range(5):
            edges.extend([[1+(3*i+j)%15, 33+i] for j in range(7)])
        self.witness(38, edges, "heavy residual and pivot")

    def test_scope(self):
        self.assertEqual(high_degree_half(28, [])["status"], "inconclusive")
        for args in ((1, []), (True, []), (28, [[1, 2], [2, 1]]),
                     (28, [[1, 2], [1, 3], [2, 3]]), (28, [[0, 28]])):
            with self.assertRaises(ValueError):
                high_degree_half(*args)
