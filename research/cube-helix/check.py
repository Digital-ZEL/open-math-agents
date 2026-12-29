"""Independent enumeration by vertex multisets and permutations."""
from itertools import permutations
from collections import Counter
from res import *
from pathlib import Path
import json

def profile(x,y):
    if x==y or min(x,y)<0 or max(x,y)>6:return None
    return tuple(60//abs(x-y) if min(x,y)<=i<max(x,y) else 0 for i in range(6))

def search():
    paths=[(x,y) for x in range(7) for y in range(7) if x!=y]
    profiles=[profile(*p) for p in paths]
    def multisets(row,start,space):
        if len(row)==6:
            assert not any(space)
            yield row
            return
        for j in range(start,len(paths)):
            rem=tuple(a-b for a,b in zip(space,profiles[j]))
            if min(rem)>=0:
                yield from multisets(row+[paths[j]],j,rem)
    valid=set()
    for row in multisets([],0,(60,)*6):
        if row[0][0]!=0:continue
        for cycle in set(permutations(row)):
            if cycle[0][0]!=0:continue
            sums=[profile(a+c-3,b+d-3) for (a,b),(c,d) in zip(cycle,cycle[1:]+cycle[:1])]
            if None not in sums and all(sum(r)==60 for r in zip(*sums)):
                valid.add(tuple((a,b-a) for a,b in cycle))
    return valid

def residue_witness(v):
    # Direct occupancy at m divisible by 6. For the enumerated patterns
    # all overlaps have step gcd dividing the difference of initial slopes.
    a,s=map(list,zip(*v))
    A,S=edges(a),edges(s)
    periods=lcm(*S)
    tests=[]
    for i,j in combinations(range(12),2):
        if i//6!=j//6:continue
        left,right=sorted((A[i],A[i]+S[i]))
        low,high=sorted((A[j],A[j]+S[j]))
        if max(left,low)<min(right,high):
            assert (A[i]-A[j])%gcd(S[i],S[j])==0
            tests.append((i,j))
    masks={(i,r):sum(1<<u for u in range(periods) if (u-r)%S[i]==0)
           for i in range(12) for r in range(periods)}
    for b in product(range(periods),repeat=5):
        B=edges([0,*b])
        if all(not masks[i,B[i]%periods]&masks[j,B[j]%periods] for i,j in tests):
            return B[:6]

def trial(v,r,m,d=54):
    C=60
    q=m+2*C
    labels=[]
    for i in range(m):
        row=[a*q+s*(C+i)+b for (a,s),b in zip(v,r)]
        values=edges(row)
        labels.extend(row+[x+3*q-d for x in values[6:]])
    return len(set(labels))==12*m and min(labels)>=0 and max(labels)<12*q

def main():
    if not __debug__:raise ValueError
    rows=search()
    assert len(rows)==35
    data=Path('shapes')
    if data.exists():
        raw=[list(map(int,line.split())) for line in data.read_text().splitlines()]
        assert rows=={tuple(zip(t[::2],t[1::2])) for t in raw}
    shapes=sorted({canon(list(v)) for v in rows})
    assert len(shapes)==12
    accepted=[]
    for v in shapes:
        r=residue_witness(v)
        assert (r is not None)==bool(check(v)[1])
        if r is not None:
            assert all(trial(v,r,m) for m in [1,2,5,6,17,119,120,121,1000])
            accepted.append(v)
            print(len(accepted),v,'residues',r)
    assert len(accepted)==8
    assert not trial(accepted[0],[0]*6,1000)
    found={}
    for b in json.loads(Path(__file__).with_name('templates.json').read_text()):
        if b['slope']!=6:continue
        for j,(fixed,moving) in enumerate(b['templates']):
            assert len(moving)==1
            v=canon(list(zip([a for a,c in moving[0]],[1,1,-2]*2)))
            d=-b['lo']-j
            assert d not in found
            found[d]=accepted.index(v)+1
    assert sorted(found)==list(range(54))
    assert Counter(found.values())=={3:28,4:26}
    print('PASS',len(rows),len(shapes),len(accepted),Counter(found.values()))
if __name__=='__main__':main()
