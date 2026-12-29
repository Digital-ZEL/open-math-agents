import unittest
from erdos23_ordered import classify,allows
class TestOrder(unittest.TestCase):
    def test_routes(self):
        for m,expected in [(23071945306379650123,'OrderedBound'),(9241668194886813771,'OrderedMeet'),
            (9228444086149712011,'direct check'),(4625201232670098507,'baseline'),(70510205502539,'unresolved')]:
            self.assertEqual(classify(m)['route'],expected)
    def test_invalid(self):
        for x in (False,-1,0,7,2**66,'13',1):
            with self.assertRaises(ValueError):classify(x)
    def test_intersection(self):
        self.assertFalse(allows(3,set(),[{1,2}],5))
        self.assertTrue(allows(3,set(),[{1,2},{3,4}],5))
    def test_tight(self):
        self.assertTrue(allows(3,set(),[{1,2}],4))
        self.assertFalse(allows(3,{1},[{1,2}],4))
if __name__=='__main__':unittest.main()
