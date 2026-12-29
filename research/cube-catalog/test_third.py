from third import *

def invalid(fn,*args):
    try:fn(*args)
    except ValueError:return
    raise AssertionError('bad input accepted')

def run():
    assert __debug__
    count=0
    for f,t in [(f,t) for f in [45,18125,175] for t in [54,57,60,63]]:
        for d in range(f):
            q=(t+2)//3
            parts=[seed(q,t,6)]
            for u,c in extend(q,t,f,d):
                parts.append(seed(u-q,t+12*q,c))
                q=u
            verify_endpoint(TABLE,q,t,parts)
            shift={18125:4531*(t//3),45:11*(t//3)-15,175:25*adjust(t)+6*((t+2)//3)-50}[f]
            assert q==f*((t+2)//3)+shift+d
            count+=1
    print('digit checks',count,flush=True)
    cases=0
    for k in [6,29,30,78,270,1050,108749,108750,10**6,10**9]:
        ranges=sorted(blocks(k))
        assert len(ranges)==len(set(p for l,u,d,p,e in ranges))
        assert all(x[1]<y[0] for x,y in zip(ranges,ranges[1:]))
        for l,u,d,p,e in ranges:
            assert 54<=l<=u<=3*k*k
            for t in range(l,u+1,d):
                parts=recover(k,t,e)
                assert sum(r for r,i,j,w in parts)==k*k and all(w==1 for r,i,j,w in parts)
                cases+=1
        print('side',2*k,'signed',sum(2*((u-l)//d+1) for l,u,d,p,e in ranges),flush=True)
    for a in (1,2,3,7):
        p=(18125*45*175*13*5)**a
        k=6*p
        t=3*((12*k*k-11*p)//(5*p-1)//3)
        parts=recover(k,t,(a,)*5)
        invalid(verify_endpoint,TABLE,k*k,t,parts[:-1])
        invalid(recover,k,t+1,(a,)*5)
        invalid(recover,k-1,t,(a,)*5)
    print('recovered',cases,'progression starts and four diagonal products, 12 rejections')
if __name__=='__main__':run()
