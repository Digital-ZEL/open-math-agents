from itertools import product,combinations
from collections import Counter
from functools import lru_cache
def pc(x):return x.bit_count()
def fee(i,j):return min(i,j+1)+min(j,i+1)
def defect(i,j):return 6-fee(i,j)
def possible(s):
    return all(2<=v<=4 for v in s) and sum(abs(v-3) for v in s)<=2
def masks():
    # rows 0..2 have zero entries in columns 0..2
    for upper in product((24,40,48,56),repeat=3):
        if sum(3-pc(x) for x in upper)>2:continue
        for columns in product((3,5,6,7),repeat=3):
            left=tuple(sum(((x>>r)&1)<<j for j,x in enumerate(columns)) for r in range(3))
            if sum(3-pc(x) for x in left)>2:continue
            # all entries in the bottom-right have to respect row/column capacity.
            opts=[[m for m in range(8) if pc(m)+pc(x)<=4] for x in left]
            for corner in product(*opts):
                a=upper+tuple(x+(m<<3) for x,m in zip(left,corner))
                if not possible(list(map(pc,a))):continue
                cols=[sum((r>>j)&1 for r in a) for j in range(6)]
                if not possible(cols):continue
                yield a
def test(A):
    # Fix the balanced vertex x. Its two neighborhoods are both mask 7.
    scores=[[],[],[]]
    for a in range(64):
        if not 2<=pc(a)<=4:continue
        forbid=0
        for j in range(6):
            if a>>j&1:forbid|=A[j]
        for b in range(64):
            if b&forbid or pc(a)+pc(b)>6:continue
            k=defect(pc(a),pc(b))
            if k>2:continue
            t=pc(a&7)+pc(b&7)
            scores[k].append(fee(t,pc(a)+pc(b)-t))
    m=[max(x,default=-99) for x in scores]
    # two orientations of center a give summed charge. Other two centers pay 3 each and u pays at most 1.
    # x contributes 1 across the two orientations.
    worst=1+max(5*m[0],4*m[0]+m[1],3*m[0]+2*m[1],4*m[0]+m[2])
    cost=7+sum(pc(x&56) for x in A[3:])+worst//2
    return cost,tuple(m)
if __name__=='__main__':
    sums=Counter();bad=[]
    for a in masks():
        v=test(a);sums[v]+=1
        if v[0]>17:bad.append(a)
    print(sums,len(bad),bad[:3])
