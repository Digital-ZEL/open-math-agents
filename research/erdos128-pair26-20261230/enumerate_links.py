"""Complete the two C13 blocks subject to the full-vertex deficit constraints."""
from itertools import combinations
from collections import Counter
from pair import H,V,core

def internal(s):
    return sum(i in s and j in s for i,j in H)

sets={k:[s for s in combinations(V,k) if internal(s)==0] for k in (3,4)}
def patterns(d):
    return sorted({min(tuple(sorted((a*i+b)%13 for i in s))
                       for a in (1,5,8,12) for b in V)
                   for s in combinations(V,d)})

def masks(R,C):
    for i in V:
        need=len(R)-1-sum((j-i)%13 in (1,5,8,12) for j in R)
        yield [sum(1<<j for j in s) for s in sets[3 if i in R else 4]
               if i in R or sum(j in C for j in s)>=need]

def generate(R,C,cap):
    rows=list(masks(R,C))
    cols=list(masks(C,R))
    order=sorted(V,key=lambda i:len(rows[i])) if len(R)>1 else list(V)
    # Convert the column constraints to prefix lookup tables in the chosen order.
    tables=[]
    for k,i in enumerate(order):
        tab=[]
        for j in V:
            bits=[0,0]
            for l,r in enumerate(rows[i]):bits[r>>j&1]|=1<<l
            choices={}
            for c in cols[j]:
                prefix=sum(((c>>u)&1)<<l for l,u in enumerate(order[:k]))
                choices[prefix]=choices.get(prefix,0)|bits[c>>i&1]
            tab.append(choices)
        tables.append(tab)
    values=[0]*13
    cmask=sum(1<<j for j in C)
    def rec(k,prefix,budget):
        if k==13:
            yield tuple(values)
            return
        i=order[k]
        ok=(1<<len(rows[i]))-1
        for j in V:
            ok&=tables[k][j].get(prefix[j],0)
            if not ok:return
        while ok:
            l=(ok&-ok).bit_length()-1
            ok&=ok-1
            r=rows[i][l]
            left=budget-((r&cmask).bit_count() if i in R else 0)
            if left<0:continue
            values[i]=r
            yield from rec(k+1,[v+(((r>>j)&1)<<k) for j,v in enumerate(prefix)],left)
    yield from rec(0,[0]*13,cap)

def run():
    assert len(H)==26 and all(internal(s) for s in combinations(V,5))
    assert all((j-i)%13 in (1,5,8,12) or any(
        (k-i)%13 in (1,5,8,12) and (k-j)%13 in (1,5,8,12) for k in V)
        for i,j in combinations(V,2))
    for d in range(1,6):
        cap=(14*d-(26-2*d)*(d-1))//2
        count=Counter()
        pats=patterns(d)
        for k,R in enumerate(pats):
            for C in pats[k:]:
                free=cap-internal(R)-internal(C)
                if free<0:continue
                count['pairs']+=1
                for rows in generate(R,C,free):
                    s=set(core(rows))
                    assert len(s)==13
                    e=internal(s)+internal({i-13 for i in s if i>=13})
                    e+=sum(i in s and j+13 in s and (rows[i]>>j&1) for i in V for j in V)
                    assert e<=13
                    count['links']+=1
        print(d,cap,len(pats),count['pairs'],count['links'],flush=True)
        assert count['links']==[7048,488,0,0,0][d-1]
if __name__=='__main__':run()
