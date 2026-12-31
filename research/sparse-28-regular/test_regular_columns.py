from pathlib import Path
import sys, unittest, json

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from regular_columns import regular_columns
from edge_anchors import split_edge


class Columns(unittest.TestCase):
    def test_two_cycles(self):
        core = [[start + i, start + (i + 1) % 5] for start in (0, 5) for i in range(5)]
        r = regular_columns(28, 9, core, [])
        self.assertEqual(r["status"], "excluded")
        self.assertEqual(r["required_per_side"], 35)
        self.assertEqual([side["maximum"] for side in r["sides"]], [32, 32])
        self.assertEqual([e["reason"] for e in r["failures"]], ["side_total"] * 2)

    def test_rectangle(self):
        r = regular_columns(8, 3, [], [[1, 3], [2, 3]])
        self.assertIn(dict(reason="support_capacity", side=0, column=0), r["failures"])
        self.assertEqual(r["sides"][0]["columns"][0]["minimum"], 2)
        self.assertEqual(r["sides"][0]["columns"][0]["maximum"], 1)
        self.assertEqual(regular_columns(5, 2, [], [[1, 1]])["status"], "retained")
        self.assertEqual(regular_columns(5, 2, [], [[0, 1]])["status"], "excluded")

    def test_all_prefixes(self):
        here = Path(__file__).resolve().parent
        job = json.loads(
            (
                (here.parent / "examples/erdos128-cycle.json")
                if scripts.is_dir()
                else here / "cycle.json"
            ).read_text()
        )
        for edge in job["edges"]:
            split, _ = split_edge(**job, anchors=edge)
            for size in range(11):
                r = regular_columns(28, 9, split["core_edges"], split["rows"][:size])
                self.assertEqual(r["failures"], [])
                if size == 10:
                    for side in r["sides"]:
                        self.assertEqual(side["maximum"], side["minimum"])
                        for c in side["columns"]:
                            self.assertEqual(len(c["support"]), c["forbidden"].bit_count())

    def test_errors(self):
        for data in [
            (7, 3, [], []),
            (28, True, [], []),
            (6, 4, [], []),
            (6, 2, [[0, 1]], [[1, 1], [1, 1]]),
            (5, 2, [], [[2, 1]]),
            (5, 2, [], [[True, 1]]),
            (4, 2, [], [[1, 1]]),
            (30, 2, [], []),
        ]:
            with self.assertRaises(ValueError):
                regular_columns(*data)


if __name__ == "__main__":
    unittest.main()
