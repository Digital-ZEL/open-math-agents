import unittest
from erdos23_chain import digest,step,unique
class Chain(unittest.TestCase):
    def setUp(self):
        self.raw=b'1\n3\n7\n'
        self.cases=[[3,0,[]]]
        self.report=dict(order=13,previous=3,added=1,remaining=2,
            input_sha256=digest(self.raw),sha256=digest(b'1\n7\n'))
    def test_valid(self):
        self.assertEqual(step(13,self.raw,self.cases,self.report),b'1\n7\n')
    def test_order_and_counts(self):
        for k,v in [('order',14),('added',True),('previous',4),('remaining',1),
                    ('input_sha256',''),('sha256','')]:
            with self.subTest(k=k), self.assertRaises(ValueError):
                step(13,self.raw,self.cases,dict(self.report,**{k:v}))
    def test_wrong_cases(self):
        for cases in [self.cases*2,[],[[True,1,[]]],[[9,1,[]]],[[3]]]:
            with self.subTest(cases=cases), self.assertRaises(ValueError):
                step(13,self.raw,cases,self.report)
    def test_format(self):
        for raw in [b'1\n3\n3\n7\n',b'3\n1\n7\n',b'01\n3\n7\n',b'1\n3\n7']:
            with self.subTest(raw=raw), self.assertRaises(ValueError):
                step(13,raw,self.cases,dict(self.report,input_sha256=digest(raw)))
        with self.assertRaises(ValueError):
            unique([('added',1),('added',1)])
if __name__=='__main__': unittest.main()
