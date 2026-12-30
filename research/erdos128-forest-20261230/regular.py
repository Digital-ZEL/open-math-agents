from verify import *
if not __debug__:raise RuntimeError("enable assertions")
def mask(t):return sum(1<<i for i in t)
M=list(map(mask,D))
def perm(p,r):return mask(p[i] for i in V if r>>i&1)
maps=[{r:perm(p,r) for r in M} for p in P]
def generate():
    # Rows arranged in numerical order. Each column prefix must extend to D.
    prefixes=[{r%2**i for r in M} for i in range(14)]
    def rec(rows,cols,stab):
        i=len(rows)
        if i==13:
            yield rows
            return
        for r in M:
            if any(c+(((r>>j)&1)<<i) not in prefixes[i+1] for j,c in enumerate(cols)):continue
            if any(p[r]<r for p in stab):continue
            new=[c+(((r>>j)&1)<<i) for j,c in enumerate(cols)]
            yield from rec(rows+[r],tuple(new),[p for p in stab if p[r]==r])
    yield from rec([],tuple([0]*13),maps)
