"""Lift one finite six-cycle cover to a certificate for every m >= 0."""
from collections import Counter
from math import lcm

def marks(row,T):
    if len(row)!=6:raise ValueError("six vertices required")
    return list(row)+[T+x+y for x,y in zip(row,row[1:]+row[:1])]

def progressions(rows,t):
    if not rows:raise ValueError("need a moving row")
    out=[]
    for row in rows:
        if len(row)!=6:raise ValueError("six vertices required")
        a,b,s=zip(*row,strict=True)
        out.extend(zip(marks(a,3*len(rows)),marks(b,t),marks(s,0)))
    if any(not s for a,b,s in out):raise ValueError("constant progression")
    return out

def difference(rows,f,t):
    lines=progressions(rows,t)
    L=lcm(*(s for a,b,s in lines))
    D=Counter()
    for j in range(L):
        D[0,j]+=1
        D[12*len(rows),12*f+j]-=1
    for a,b,s in lines:
        if s<0:a,b,s=a+s,b-s,-s
        for j in range(0,L,s):
            D[a,b+j]-=1
            D[a+s,b+j]+=1
    return L,{k:v for k,v in D.items() if v}

def window(rows,f,t):
    L,D=difference(rows,f,t)
    balance=Counter()
    for (h,c),v in D.items():balance[h,c%L]+=v
    if any(balance.values()):raise ValueError("unbalanced endpoints")
    A=min((c for h,c in D),default=0)
    B=max((c for h,c in D),default=L)-L
    if B<A:raise ValueError("empty window")
    return A,B

def sufficient_size(rows,f,t):
    A,B=window(rows,f,t)
    return 1+max(B-A,2*B-A+t,B-2*A-t)

def certify(rows,fixed,t):
    """Each fixed vertex is a pair (height, constant)."""
    L,D=difference(rows,len(fixed),t)
    rem=Counter(D)
    for row in fixed:
        a,b=zip(*row,strict=True)
        for h,c in zip(marks(a,3*len(rows)),marks(b,t)):
            rem[h,c]-=1
            rem[h,c+L]+=1
    return not any(rem.values())

def instantiate(rows,fixed,t,m):
    if m<0:raise ValueError("negative length")
    cycles=[[a*m+b+s*i for a,b,s in row] for row in rows for i in range(m)]
    cycles.extend([a*m+b for a,b in row] for row in fixed)
    return cycles

def check(cycles,T):
    counts=bytearray(12*len(cycles))
    for row in cycles:
        for x in marks(row,T):
            if x<0 or x>=len(counts) or counts[x]:return False
            counts[x]=1
    return all(counts)

def lift(rows,t,m,extra):
    """extra contains ordinary integer vertices. Reject unverified lifts."""
    if m<=0:raise ValueError("need a positive sample size")
    if not check(instantiate(rows,[],t,m)+extra,3*len(rows)*m+t):
        raise ValueError("invalid sample")
    A,_=window(rows,len(extra),t)
    def split(x):
        h=(x-A)//m
        return h,x-h*m
    fixed=[[split(x) for x in row] for row in extra]
    if not certify(rows,fixed,t):raise ValueError("sample does not certify this lift")
    return fixed
