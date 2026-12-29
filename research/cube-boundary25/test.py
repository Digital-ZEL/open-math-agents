from build import build,TABLE
from verify import reject,require
from collections import defaultdict
import sys

def test(n,w,r):
    a,L=build(n,r,w)
    b,R=build(n,r,w,True)
    require(b==1-3*n*n-a and R==[[p,-v] for p,v in L],"bad reflection")
    sums=defaultdict(int)
    for (x,y,z),v in L:
        sums[0,y,z]+=v
        sums[1,x,z]+=v
        sums[2,x,y]+=v
    require(sorted(sums.values())==list(range(a,a+3*n*n)),"line mismatch")
    L[0][1]+=1
    reject(n,a,L)
    R[-1][0]=R[0][0]
    reject(n,b,R)

if __name__=='__main__':
    count=lines=0
    for k in range(3,106 if '--full' in sys.argv else 28):
        for w in range(1,k*k//9+1,2):
            if k*k%w:continue
            for r in map(int,TABLE):
                test(2*k,w,r)
                count+=2
                lines+=24*k*k
    print(count,'signed constructions,',lines,'line sums,',count,'mutations rejected')
