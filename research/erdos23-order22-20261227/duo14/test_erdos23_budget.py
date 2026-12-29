import unittest,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from erdos23_budget import evaluate

class Budget(unittest.TestCase):
    def test_residual(self):
        m=9223940486522341515
        self.assertEqual(evaluate(14,12,m,[9]),dict(cap=3,width=2,spare=1,budget=5,volume_upper=35,reject=True))
        self.assertFalse(evaluate(14,12,m,[])['reject'])
        self.assertFalse(evaluate(14,12,m,[10])['reject'])
        self.assertFalse(evaluate(14,12,9230129639630964875,[9])['reject'])
        self.assertTrue(evaluate(14,12,9230129639630964875,[10])['reject'])
    def test_invalid(self):
        for mask,cols in [(0,[12]),(0,[1,1]),(1<<66,[]),(-1,[]),(7,[]),(0,[True])]:
            with self.assertRaises(ValueError):evaluate(14,12,mask,cols)
if __name__=='__main__':unittest.main()
