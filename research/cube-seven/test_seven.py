from seven import plan,witness,verify,blocks,table
from itertools import product

def independent(case):
    n=case['side']
    values={tuple(p):v for p,v in case['cells']}
    lines=[]
    for a,b in product(range(n),repeat=2):
        for i in range(3):
            lines.append(sum(values.get(((x,a,b),(a,x,b),(a,b,x))[i],0) for x in range(n)))
    assert len(lines)==len(set(lines))
    assert min(lines)==case['start'] and max(lines)==case['start']+3*n*n-1

if __name__=='__main__':
    if not __debug__:raise RuntimeError("enable assertions")
    count=0
    for n in (12,14,20,52):
        q=(n//2)**2
        for t in range(1,3*q+1):
            j=max(0,(3*q-t-53+14)//15)
            obj=witness(n,t)
            assert verify(obj)==6*q+j
            count+=1
    for n in (12,52,64):
        q=(n//2)**2
        for d in (0,39,53,54,68,69,3*q-1):
            for t in (3*q-d,1-15*q+d):
                obj=witness(n,t)
                verify(obj)
                independent(obj)
    bad=witness(52,1974)
    bad['cells'][0][1]+=1
    try:verify(bad)
    except AssertionError:pass
    else:raise AssertionError("altered witness accepted")
    for n,t in [(11,1),(52,2029),(52,0)]:
        try:plan(n,t)
        except ValueError:pass
        else:raise AssertionError("invalid input")
    print("PASS",count,"positive starts, 42 independent signed checks and corruption controls")
