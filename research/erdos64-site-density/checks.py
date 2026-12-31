"""Independent finite models. No asymptotic routing is assumed here."""
from itertools import product, combinations

def power(n):
    return n > 0 and n & (n-1) == 0

def models(m,c,ring):
    count = peak = 0
    sites = []
    def visit(start):
        nonlocal count, peak
        count += 1
        peak = max(peak,len(sites))
        mod = c if ring else c+2*m-2
        marks = [(i+t)%mod for i,b in sites for t in (b,2*m-b)]
        assert len(set(marks)) == 2*len(sites) <= mod
        for j in range(start,c):
            for a in range(1,m//2+1):
                if any(abs(a-b)==d or a+b+d==2*m for i,b in sites
                       for d in ((j-i,c-j+i) if ring else (j-i,))):
                    continue
                sites.append((j,a))
                visit(j+1)
                sites.pop()
    visit(0)
    return count,peak

for m in (2,4,8):
    for ring in (False,True):
        print(m,'circle' if ring else 'line',models(m,2*m if ring else min(2*m,9),ring))
# Below the circumference threshold all three direct sites on a triangle
# actually make a four-cycle, so test a genuine example with longer arms.
def legal(c,sites):
    return all(not power(a+b+d) for (i,a),(j,b) in combinations(sites,2)
               for d in (j-i,c-j+i))
assert legal(3,[(i,4) for i in range(3)]) # m=8, sums 9,10
assert not legal(16,[(i,4) for i in range(9)])
assert legal(16,[(i,4) for i in range(8)])
for m in (2,4,8,16,32,64):
    assert not power(6*m) and legal(6*m,[(i,m//2) for i in range(6*m) if i//m%2==0])
# Check forest separator reasoning for all connected labelled simple graphs
# through order five, assigning varying positive weights to edge interiors.
def components(vertices,edges):
    left=set(vertices)
    while left:
        part={left.pop()}
        while True:
            new={v for e in edges if part.intersection(e) for v in e if v in left}
            if not new:break
            left-=new
            part|=new
        yield part
cases=fallback=0
for n in range(2,6):
    V=set(range(n))
    pairs=list(combinations(range(n),2))
    for flags in product(range(2),repeat=len(pairs)):
        E=[e for e,t in zip(pairs,flags) if t]
        if len(list(components(V,E)))!=1: continue
        W={e:1+(3*e[0]+e[1])%4 for e in E}
        total=n+sum(W.values())
        for mask in range(1<<n):
            U={i for i in V if mask>>i&1}
            F=[e for e in E if set(e)<=U]
            if len(F)+len(list(components(U,F)))!=len(U):continue
            def works(x):
                A=U-set(x)
                return all(2*(len(C)+sum(W[e] for e in E if C.intersection(e)))<=total
                           for C in components(A,E))
            choices=[()]+[(x,) for x in U]
            if not any(works(x) for x in choices):
                if not fallback:print("two poles needed",V,W,U)
                fallback+=1
                assert any(works(e) for e in F)
            cases+=1
print('forest cases',cases,'two poles',fallback)
