"""Enumerate every pairwise-intersecting family directly, independent of search."""
from verify import A,acts,image,forms,Path,json,Counter
from construct import weights,E

def families(prefix=(),start=0):
    if len(prefix)>=7:yield prefix
    for k in range(start,len(A)):
        if all(set(A[k])&set(A[j]) for j in prefix):
            yield from families((*prefix,k),k+1)

def audit(rows):
    unseen=set(families())
    tally=Counter()
    for h,kind,x in rows:
        h=tuple(h)
        orbit={image(g,h) for g in acts}
        assert min(orbit)==h and orbit<=unseen
        unseen.difference_update(orbit)
        L=forms(h)
        assert all(type(i)==int and i>=0 for i in x)
        if kind=='excluded':
            assert len(x)==len(L) and sum(x)>0
            assert all(sum(a*b for a,b in zip(x,col))==0 for col in zip(*L))
        else:
            assert kind=='witness' and len(x)==13
            assert all(sum(a*b for a,b in zip(x,row))>0 for row in L)
        tally[len(h),kind]+=1
    assert not unseen
    return tally
if __name__=='__main__':
    rows=json.loads(Path('remaining.json').read_text())
    tally=audit(rows)
    for n in sorted(set(k for k,_ in tally)):
        print(n,tally[n,'witness'],'interior examples,',tally[n,'excluded'],'excluded')
    misses=[]
    for h,kind,m in rows:
        if kind!='witness':continue
        try:w=weights(m)
        except ValueError:misses.append(h);continue
        z=[a*b for a,b in zip(m,w)]
        assert 2*sum(z)==sum(m) and all(0<=a<=1 for a in w)
        assert 50*sum(z[i]*z[j] for i,j in E)<=sum(m)**2
    print('Representative inputs only. Inconclusive cases',misses)
