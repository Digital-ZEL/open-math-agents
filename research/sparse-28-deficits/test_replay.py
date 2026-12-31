import unittest
from audit import ROOT, audit, inspect, core
from nine_check import decode
from replay import parse, summary
from replay9 import compare, parse as parse9
from certify9 import packed
from deficit_half import deficit_half


class Replay(unittest.TestCase):
    def test_terminal_graphs(self):
        data = audit()
        self.assertEqual(len(data), 161)
        self.assertEqual(max(row[-1] for row in data), 13)
        for d, code, g, h, e, score in data:
            r = deficit_half(
                28, [[i, j] for i in range(28) for j in range(i + 1, 28) if g[i] >> j & 1]
            )
            self.assertGreater(r["eligible_edges"], 0)
            self.assertEqual(r["status"], "witness")

    def test_bad_records(self):
        d, code, word, h = (ROOT / "terminal.txt").read_text().splitlines()[0].split()
        for fields in [
            (0, code, word),
            (1, code, word + "0"),
            (int(d), code, "00" * 12),
            (1, code[:-1], word),
        ]:
            with self.assertRaises(ValueError):
                inspect(*fields)
        with self.assertRaises(ValueError):
            core("K" + "!" * 11)

    def test_degree_nine(self):
        lines = (ROOT / "terminal9.txt").read_text().splitlines()
        for line in [lines[0], lines[-1]]:
            d, i, g, h, e, v = decode(line)
            self.assertEqual((packed(g, h) & ((1 << 91) - 1)).bit_count(), v)
            with self.assertRaises(ValueError):
                decode(line.rsplit(" ", 1)[0] + " 0")
            with self.assertRaises(ValueError):
                packed(g, 0)
            with self.assertRaises(ValueError):
                packed([1] + list(g[1:]), h)

    def test_shards(self):
        for raw in [b"", b"X 1", b"C 0 1 2 0 0 1", b"T 0 1 2", b"X 0\nX 1", b"C 0 -1 0 0 0 0"]:
            with self.assertRaises(ValueError):
                parse(raw, [b"core"])
        for raw in [b"C 0 1 1 2", b"C 1 0 0 0", b"R 0 1", b"", b"C 0 1 4 -1"]:
            with self.assertRaises(ValueError):
                parse9(raw, 0, 1)
        self.assertEqual(compare(([(1, 2, 0)], []), ([(1, 5, 0)], [])), ([(1, 2, 5, 0)], []))
        with self.assertRaises(ValueError):
            compare(([(1, 2, 0)], []), ([(2, 2, 0)], []))
        with self.assertRaises(ValueError):
            summary([b"K???????????"], [(1, 1, 1, 1, 0)], [])
