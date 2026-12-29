"""Exact pair frequencies along the 37/41 square line."""
from fractions import Fraction as F
from math import gcd,lcm,prod,isqrt
from pathlib import Path
import json
M=json.loads(Path(__file__).with_name('37.json').read_text())['odd_multipliers']

def groups(moduli):
    parts=[]
    for m in moduli:
        block=[m]
        for old in parts.copy():
            if gcd(m,lcm(*old))>1:
                parts.remove(old)
                block.extend(old)
        parts.append(sorted(block))
    return parts

def terms(block):
    d={1:1}
    for m in block:
        for n,v in list(d.items()):
            z=lcm(m,n)
            d[z]=d.get(z,0)-v
    return d

def local(block,h):
    d=terms(block)
    return sum(F(a*b,lcm(u,v)) for u,a in d.items() for v,b in d.items()
               if h%gcd(u,v)==0)

def primes(n):
    return [p for p in range(2,n+1) if n%p==0 and all(p%i for i in range(2,isqrt(p)+1))]

def profile(moduli):
    parts=groups(moduli)
    miss=prod(local(c,0) for c in parts)
    least=F(1)
    losses=[]
    for c in parts:
        period=lcm(*c)
        divisors=[1]
        for p in sorted(set(p for m in c for p in primes(m))):
            divisors += [p*d for d in divisors]
        assert max(divisors)==period
        table={d:local(c,d) for d in divisors}
        assert all(v>0 for v in table.values())
        assert all(table[a]<=table[b] for a in divisors for b in divisors if b%a==0)
        blockers=c if len(c)==1 else [gcd(u,w) for u in c for w in c if u<w and gcd(u,w)>1]
        assert all((v==table[1]) == all(d%m for m in blockers) for d,v in table.items())
        least*=table[1]
        losses.extend((1-v/table[period],period//d) for d,v in table.items() if d<period)
    loss,r=min(losses)
    assert 0<loss<1
    assert sum(v==loss for v,_ in losses)==1
    return dict(period=lcm(*moduli),components=len(parts),miss=miss,hit=1-miss,
                least_pair=1-2*miss+least,largest_proper_pair=1-miss-miss*loss,
                exceptional_divisor=r)

if __name__=='__main__':
    result=profile(M)
    for k,v in result.items():
        print(k,v,format(float(v),'.12f') if isinstance(v,F) else '')
