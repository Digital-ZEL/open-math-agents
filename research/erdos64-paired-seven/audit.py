from itertools import combinations_with_replacement as multisets
from regions import A,S,Y,Z,product,classify_regions
from suffix.verify import turn,ports,miss

B=[(2,7),(3,6),(4,5),(4,9,14),(5,8,10,13),(6,7,11,12),(6,8,9,10,12),(7,8,10,11)]
def sums(*words):
    s={0}
    for w in words:
        s={a+b for a in s for b in w}
    return s

def slack(w):
    return max(w)-2*min(w)

if __name__=='__main__':
    classify_regions()
    assert Y and set(Y)=={turn(t,x,y) for t in ports for x,y in product(ports[t],repeat=2) if x!=y}
    for w in Y+Z:
        assert any(set(b)<=set(w) for b in B)
        assert min(w)<=7 and max(b-a for a,b in zip(w,w[1:]))<=5
        assert slack(w)>=-3 and (slack(w)>=-1 or min(w)%3==1)
    for x,y in product(S,repeat=2):
        v=sums(x,y)
        assert set(range(min(v),max(v)+1-2*int(x==y==S[-1])))<=v
    for j,y in product(S,Y+Z):
        for n in range(13):
            assert not miss((j,y)+(A[0],)*n)
        for d in A[1:]:
            assert not miss((j,y,d))
            for a in A:
                v=sums(j,y,d,a)
                assert any(set(range(i,2*i))<=v for i in v if i>=5)
    for n in range(1,20):
        for w in multisets(A,n):
            if n<9 and A[3] not in w:continue
            if n>=9 and n-w.count(A[0])<n//5:continue
            v=sums(*w)
            for y in Z:
                assert any(p-i in v for p in [4,8,16,32,64,128] for i in y)
    print('Full cost sets passed')
