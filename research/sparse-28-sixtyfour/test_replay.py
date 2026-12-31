"""Check the complementary-class calculation by placing rows instead."""

from collections import Counter
from itertools import combinations, combinations_with_replacement
import unittest

from deficits import check_graph
from disjoint_degrees import disjoint_degrees
from marked import compare, parse, quotient, saved
from replay import brute_lists, name, lists, normalized
from star import audit


def assignments(pairs, low):
    k = len(pairs)
    # Place each set of four as an initial segment within each tied
    # block of the prior column histories. Then place the small rows.
    def place(i, masks, cols, loads):
        if i == k + len(low):
            if min(loads) == max(loads) == 7:
                yield masks
            return
        if i < k:
            n = 4
            a, b = pairs[i]
        else:
            n = low[i - k]
            a, b = 0, 1
        for subset in combinations(range(8), n):
            val = frozenset(subset)
            if any(cols[j - 1] == cols[j] and j in val and j - 1 not in val for j in range(1, 8)):
                continue
            if i < k and val in masks:
                continue
            heights = [x + (b if j in val else a) for j, x in enumerate(loads)]
            if max(heights) > 7 or (i >= k and min(heights) + len(low) + k - i - 1 < 7):
                continue
            extra = [frozenset(range(8)) - val] * a + [val] * b
            new = [c * 2 + (j in val) for j, c in enumerate(cols)]
            yield from place(i + 1, masks + extra, new, heights)

    yield from place(0, [], [0]*8, [0]*8)


def row_check(low):
    results = Counter()
    for k in (2, 3):
        for pairs in combinations_with_replacement(list(combinations_with_replacement([2, 3, 4], 2)), k):
            if sum(a+b for a, b in pairs) != 15-len(low):
                continue
            results["sizes"] += 1
            for supports in assignments(pairs, low):
                results["words"] += 1
                possible = [{j for j, t in enumerate(supports) if t.isdisjoint(s)} for s in supports]
                if any(len(opts) < 8-len(s) for s, opts in zip(supports, possible)):
                    continue
                results["degree"] += 1
                must = [set() for _ in supports]
                for i, s in enumerate(supports):
                    if len(possible[i]) == 8-len(s):
                        for j in possible[i]:
                            must[i].add(j)
                            must[j].add(i)
                if not any(must[i] & must[j] for i in range(15) for j in must[i]):
                    raise AssertionError(supports)
                trial = disjoint_degrees([sum(1 << j for j in s) for s in supports],
                                         [8-len(s) for s in supports])
                if trial["reason"] != "forced_triangle":
                    raise AssertionError(trial)
                results["forced_triangle"] += 1
    return dict(results)


class Replay(unittest.TestCase):
    def test_rows_against_columns(self):
        self.assertEqual(audit(), {"233": row_check((2, 3, 3)), "3333": row_check((3, 3, 3, 3))})

    def test_lists(self):
        for w in range(60, 64):
            self.assertEqual(sorted(name(*a) for a in lists(w)), brute_lists(w))

    def test_bad_columns(self):
        line = b" ".join([b"3002600000"] * 9)
        self.assertEqual(normalized(line), [line])
        for data in [line[:-1], line + b"\n" + line]:
            with self.assertRaises(ValueError):
                normalized(data)

    def test_small_control(self):
        # Artificial dense control outside the triangle-free hypotheses.
        with self.assertRaisesRegex(ValueError, "possible violation"):
            check_graph([127 ^ (1 << i) for i in range(7)], {"7": Counter()})

    def test_saved(self):
        self.assertEqual(sum(len(rows) for rows in saved().values()), 6 * 12172)

    def test_bad_mark(self):
        self.assertEqual(quotient(44, 10424520, 1590), 5213055)
        with self.assertRaises(ValueError):
            quotient(44, 9, 2)
        with self.assertRaises(ValueError):
            parse(b"C 1 0 0 0", 0, 2, b"C")
        with self.assertRaises(ValueError):
            compare(53, [(1, 0, 1)], [(1, 1, 1)], [(1, 1, 1)])
