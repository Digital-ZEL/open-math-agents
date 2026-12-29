from aggregate import *
if not __debug__:raise ValueError
assert sum(terms(0).values())==92 and sum(terms(1).values())==93
assert [r for r in range(1,120,2) if len(reduced(r))>=93]==[109,113]
assert all(len(reduced(r))<92 for r in range(2,120,2))
assert all(len(reduced(r))<=93 for r in (109,113))
assert [sum(c for j,c in terms(p).items() if j&(j-1)==0) for p in (0,1)]==[10,18]
assert all(len(reduced(r))>=10 for r in range(4,120,4))
assert [(r,len(reduced(r))) for r in range(1,120,2) if len(reduced(r))<18]==[(1,3),(3,5),(5,10),(7,15),(9,15)]
for k in range(3,100001):
    fac=small_factors(k)[0]
    v=fac.pop(2,0)
    tau=1
    for e in fac.values():tau*=1+2*e
    x,ok=count(k)
    assert ok
    if v:
        assert 10*tau<=x<=92*tau
        assert (x==92*tau)==(v>=4 and all(p==101 or p>=107 for p in fac))
    else:
        assert 18*tau-42<=x<=93*tau-90
        assert (x==93*tau-90)==all(p>=109 for p in fac)
print('PASS sharpness through 100000')
for n in [3,4,10,100,10000]:
    assert summatory_prism(n)==sum(count(k)[0] for k in range(3,n+1))
print('PASS convolution and fixed lengths')
