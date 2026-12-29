"""Independent component checks by cyclic bit shifts."""
from cadence import *
if not __debug__:raise ValueError
assert len(set(M))==len(M)==54
assert all(gcd(m,82)==1 for m in M)
assert json.loads(Path(__file__).with_name('37.json').read_text())['half_side_moduli']==[41*m for m in M]
S=profile(M)
assert S['exceptional_divisor']==107
parts=groups(M)
assert len(parts)==51
assert sorted(c for c in parts if len(c)>1 or len(primes(c[0]))>1)==[[1363,3799,5029],[2257],[4309,5053]]
total=0
for c in parts:
    n=lcm(*c)
    # Index j represents u=2j+1. Set the low bit of one byte for each miss.
    raw=bytearray([1])*n
    for m in c:
        raw[m//2::m]=bytes(n//m)
    bits=int.from_bytes(raw,'little')
    for h in range(1,isqrt(n)+1):
        if n%h:continue
        for d in {h,n//h}:
            rotated=(bits>>(8*d))|(bits<<(8*(n-d)))
            assert (bits&rotated).bit_count()==local(c,d)*n
            total+=1
assert local([2257],1)==local([2257],37)<local([2257],2257)
assert local([4309,5053],31)>local([4309,5053],1)
assert local([1363,3799,5029],107)==local([1363,3799,5029],1)
assert prod(1-F(1,m) for m in M)!=S['miss']
print('PASS',total,'cyclic comparisons, largest component',max(lcm(*c) for c in parts))
