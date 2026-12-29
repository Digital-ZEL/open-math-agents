from woven import plan,witness,verify,blocks,table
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
            j=max(0,(3*q-t-54+14)//15)
            obj=witness(n,t)
            if (6*q-2*t+1)%109==0 and q%((6*q-2*t+1)//109)==0 and q//((6*q-2*t+1)//109)>=25:j=0
            assert verify(obj)==6*q+j
            count+=1
    for n in (12,52,64):
        q=(n//2)**2
        for d in (0,39,53,54,68,69,3*q-1):
            for t in (3*q-d,1-15*q+d):
                obj=witness(n,t)
                verify(obj)
                independent(obj)
    for k in range(5,41):
        q=k*k
        start=3*q-54
        assert verify(witness(2*k,start))==6*q
        assert verify(witness(2*k,1-12*q-start))==6*q
    for k,w in [(15,3),(15,9),(25,5),(33,11),(35,7)]:
        q=k*k
        t=3*q-(109*w-1)//2
        for a in [t,1-12*q-t]:
            obj=witness(2*k,a)
            assert verify(obj)==6*q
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
    print("PASS",count,"positive starts, 52 independent signed checks and corruption controls")
