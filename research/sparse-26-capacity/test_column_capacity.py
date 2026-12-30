from itertools import combinations_with_replacement, product
import json
from pathlib import Path
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root / "scripts").is_dir():
    sys.path.insert(0, str(root / "scripts"))
from column_capacity import capacity_cut, column_capacity


def example(name):
    p = Path(__file__).with_name(name+".json")
    if not p.exists():
        p = root / ("examples/erdos128-"+name+".json")
    return json.loads(p.read_text())


class ColumnCapacity(unittest.TestCase):
    def test_all_small_packings(self):
        # Arbitrary families of nonempty columns, including non-graph inputs.
        trials = 0
        for flags in range(128):
            cols = [c for c in range(1, 8) if flags >> (c-1) & 1]
            for slots in range(1, 4):
                for capacity in product(range(slots+1), repeat=3):
                    best = -1
                    for chosen in combinations_with_replacement(cols, slots):
                        if all(sum(c >> i & 1 for c in chosen) <= capacity[i] for i in range(3)):
                            best = max(best, sum(c.bit_count() for c in chosen))
                    if best >= 0:
                        trials += 1
                        self.assertIsNone(capacity_cut(list(capacity), cols, slots, best))
        self.assertGreater(trials, 4000)

    def test_three_rows(self):
        inp = example("capacity")
        r = column_capacity(**inp)
        self.assertEqual(r["stage"], "capacity")
        self.assertEqual(r["obstruction"], dict(reason="too many required hits", rows=[7, 9, 12],
                                                 capacity=7, per_column=2, required=8))
        self.assertEqual(column_capacity(**inp, max_rows=2)["status"], "retained")

    def test_outside(self):
        r = column_capacity(**example("capacity-size"))
        self.assertEqual(r["obstruction"], dict(reason="insufficient total size", rows=[3, 16],
                                                 capacity=4, outside=5, upper=24, need=25))
        self.assertEqual(r["paid"], 26)

    def test_earlier_failure(self):
        for name in ["cover", "forced"]:
            r = column_capacity(**example(name))
            self.assertEqual((r["status"], r["stage"]), ("excluded", "coverage"))

    def test_repetition_and_empty(self):
        self.assertIsNone(capacity_cut([4], [1], 4, 4))
        self.assertIsNone(capacity_cut([0], [], 0, 0))
        self.assertEqual(capacity_cut([0], [1], 1, 1)["reason"], "no available column")
        self.assertEqual(capacity_cut([1], [1], 0, 1)["upper"], 0)

    def test_multisets(self):
        data = example("capacity-pack")
        r = column_capacity(**data)
        self.assertEqual((r["status"], r["checked"]), ("excluded", 11628))
        for budget, status in [(0, "retained"), (1, "inconclusive"), (11627, "inconclusive"),
                               (11628, "excluded")]:
            self.assertEqual(column_capacity(**dict(data, max_multisets=budget))["status"], status)
        with self.assertRaises(ValueError):
            column_capacity(**dict(data, max_multisets=-1))

    def test_core_cap(self):
        from anchor_bounds import anchor_bounds
        data = example("capacity-pack")
        core = [[i, j] for i, j in data["edges"] if j < 10]
        self.assertEqual(len(core), 12)
        self.assertEqual(anchor_bounds(core)["obstruction"]["maximum"], 11)

    def test_validation(self):
        for bad in [([1], [2], 1, 1), ([], [], True, 1), ([-1], [], 0, 0), ([1], [1], 2, 0, 6)]:
            with self.assertRaises(ValueError):
                capacity_cut(*bad)
        with self.assertRaises(ValueError):
            column_capacity(**example("capacity"), max_rows=True)


if __name__ == "__main__":
    unittest.main()
