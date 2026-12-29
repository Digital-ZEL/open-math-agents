"""Find and reconstruct a certificate from the 5 and 65 growth rules."""
def growth_window(q,t):
    """Return (power of 5, power of 65) exponents or None if inconclusive."""
    if t < 7 or q < 6:
        return None
    m = (t+2)//3
    L, X = 80*m+256, 64*q+16*m
    low, high = (X-50)//(L+1)+1, (X+64)//L
    if high < max(low,1):
        return None
    a, p = 0, 1
    while p*5 <= high:
        a, p = a+1, p*5
    b = 0
    while True:
        if low <= p <= high:
            return a,b
        if not a:
            return None
        b, p = b+1, p*65
        while p > high and a:
            a, p = a-1, p//5

def pieces(q,t):
    """Lengths and starts of an ordered list of direct covers."""
    certificate = growth_window(q,t)
    if certificate is None:
        raise ValueError('outside the sufficient window')
    a,b = certificate
    m = (t+2)//3
    steps=[]
    for _ in range(b):
        q,d=divmod(q+40-5*t-m,65)
        if d<60 or (d==61 and 3*m-t==1):
            j,i=divmod(d,5) if d<60 else (11,6)
            steps.extend([(5,m+i),(13,t+j-8)])
        else:
            i,j=divmod(d-32-4*(3*m-t),13)
            steps.extend([(13,t+j-8),(5,m+i)])
    for _ in range(a):
        q,i=divmod(q-m,5)
        steps.append((5,m+i))
    if q not in (m+3,m+4):
        raise ValueError('bad seed')
    yield q,t
    for f,c in reversed(steps):
        new=f*q+c
        yield new-q,t+12*q
        q=new

if __name__=='__main__':
    import sys,json
    n,t=map(int,sys.argv[1:])
    if n<6 or n%2:raise ValueError('expected an even side from six')
    q=(n//2)**2
    print(json.dumps(dict(side=n,start=t,minimum=6*q,pieces=list(pieces(q,t)))))
