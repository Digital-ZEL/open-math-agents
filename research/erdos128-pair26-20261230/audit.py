"""Check all ordered pairs of five deficient labels without symmetry reduction."""
from itertools import combinations
from functools import lru_cache
V=range(13)
N=[sum(1<<((i+d)%13) for d in (1,5,8,12)) for i in V]
def edges(x):
    return sum((x&N[i]).bit_count() for i in V if x>>i&1)//2
D=[m for m in range(8192) if m.bit_count()==4 and not edges(m)]
@lru_cache(None)
def candidates(c,k):
    return [m for m in D if (m&c).bit_count()>=k]
def search(r,c):
    # Only assign full rows. Each full column must still have a possible mask.
    rows=[i for i in V if not r>>i&1]
    opts={i:candidates(c,4-(r&N[i]).bit_count()) for i in rows}
    cols={j:candidates(r,4-(c&N[j]).bit_count()) for j in V if not c>>j&1}
    rows.sort(key=lambda i:len(opts[i]))
    def extend(h,prior,cols):
        if h==len(rows):return True
        i=rows[h]
        for m in opts[i]:
            if any(m&v and (N[i]>>k&1) for k,v in prior):continue
            new={}
            for j,L in cols.items():
                new[j]=[v for v in L if (v>>i&1)==(m>>j&1)]
                if not new[j]:break
            else:
                if extend(h+1,prior+[(i,m)],new):return True
        return False
    return extend(0,[],cols)
if __name__=='__main__':
    A=[m for m in range(8192) if m.bit_count()==5 and edges(m)<=2]
    left=[(r,c) for r in A for c in A if edges(r)+edges(c)<=3]
    survivors=sum(search(r,c) for r,c in left)
    print(len(left),survivors)
    if (len(left),survivors)!=(36504,0):raise ArithmeticError("audit")
