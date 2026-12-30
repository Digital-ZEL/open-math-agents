import unittest
from shards import aggregate


class Shards(unittest.TestCase):
    def test_sum(self):
        entry = (9, 1, 2, 1)
        first = b"C 15 1 1 2 1 2 0 0 117 5\n"
        second = b"C 15 1 1 2 1 3 2 0 55 10\n"
        self.assertEqual(aggregate(15, entry, 2, {1: second, 0: first}),
                         b"C 15 1 1 2 1 5 2 0 172 15\n")
        for blocks in ({0: first}, {0: first, 2: second}, {0: first, 1: second[:-5]},
                       {0: first, 1: second.replace(b"C 15", b"C 51")}):
            with self.assertRaises(ValueError):
                aggregate(15, entry, 2, blocks)
