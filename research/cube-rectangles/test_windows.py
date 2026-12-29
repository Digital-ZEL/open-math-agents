from windows import blocks,recover,TABLE,verify_endpoint

def rejects(fn,*args):
    try: fn(*args)
    except ValueError: return
    raise AssertionError('invalid input accepted')

if __name__=='__main__':
    assert __debug__
    cases=mixed=0
    for k in [*range(3,101),129,389,390,391,625,975,2026,25350,10**6,10**10,10**20]:
        ranges=sorted(blocks(k))
        assert len(ranges)==len({(i,j) for _,_,i,j in ranges})
        assert all(x[1]<y[0] for x,y in zip(ranges,ranges[1:]))
        assert len(ranges)==sum(6*13**i*5**j<=k for i in range(k.bit_length()) for j in range(k.bit_length()))
        for lo,hi,i,j in ranges:
            assert 54<=lo<=hi<=3*k*k and hi-lo==26
            for t in range(lo,hi+1):
                parts=recover(k,t,i,j)
                assert len(parts)==1+i+j
                cases+=1
                if i*j:
                    recover(k,t,i,j,True)
                    mixed+=1
    print(cases,'starts and',mixed,'reversed mixed paths')
    for k in (6,30,390,10**40,10**100):
        lo,hi,i,j=list(blocks(k))[-1]
        p=recover(k,hi,i,j)
        rejects(recover,k,lo-1,i,j)
        rejects(recover,k,hi+1,i,j)
        rejects(verify_endpoint,TABLE,k*k,hi,p[:-1])
        rejects(verify_endpoint,TABLE,k*k,hi+1,p)
    rejects(recover,389,0,1,1)
    print('21 negative tests passed')
