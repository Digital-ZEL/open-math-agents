from trees import TABLE,flat
from inverse import endpoint_path,single_piece,verify_endpoint
from random import Random

if not __debug__:raise ValueError('enable assertions')

def brute(q,t):
    for w in range(1,q+1,2):
        if q%w:
            continue
        r=q//w
        for b in TABLE:
            if b['parity'] not in (None,r%2) or r<b['q']:
                continue
            for d in range(b['lo'],b['hi']+1):
                a=(b['slope']*r+1)//2+d
                if 1<=a<=3*r and t==w*a-w//2:
                    return True
    return False

count=0
for q in range(1,201):
    bits=flat(q)
    for t in range(q//2+1,3*q+1):
        assert bool(single_piece(TABLE,q,t))==bool(bits>>t&1)
        count+=1
print(count,'cases above the single-piece threshold')
rng=Random(38)
for i in range(3000):
    q=rng.randrange(1,2001)
    t=rng.randrange(1,3*q+1)
    assert bool(single_piece(TABLE,q,t))==brute(q,t)
# At equality restrict to high seeds so a join is necessary.
high=[b for b in TABLE if b["slope"]==6 and b["lo"]==0]
for p in (37,101,1009):
    q,t=6*p,3*p
    parts=endpoint_path(high,q,t)
    assert parts and len(parts)==2 and single_piece(high,q,t) is None
    assert 5**len(parts)*t==12*q+t
for d in range(1,31):
    q=0
    t=303
    parts=[]
    for j in range(d):
        r=(t+12*q)//3
        parts.extend(single_piece(TABLE,r,3*r))
        q+=r
    verify_endpoint(TABLE,q,t,parts)
    assert 5**len(parts)*t==12*q+t
q=10**80
assert endpoint_path(TABLE,q,3*q-41)
assert endpoint_path(TABLE,q,3*q-42)[0][3]==5
assert endpoint_path(TABLE,q,3*q-43) is None
print('3000 divisor comparisons, three equality cases and depths 1 to 30 passed')
