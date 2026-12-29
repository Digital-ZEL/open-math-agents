import sys
from pathlib import Path
if Path(__file__).resolve().parent.name == "tests":
    sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "scripts"))
import json
import unittest
import erdos23_census as c

class CensusTests(unittest.TestCase):
    def setUp(self):
        self.x = 5 + 2**66
        self.inv = {5, self.x, 7}
        self.batch = ({"5": [[5], [], []]}, {5, self.x})

    def test_valid_and_remaining(self):
        r = c.check(self.inv, [self.batch])
        self.assertEqual(r["included_terminals"], 2)
        self.assertEqual(r["remaining"], [{"root": "7", "parents": 1, "terminals": 1}])

    def test_duplicate_batch(self):
        with self.assertRaisesRegex(ValueError, "overlapping"):
            c.check(self.inv, [self.batch, self.batch])

    def test_duplicate_json_key(self):
        with self.assertRaisesRegex(ValueError, "duplicate"):
            json.loads('{"5": [], "5": []}', object_pairs_hook=c.unique_object)

    def test_wrong_or_duplicate_parent(self):
        for ps in ([6], [5,5], [], [True]):
            with self.assertRaises(ValueError):
                c.check(self.inv, [({"5": [ps, [], []]}, self.batch[1])])

    def test_missing_or_extra_terminal(self):
        for keys in ({5}, self.inv):
            with self.assertRaisesRegex(ValueError, "missing or extra"):
                c.check(self.inv, [(self.batch[0], keys)])

    def test_graph_order_and_bit_order(self):
        self.assertEqual(c.mask("L_" + "?"*12), 1)
        self.assertEqual(c.mask("L" + "?"*12 + "@"), 2**77)
        with self.assertRaises(ValueError):
            c.mask("M" + "?"*13)

    def test_duplicate_terminal(self):
        import tempfile
        from pathlib import Path
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp)/"keys"
            p.write_text(("L"+"?"*13+"\n")*2)
            with self.assertRaisesRegex(ValueError, "duplicate terminal"):
                c.read_keys([p])

if __name__ == "__main__":
    unittest.main()
