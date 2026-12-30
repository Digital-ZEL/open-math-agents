from itertools import combinations
from pathlib import Path
import json
import random
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root / "scripts").is_dir():
    sys.path.insert(0, str(root / "scripts"))
from independent_half import independent_half, seed_bound


class Independent(unittest.TestCase):
    def check(self, n, edges, seed=None):
        r = independent_half(n, edges, seed)
        take = set(r["subset"])
        self.assertEqual(len(take), n//2)
        induced = [p for p in edges if set(p) <= take]
        self.assertEqual(induced, r["induced"])
        self.assertEqual(len(induced), r["edges"])
        if r["construction_bound"] is not None:
            self.assertLessEqual(len(induced), r["construction_bound"])
        self.assertEqual(r["status"] == "witness", 50*len(induced) <= n*n)
        return r

    def test_example(self):
        f = Path(__file__).with_name("independent.json")
        if not f.is_file():
            f = root / "examples/erdos128-independent.json"
        job = json.loads(f.read_text())
        r = self.check(job["vertices"], job["edges"], job["independent"])
        self.assertEqual((r["maximum_degree"], r["edges"], r["method"]), (10, 15, "owner column"))
        self.assertEqual(r["column"], [11, 18, 19])

    def test_sharp_five_cycle(self):
        for m in (2, 4, 10, 20, 50):
            edges = [[i, j] for i, j in combinations(range(5*m), 2)
                     if (j//m-i//m) in (1, 4)]
            r = self.check(5*m, edges)
            self.assertEqual(50*r["edges"], 25*m*m)
            self.assertTrue(r["guaranteed"])

    def test_two_seeds(self):
        edges = [[(j+i)%11, j+11] for j in range(11) for i in range(6)]
        # A six-cycle on the other six vertices.
        edges += [[22+i, 22+(i+1)%6] for i in range(6)]
        r = self.check(28, edges, list(range(11)))
        self.assertEqual(r["method"], "two independent sets")
        self.assertTrue(all(cost <= 5 for _, _, cost in r["trace"]))

    def test_low_and_fill(self):
        r = self.check(28, [], list(range(11)))
        self.assertEqual(r["method"], "large deficits")
        # The seven low rows below have weight four. Two credits
        # pay for adding the third row outside the first column.
        rows = [[i, 5+i] for i in range(5)]
        r = self.check(14, rows, list(range(5)))
        self.assertEqual(r["method"], "large deficits")
        seed = list(range(11))
        edges = [[(5*i+j)%11, 11+i] for i in range(10) for j in range(6)]
        edges += [[(4*i+j+1)%11, 21+i] for i in range(7) for j in range(4)]
        r = self.check(28, edges, seed)
        self.assertEqual((r["method"], r["added"]), ("owner column", [21]))
        self.assertEqual((r["credit"], r["charge"]), (2, 2))

    def test_small_graphs(self):
        # Every triangle-free graph on six labeled vertices. Give each a
        # maximum independent set by direct subset enumeration.
        pairs = list(combinations(range(6), 2))
        groups = [list(s) for j in range(6, -1, -1) for s in combinations(range(6), j)]
        count = 0
        def visit(j, adj, edges):
            nonlocal count
            if j == len(pairs):
                seed = next(s for s in groups if not any(adj[i].intersection(s) for i in s))
                self.check(6, edges, seed)
                count += 1
                return
            visit(j+1, adj, edges)
            a, b = pairs[j]
            if not adj[a] & adj[b]:
                adj[a].add(b)
                adj[b].add(a)
                visit(j+1, adj, edges+[[a, b]])
                adj[a].remove(b)
                adj[b].remove(a)
        visit(0, [set() for _ in range(6)], [])
        self.assertEqual(count, 5789)

    def test_seeded_graphs(self):
        rng = random.Random(128)
        for n in range(8, 70):
            for a in range(max(1, 2*n//5-2), n//2+1):
                # Random triangle-free extension of the first a independent vertices.
                pairs = [(i, j) for i, j in combinations(range(n), 2) if j >= a]
                rng.shuffle(pairs)
                adj, edges = [set() for _ in range(n)], []
                for i, j in pairs:
                    if not adj[i] & adj[j]:
                        adj[i].add(j)
                        adj[j].add(i)
                        edges.append([i, j])
                r = self.check(n, edges, list(range(a)))
                if seed_bound(n, a) is not None:
                    self.assertLessEqual(r["edges"], seed_bound(n, a))

    def test_boundaries(self):
        for n in (1, 2, 7, 40, 511, 512):
            r = self.check(n, [], list(range(n//2)))
            self.assertEqual(r["edges"], 0)
        for args in ((0, []), (513, []), (True, []), (8, [], [1, 1]), (8, [], [False]),
                     (8, [[2, 3]], [2, 3]), (8, [], [-1]), (8, [[0, 1], [1, 2], [2, 0]])):
            with self.assertRaises(ValueError):
                independent_half(*args)
        for bad in [(1, 2), (0, 0), (18, -1), (4, True)]:
            with self.assertRaises(ValueError):
                seed_bound(*bad)
