import sys,unittest,itertools
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from erdos23_select import select
from erdos23_budget import evaluate

class Optimal(unittest.TestCase):
    def test_every_subset(self):
        for n,k,m in [(14,11,72447235753035),(13,11,140891702363211),
                      (14,12,9223940486522341515),(14,12,9230129639630964875)]:
            expected=min((evaluate(n,k,m,s)['budget'],j,s) for j in range(k+1)
                         for s in itertools.combinations(range(k),j))
            found=select(n,k,m)
            self.assertEqual((found['budget'],len(found['columns']),tuple(found['columns'])),expected)
    def test_controls(self):
        r=select(14,11,72447235753035)
        self.assertEqual((r['columns'],r['baseline'],r['budget'],r['reject']),([2,3],18,16,False))
        self.assertTrue(select(14,12,9223940486522341515)['reject'])
        for m in (-1,7,1<<66,True):
            with self.assertRaises(ValueError):select(14,12,m)
if __name__=='__main__':unittest.main()
