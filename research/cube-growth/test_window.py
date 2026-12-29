from window import growth_window,pieces
from trees import choices

def check(q,t):
    rows=list(pieces(q,t))
    prefix=0
    for size,start in rows:
        assert start==t+12*prefix and start in {a for a,_ in choices(size)}
        prefix+=size
    assert prefix==q

count=0
for t in range(7,107):
    m=(t+2)//3
    for seed in (m+3,m+4):
        for d in range(65):
            q=65*seed+5*t+m+d-40
            if growth_window(q,t):
                check(q,t)
                count+=1
    for x,y in ((0,0),(1,0),(0,1),(2,3),(5,8),(17,0)):
        p=5**x*65**y
        q=(p*(80*m+256)-16*m)//64
        check(q,t)
        count+=1
assert growth_window(676,2001) is None
assert list(pieces(11449,73))==[(29,73),(141,421),(2114,2113),(9165,27481)]
print(count,'verified decompositions, including mixed orders and large exponents')
# Exceptional remainder 61 with 3m-t=1 after two expansions.
assert growth_window(32759,8)==(0,2)
assert (32759+40-5*8-3)%65==61
check(32759,8)
assert list(pieces(32759,8))[-2:]==[(6047,6044),(26209,78608)]
print('Exceptional remainder 61 passed.')
