import sys,unittest
from pathlib import Path
from itertools import combinations,permutations
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from erdos23_preflight import improves,neighbors,check

class Preflight(unittest.TestCase):
    def test_moves(self):
        for k in range(2,5):
            edges=[(j,i) for i in range(k) for j in range(i)]
            for m in range(1<<len(edges)):
                actual={e for bit,e in enumerate(edges) if m>>bit&1}
                for p in permutations(range(k)):
                    order=list(range(k))
                    swaps=''
                    for i,target in enumerate(p):
                        j=order.index(target)
                        order[i],order[j]=order[j],order[i]
                        swaps+=str(i)+str(j)
                    key=[tuple(sorted((p[a],p[b]))) in actual for a,b in edges]
                    self.assertEqual(improves(m,k,swaps),key>[e in actual for e in edges])

    def test_neighborhoods(self):
        k=5
        edges=[(j,i) for i in range(k) for j in range(i)]
        for m in range(1<<len(edges)):
            actual={e for bit,e in enumerate(edges) if m>>bit&1}
            d=[sum(x in e for e in actual) for x in range(k)]
            if max(d)!=d[0] or any(all(e in actual for e in combinations(t,2)) for t in combinations(range(k),3)):continue
            expected=set()
            for x in range(1<<k):
                J=[j for j in range(k) if x>>j&1]
                if len(J)>d[0] or any(d[j]>=d[0] for j in J):continue
                if any(e in actual for e in combinations(J,2)):continue
                if any(not any((u,i) in actual for u in range(j+1)) for j in J for i in range(j+1,k)):continue
                expected.add(x)
            self.assertEqual(sorted(neighbors(m,k,7)),sorted(expected))

    def test_bad_inputs(self):
        with self.assertRaises(ValueError):improves(1,3,'04')
        with self.assertRaises(ValueError):improves(1,3,'0')
        with self.assertRaises(ValueError):neighbors(7,3,2)
        with self.assertRaises(ValueError):check(13,[[0,1,[[11,1,'01']]]])
if __name__=='__main__':unittest.main()
