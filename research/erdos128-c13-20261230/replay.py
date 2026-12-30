"""Second check of cubic identities by direct evaluation on the degree-three simplex grid."""
from verify import *
from multiprocessing import Pool
def replay(d):
    G=[p for p,g in zip(P,acts) if image(g,d['heavy'])==tuple(d['heavy']) and (not d.get('reflection') or p[6]==6)]
    placements={}
    for w,r,*rest in d['terms']:
        if r<0 or r in placements:continue
        if r<52:
            p=P[r]
            B=[p[k] for k in (2,5,8,9,11,12)]
            j=p[6]
        else:
            k,j=divmod(r-52,13)
            B=[a for a in A[k] if a!=j]
        placements[r]=(B,j)
    assert d['degree']==3
    for t in combinations_with_replacement(V,3):
        total=0
        for p in G:
            x=[t.count(i) for i in p]
            L=[(2*sum(x[i] for i in s)-3)*(1 if k in d['heavy'] else -1) for k,s in enumerate(A)]
            L+=x+[6-5*sum(x[i] for i in s) for s in D]+[x[6]-x[7]]
            Q={}
            for r,(B,j) in placements.items():
                y=[2*x[i] if i in B else 0 for i in V]
                y[j]=3-sum(y)
                Q[r]=18-25*sum(y[i]*y[(i+k)%13] for i in V for k in (1,5))
            for w,r,*idx in d['terms']:
                if r<0:total-=2*w*L[idx[0]]*L[idx[1]]*L[idx[2]]
                else:total+=w*Q[r]*L[idx[0]]
        assert total==0
    return 1
if __name__=='__main__':
    with Pool(6) as pool:
        print(sum(pool.map(replay,json.load(open('ledger.json'))[1])),'cubic identities vanished on all 455 grid points')
