"""Symbolic proof of both label multisets for all four templates.

An exponent (a,h) represents a*q+h. The coefficients below are those
remaining after multiplication by 1-X^2. No evaluations of q are used.
"""
from collections import Counter
from odd_bridge import PATTERNS, require


def add(x,y):
    return x[0]+y[0],x[1]+y[1]


def scale(v,x):
    return v*x[0],v*x[1]


def columns(row,edges):
    return [add(x,y) for x,y in zip(row,row[1:]+row[:1])] if edges else row


def identity(pattern,parity,edges):
    b,base,fixed = PATTERNS[pattern,parity]
    require(b%2==parity and len(fixed)==b+2 and
            all(len(row)==6 for row in [base]+fixed),"row count or parity")
    A,B,C,D,E,F = base
    require(F==add(C,(0,1)) and add(A,B)==add(add(D,E),(0,1)), "splice assumptions")
    coeff = Counter()
    def point(x,sign):
        coeff[x]+=sign
        coeff[add(x,(0,2))]-=sign
    def interval(lo,hi,sign):
        for h in (0,1):
            coeff[add(lo,(0,h))]+=sign
            coeff[add(hi,(0,h))]-=sign
    def run(x,delta,length):
        if delta<0:
            x = add(x,scale(delta,add(length,(0,-1))))
            delta = -delta
        require(delta in (1,2), "progression step")
        if delta==1:
            interval(x,add(x,length),1)
        else:
            coeff[x]+=1
            coeff[add(x,scale(2,length))]-=1
    steps = columns([(0,d) for d in (1,1,-2,1,1,-2)],edges)
    for x,(_,delta) in zip(columns(base,edges),steps,strict=True):
        run(x,delta,(1,-2))
        run(add(x,(delta,0)),delta,(1,0))
    for row in fixed:
        for x in columns(row,edges):
            point(x,1)
    m = (2,b)
    if edges:
        low = add(scale(3,m),(0,pattern-3))
        high = add(scale(9,m),(0,pattern))
        gap = add(scale(4+2*pattern,m),(0,pattern-3))
        interval(low,gap,-1)
        interval(add(gap,(0,3)),high,-1)
    else:
        interval((0,0),scale(6,m),-1)
    require(all(v==0 for v in coeff.values()),"nonzero symbolic remainder")
    return len(coeff)


def verify():
    require(set(PATTERNS)=={(k,p) for k in range(2) for p in range(2)},"template index")
    for k,p in sorted(PATTERNS):
        print("Pattern",k,"parity",p,"distinct exponent pairs for vertices and edges:",
              identity(k,p,False),identity(k,p,True))
    print("All eight symbolic identities and all splice hypotheses passed.")


if __name__ == "__main__":
    verify()
