"""Second small-cover check by forward expansion of reachable pair masks."""
from itertools import combinations, combinations_with_replacement
from collections import Counter
import unittest

from cut_screen import audit


def reachable(q, b, t):
    f = len(q)
    pairs = list(combinations(range(f), 2))
    selections = 0
    for edges in combinations(pairs, b):
        adjacent = lambda i, j: (min(i, j), max(i, j)) in edges
        common = lambda i, j: any(adjacent(i, k) and adjacent(j, k) for k in range(f))
        if any(common(i, j) for i, j in edges):
            continue
        missing = frozenset((i, j) for i, j in pairs if not adjacent(i, j) and not common(i, j))
        contacts = Counter(i for pair in edges for i in pair)
        singles = [i for i, x in enumerate(q) if x == 1]
        extra = 10*f - 36 - 2*b
        budget = extra
        if t == 2:
            budget = 2*extra - sum(8-contacts[i] for i in singles)
            if any(8-contacts[i] > budget + sum(8-contacts[j] for j in singles
                   if i != j and not adjacent(i, j)) for i in singles):
                continue
        if budget < 0:
            continue
        best = {frozenset(): 0}
        for n in range(2, f+1):
            for points in combinations(range(f), n):
                if sum(q[i] for i in points) > 5:
                    continue
                used = set(combinations(points, 2))
                if used.intersection(edges):
                    continue
                price = n-1 if t == 1 else sum(1+(q[i] > 1) for i in points)-2
                for before, score in list(best.items()):
                    after = before | (missing & used)
                    if score+price <= budget and best.get(after, budget+1) > score+price:
                        best[after] = score+price
        selections += missing in best
    return selections


class CutScreen(unittest.TestCase):
    def test_cover(self):
        report = audit()
        expected = [(4, t, b) for t in (1, 2) for b in range(3)] + [(5, 2, b) for b in range(7)]
        self.assertEqual(len(report), len(expected))
        for f, t, b in expected:
            case = report[f"{f}/{t}/{b}"]
            for q in combinations_with_replacement(range(1, 6), f):
                if sum(q) == 8:
                    self.assertEqual(case["".join(map(str, q))][2], reachable(q, b, t))
            expected_count = {0: 1, 1: 10, 3: 2}.get(b, 0) if f == 5 else 0
            self.assertEqual(sum(row[2] for row in case.values()), expected_count)
            self.assertTrue(all(q == "11222" for q, row in case.items() if row[2]))

    def test_large_cuts(self):
        for f, max_edges in [(6, 6), (7, 9), (8, 12)]:
            for b in range(max_edges+1, f*f//4 + 1):
                for j in range(2*f-8, f+1):
                    self.assertGreater(8*j - min(2*b, b+j*j//4), 2*(10*f-36-2*b))
