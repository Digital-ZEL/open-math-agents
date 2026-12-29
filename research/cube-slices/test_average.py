from average import *
if not __debug__:raise ValueError('assertions required')
for n in range(1,100):
    assert triples(n)==sum(n//(i*j) for i in range(1,n+1) for j in range(1,n//i+1))
    for r in range(1,104):
        assert short(n,r)==sum(k*k%(2*r)==r for k in range(1,n+1))
s=0
for k in range(3,100001):
    s+=count_top(k)[0]
    if k<=200 or k in [300,400,500,1000,10000,50000,100000]:
        assert s==summatory(k),(k,s,summatory(k))
print('PASS direct aggregate through 100000',s,flush=True)
