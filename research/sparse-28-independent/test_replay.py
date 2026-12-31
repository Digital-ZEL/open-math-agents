"""Small negative controls for the two streams and seed checker."""

import unittest

from replay import BASE, check, verify


class Records(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.samples = [line.split(b" ", 1) for line in (BASE / "samples.txt").read_bytes().splitlines()]

    def test_samples(self):
        for m, line in self.samples:
            k, bound, inside, hits = check(line, int(m))
            self.assertIn(k, (2, 3))
            self.assertLessEqual(bound, 15)
            self.assertGreaterEqual(bound, inside)

    def test_invalid(self):
        m, line = self.samples[0]
        for index, value in [(0, b"x"), (1, b"-1"), (2, b"1"), (-1, b"0"), (-1, b"8191")]:
            fields = line.split()
            fields[index] = value
            with self.assertRaises(ValueError):
                check(b" ".join(fields), int(m))

    def test_streams(self):
        m, line = self.samples[0]
        core = line.split()[0] + b"\n"
        row = line.rsplit(b" ", 1)[0] + b"\n"
        col = line + b"\n"
        self.assertEqual(verify(int(m), core, col, row)["add_three"], 1)
        for c, r in [(col, b""), (b"", row), (col, row+row), (col+col, row)]:
            with self.assertRaises(ValueError):
                verify(int(m), core, c, r)
