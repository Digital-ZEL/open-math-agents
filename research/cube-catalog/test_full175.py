from full175 import TABLE,adjust,blocks,extend,recover,seed,verify_endpoint
if not __debug__:raise ValueError("enable assertions")
digits=cases=0
for t in range(54,66):
    for d in range(175):
        for r in (6,7,10**25):
            z=r
            for q,c in extend(r,t,175,d):
                start=t+12*z
                piece=seed(q-z,start,c)
                verify_endpoint(TABLE,q-z,start,[piece])
                z=q
            assert z==175*r+25*adjust(t)+6*((t+2)//3)+d-50
            digits+=1
for k in [6,30,78,1050,1051,2049,68250,183750,10**6,32156250]:
    prev=0
    for lo,hi,step,p,e in sorted(blocks(k)):
        assert step==1 and hi-lo==26 and lo>prev and lo>=54
        for t in range(lo,hi+1):
            pieces=recover(k,t,e)
            assert len(pieces)==1+3*e[0]+e[1]+e[2]
            cases+=1
        prev=hi
for args in [(1049,15120,(1,0,0)),(1050,1,(1,0,0)),(1050,15120,(-1,0,0)),(1050,15120,(1,0))]:
    try:recover(*args)
    except ValueError:pass
    else:raise AssertionError(args)
print(digits,'digit checks,',cases,'starts and four exclusions passed')
