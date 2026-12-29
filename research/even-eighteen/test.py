"""Independent enumeration checks. Run with Python 3.9+."""
from half import build, parameters, labels
from verify import require, reject
from polynomial import identity
import json
from pathlib import Path
def main():
    tests=set()
    for r in range(18):
        identity(r)
        for q in range(7,101):
            t=3*q-r
            values=[]
            for row in labels(q,r):
                values.extend(row)
                values.extend(t+x+y for x,y in zip(row,row[1:]+row[:1]))
            require(sorted(values)==list(range(12*q)), 'row coverage')
    for k in (3,4,5,6,7,9,12,20,23,24,25,27,30,33,37,42,46,50):
        q=k*k
        for w in range(1,q//7+1,2):
            if q%w:continue
            for r in (15,16,17):
                t=3*q-w*r-w//2
                for a in (t,1-12*q-t):
                    tests.add((2*k,a))
    for n,a in sorted(tests):
        info,cells=build(n,a)
        require(info['minimum']==3*n*n//2, 'support')
        reject(n,a+1,cells)
        cells[0][1]+=1
        reject(n,a,cells)
    for n,a in [(4,-3),(46,1569),(47,1641)]:
        try:parameters(n,a)
        except ValueError:continue
        raise AssertionError('unexpected coverage')
    print(len(tests),'signed examples,',sum(3*n*n for n,a in tests),'line sums and',2*len(tests),'negative controls')
if __name__=='__main__': main()
