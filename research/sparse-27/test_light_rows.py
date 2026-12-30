from itertools import combinations, product
import random
import unittest
from light_rows import assignments, capacities


class LightRows(unittest.TestCase):
    def test_deficits_by_product(self):
        """Compare recursion with all 3^7 labeled lists on several triangle-free graphs."""
        rng = random.Random(128)
        for n in (5, 6, 7):
            for _ in range(4):
                adj = [set() for _ in range(n)]
                pairs = list(combinations(range(n), 2))
                rng.shuffle(pairs)
                for i, j in pairs:
                    if not adj[i] & adj[j]:
                        adj[i].add(j)
                        adj[j].add(i)
                groups = list(combinations(range(n), 5))
                costs = [sum(len(adj[i].intersection(g)) for i in g)//2 for g in groups]
                if min(costs) < 1:
                    continue
                counts = [0]*(2*n+1)
                for labels in product(range(3), repeat=n):
                    if all(sum(labels[i] for i in g) < c for g, c in zip(groups, costs)):
                        counts[sum(labels)] += 1
                rules = list(capacities(adj))
                self.assertEqual([assignments(n, rules, v) for v in range(2*n+1)], counts)

    def test_sharp_examples(self):
        # Both K(3,3) with unit deficit everywhere and K(3,4) with
        # unit deficits on the three and two of the four attain l+D=12.
        for n in (6, 7):
            adj = [set(range(3, n)) if i < 3 else set(range(3)) for i in range(n)]
            rules = list(capacities(adj))
            self.assertGreater(assignments(n, rules, 12-n), 0)
            self.assertEqual(assignments(n, rules, 13-n), 0)
