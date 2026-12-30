from verify import *
import frontier,quadratic
from multiprocessing import Pool
def test(q):
    h,t,pieces=q
    T=tuple(t)
    if T:
        assert len(T)==5 and len(set(T))==5 and any(set(T)<=set(A[k]) for k in h)
    assert [s for s,_ in pieces]==([1,-1] if T else [0])
    return sum(quadratic.audit(h,s,terms,T) for s,terms in pieces)
if __name__=='__main__':
    color_check()
    regions()
    assert all(tuple(p[i] for i in q) in P for p in P for q in P)
    rows=json.load(open('remaining.json'))
    frontier.audit(rows)
    need={tuple(h) for h,k,x in rows if k=='witness' and 7<=len(h)<=11}
    q,c=json.load(open('ledger.json'))
    for h,_,_ in q:need.remove(tuple(h))
    for d in c:need.remove(tuple(d['heavy']))
    assert not need and len(q)+len(c)==3051
    with Pool(6) as pool:
        count=sum(pool.map(test,q))
        out=pool.map(check,c)
    assert all(v==(455,1) for v in out)
    print('Quadratic',len(q),'split',sum(bool(t) for _,t,_ in q),'cubic',len(c))
    print('Checked',len(q)+len(c),'orbits',count+sum(v[0] for v in out),'coefficients')
