import unittest
from replay import audit, audit_one, edge_list, parse, check_block, ROOT
from codegree_half import codegree_half
from certify import generate
from collections import Counter


class Saved(unittest.TestCase):
    def test_records(self):
        stats = Counter()
        for c, i, t, h, g, (lo, hi, cost) in audit():
            self.assertLessEqual(cost, 14)
            result = codegree_half(28, edge_list(g))
            self.assertEqual(result["codegree"], c)
            self.assertEqual(result["status"], "witness")
            self.assertEqual(sum(1 << j for j in result["subset"]), h)
            stats[result["method"]] += 1
        self.assertEqual(stats, {"two_neighborhoods": 52, "maximum": 6})

    def test_bad_data(self):
        c, i, t, h, g, *_ = audit()[0]
        for case, graph, bits in [
            (c, g, 0),
            (c, g, h + (1 << 28)),
            (c, [0] + list(g[1:]), h),
            (2, g, h),
        ]:
            with self.assertRaises(ValueError):
                audit_one(case, graph, bits)
        with self.assertRaises(ValueError):
            generate([])
        self.assertEqual(generate(audit()).count("theorem checked"), 4)

    def test_shard(self):
        line = b"0 1 5 7 0 0\n"
        self.assertEqual(parse(line, 150, 1, 1, True), ([(1, 5, 7, 0, 0)], []))
        for data in [b"", line + line, b"R 0 1", b"1 0 0 0 0 0", b"0 1 5 7 1 0", b"0 1 5 7 0 1"]:
            with self.assertRaises(ValueError):
                parse(data, 0, 1, 1, True)
        with self.assertRaisesRegex(ValueError, "mismatch"):
            check_block(2, [b"K"], 0, [line, b"0 1 2 4 0 0 0"])

    def test_forced_local_is_not_general(self):
        results = Counter(
            codegree_half(28, edge_list(g), local_only=True)["status"]
            for _, _, _, _, g, _ in audit()
        )
        self.assertEqual(results, {"witness": 55, "inconclusive": 3})
