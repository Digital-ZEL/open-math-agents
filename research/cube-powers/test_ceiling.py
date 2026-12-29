"""Check the scope and arithmetic of the bound for joins without dilation."""
from powers import *
from collections import defaultdict

def trace(t,parts):
    if t<=7 or not parts:
        raise ValueError('nonempty path above seven required')
    x=t
    i=j=k=l=m=0
    for r,idx,off,width in parts:
        c=TABLE[idx]['slope']
        if width!=1 or not 1<=c<=6 or abs(2*x-c*r)>82 or x>3*r:
            raise ValueError('outside undilated hypothesis')
        if c==1:i+=2
        elif c==2:j+=1
        elif c==3:k+=1
        elif c==4:l+=1
        elif c==5:m+=1
        else:i+=1
        x+=12*r
        A=5**i*13**j*9**k*7**l*29**m
        B=5**m
        assert A>B and A*(t-82)<=B*(x-82) and B*(x+82)<=A*(t+82)
    assert 5**len(parts)*t<=x
    return i,j,k,l,m,t%165

def main():
    assert __debug__
    for band in TABLE:
        c=band['slope']
        if c==0:
            assert band['hi']<=7
            continue
        assert 1<=c<=6 and (c*band["q"]+1)//2+band["hi"]<=3*band["q"]
        parity=band['parity']
        for p in ([0,1] if parity is None else [parity]):
            for b in range(band['lo'],band['hi']+1):
                assert abs(2*b+c*p%2)<=82
    count=0
    for k in (30,270,1050,108750,10**6,10**9):
        keys={}
        for lo,hi,step,p,e in blocks(k):
            for a in range(lo,hi+1,step):
                h=trace(a,recover(k,a,e))
                assert h not in keys
                keys[h]=a
                count+=1
    # A valid dilation can have an intercept outside [-82,82].
    r=20;t=3*r-41
    part=seed(r,t,6)
    widened=[(*part[:3],3)]
    verify_endpoint(TABLE,3*r,3*t-1,widened)
    assert abs(2*(3*t-1)-6*(3*r))>82
    try:trace(3*t-1,widened)
    except ValueError:pass
    else:raise AssertionError('accepted a dilated piece')
    print(count,'distinct path codes, checked all seed errors and excluded a valid dilation')
if __name__=='__main__':main()
