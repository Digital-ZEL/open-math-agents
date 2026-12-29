"""Independent finite-difference verification without evaluating at a sample m."""
from collections import Counter
from woven import table

def marks(row,t):
    return list(row)+[x+y+t for x,y in zip(row,row[1:]+row[:1])]

def identity(fixed,moving,d):
    f=len(fixed)
    D=Counter()
    for c in range(2):
        D[0,c]-=1
        D[12,12*f+c]+=1
    for row in fixed:
        a,b=zip(*row)
        for h,c in zip(marks(a,3),marks(b,3*f-d)):
            D[h,c]+=1
            D[h,c+2]-=1
    a,b=zip(*moving)
    for h,c,s in zip(marks(a,3),marks(b,3*f-d),marks([1,1,-2]*2,0)):
        if s<0:h,c,s=h+s,c-s,-s
        assert s in (1,2)
        for j in range(0,2,s):
            D[h,c+j]+=1
            D[h+s,c+j]-=1
    return not any(D.values())

if __name__=='__main__':
    if not __debug__:raise RuntimeError('enable assertions')
    for d,(fixed,moving) in table().items():
        assert identity(fixed,moving,d)
        assert not identity(fixed,moving,d+1)
    fixed,moving=table()[54]
    assert len(fixed)==25 and moving==[[0,47],[5,155],[4,111],[1,76],[4,125],[4,106]]
    assert not identity(fixed,[[0,48]]+moving[1:],54)
    print('PASS 55 symbolic covers, 55 incorrect offsets and one changed intercept')
