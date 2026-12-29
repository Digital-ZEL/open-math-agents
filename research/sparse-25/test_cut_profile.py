from itertools import combinations, product
from pathlib import Path
import json
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root/"scripts").is_dir():
    sys.path.insert(0, str(root/"scripts"))
from cut_profile import cut_profile


def samples():
    path = Path(__file__).with_name("projections.json")
    if not path.exists():
        path = root/"examples"/"erdos128-projections.json"
    return json.loads(path.read_text())


class Profiles(unittest.TestCase):
    def test_three_obstructions(self):
        cases = samples()
        self.assertEqual(len(cases), 3)
        for case in cases:
            job = case["job"]
            x, y, z = case["adjacent_pivot"], job["pivot"], case["coordinate"]
            self.assertIn(sorted((x, y)), job["edges"])
            bounds = []
            for pivot in [x, y]:
                result = cut_profile(**dict(job, pivot=pivot))
                self.assertEqual(result["status"], "survives")
                bounds.append(result["minima"][z])
            self.assertEqual(bounds, [5, 5])
            self.assertGreater(sum(bounds), job["max_degree"]-sum(z in e for e in job["edges"]))

    def test_small_product(self):
        # Independent Cartesian-product oracle on the larger side of a 5/3 cut.
        n, t, s, d = 8, 5, 3, 4
        for mask in range(16):
            edges = [[i,i+1] for i in range(4) if mask >> i & 1]
            deg = [sum(i in e for e in edges) for i in range(t)]
            for p in (1,2,3):
                rows = []
                for h in product(range(p+1), repeat=t):
                    if h[0] != p:
                        continue
                    low = [max(h[i],deg[i]+1) for i in range(t)]
                    if low[0] != p or any(low[i]+deg[i] > d or low[i]-h[i] > s-p for i in range(t)):
                        continue
                    if any(h[i]+h[j]>p or low[i]+low[j]-h[i]-h[j]>s-p for i,j in edges):
                        continue
                    if any(sum(h[i] for i in u)+sum(i in u and j in u for i,j in edges)<2
                           for u in combinations(range(t), 4-p)):
                        continue
                    rows.append(h)
                r = cut_profile(n,t,edges,d,0,p)
                self.assertEqual(r["profiles"],len(rows))
                self.assertEqual(r["minima"],list(map(min,zip(*rows))) if rows else None)
                self.assertEqual(r["maxima"],list(map(max,zip(*rows))) if rows else None)

    def test_limit(self):
        job = samples()[0]["job"]
        for budget in [0, 2000, cut_profile(**job)["spent"]-1]:
            r = cut_profile(**job, budget=budget)
            self.assertEqual(r["status"], "inconclusive")
            for key in ["profiles","minima","maxima"]:
                self.assertIsNone(r[key])
        self.assertEqual(cut_profile(**job,budget=None),cut_profile(**job))

    def test_validation(self):
        job = samples()[0]["job"]
        for change in [dict(order=25),dict(side=17),dict(pivot=True),dict(budget=-1),
                       dict(edges=[[1,2],[2,3],[3,1]]),dict(edges=[[1,2],[2,1]]),
                       dict(edges=[[0,0]]),dict(edges=[[0,13]]),dict(hits=12)]:
            with self.assertRaises(ValueError):
                cut_profile(**dict(job,**change))


if __name__ == "__main__":
    unittest.main()
