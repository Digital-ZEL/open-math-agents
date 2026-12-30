from itertools import combinations_with_replacement
from verify import miss,turn,ports
C=[(2,7),(2,6,7),(3,4,6,7),(3,4,5,6,7)]
Y={turn(t,x,y) for t in ports for x in ports[t] for y in ports[t] if x!=y}
for n in range(1,20):
    for w in combinations_with_replacement(C,n):
        if n-w.count(C[0])<min(n//5,4):continue
        for y in Y:
            if n>=9 or C[-1] in w or y in (C[-1],(4,5,6,7)):
                assert not miss(w+(y,)), (w,y)
print('Exact costs checked through 19 prescribed turns')
