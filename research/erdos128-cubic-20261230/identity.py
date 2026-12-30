"""Independent integer expansion of a cubic sparse-half certificate. Python 3.10+."""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from math import factorial
if not __debug__:raise RuntimeError('enable assertions')
V=range(13)
H=[(i,j) for i,j in combinations(V,2) if j-i in (1,5,8,12)]
def inside(s):return [(i,j) for i,j in H if i in s and j in s]
A=[s for s in combinations(V,6) if len(inside(s))==2]
P=[tuple((a*i+b)%13 for i in V) for a in [1,5,8,12] for b in V]
S=(2,5,8,9,11,12)
j=6
W={15:18564,17:34008,22:38350,26:4784,29:29588,37:30472}
R={(0,13,24):676325,(0,28,33):231725,(13,14,36):306150,(13,22,23):71175,(13,22,31):285675}
def verify(target=632):
    assert len(P)==len(set(P))==52 and len(A)==26 and sum(W.values())==155766
    assert S in A and tuple(i for i in V if i not in S and i!=j) in A
    assert inside(S)==[(8,9),(11,12)]
    assert inside(S+(j,))==[(5,6),(6,11),(8,9),(11,12)]
    coeff=Counter()
    for p in P:
        assert sorted(p)==list(V) and {tuple(sorted((p[a],p[b]))) for a,b in H}==set(H)
        def add(k,*forms):
            for triple in product(*forms):
                (a,x),(b,y),(c,z)=triple
                coeff[tuple(sorted((a,b,c)))]+=k*x*y*z
        n=[(i,1) for i in V]
        L=[[(p[i],1)] for i in V]+[[(p[i],-1 if i in s else 1) for i in V] for s in A]
        w=[(p[i],sum(k*(-1 if i in A[t-13] else 1) for t,k in W.items())) for i in V]
        add(1,w,n,n)
        add(-50,w,L[8],L[9])
        add(-50,w,L[11],L[12])
        add(-25,w,L[A.index(S)+13],L[5]+L[11])
        for (a,b,c),k in R.items():add(-k,L[a],L[b],L[c])
    for t in combinations_with_replacement(V,3):
        multiplicity=6
        for v in Counter(t).values():multiplicity//=factorial(v)
        if coeff[t]!=52*target*multiplicity:raise ValueError((t,coeff[t],52*target*multiplicity))
    assert len(coeff)==455
    return len(coeff)
if __name__=='__main__':
    print(verify(),'cubic coefficients verified')
    try:verify(633)
    except ValueError as err:print('rejected changed constant',err)
    else:raise AssertionError
