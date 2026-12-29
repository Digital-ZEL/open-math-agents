import unittest
from remaining import partition

class PartitionTests(unittest.TestCase):
    def test_sorted(self):
        self.assertEqual(partition([7,5,6,2],{"excluded":[5],"covered":[7]}),[2,6])

    def test_rejections(self):
        for masks,groups in [([1,1],{}), ([1],{"a":[1,1]}), ([1],{"a":[2]}),
                             ([1],{"a":[1],"b":[1]}), ([1],{"a":[True]}), ([2**55],{})]:
            with self.subTest(masks=masks,groups=groups), self.assertRaises(ValueError):
                partition(masks,groups)

if __name__ == "__main__":
    unittest.main()
