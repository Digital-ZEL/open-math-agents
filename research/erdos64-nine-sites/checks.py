from collections import Counter
def run(m):
    options=[{1}]+[{i,t-i} for t in [4,8,16,32,64] if t<=m for i in range(2,t//2+1)]
    options=[s for s in options if not any(t<s for t in options)]
    C=Counter()
    def visit(A):
        C[len(A)]+=1
        if len(A)==3*m:return A
        for B in options:
            if any(x+y+len(A)-i in (4,8,16,32,64,128,256) for i,D in enumerate(A) for x in D for y in B):continue
            z=visit(A+[B])
            if z:return z
    assert visit([]) is None
    assert max(C)==m
    print("threshold, maximum length, prefixes",m,max(C),sum(C.values()))
run(4)
run(8)
run(16)
from itertools import product,combinations
def independent(n):
    def ok(w):
        return all(x+y+j-i not in (4,8,16) for j,b in enumerate(w)
                   for i in range(j) for x in w[i] for y in b)
    return [w for w in product(((1,),(2,),(4,),(3,5)),repeat=n) if ok(w)]
assert independent(9)==[]
assert independent(8)==[((4,),(4,),(1,),(4,),(4,),(1,),(4,),(4,)),((4,),)*8]
print('independent eight and nine checks passed')
count=0
for g in (12,24,40,48,80):
    for w,j,l in combinations(range(g,11*g,g),3):
        for i in range(1,w):
            for b in (2**e for e in range(3,11)):
                left=i+l-j
                right=w-i+j-w
                assert (left+right+b+2*j-l-b)%(2*g)==0
                count+=1
assert pow(2,4,48)==16 and pow(2,5,48)==32 and pow(2,6,48)==16
print('opposite routes and signed switch',count)
