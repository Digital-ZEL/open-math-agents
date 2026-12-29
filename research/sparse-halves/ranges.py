"""Compute all necessary residual order and edge ranges for n <= 20."""
for n in range(4,22,2):
    k,b = n//2,n*n//50+1
    for d in range(1,k):
        t,r = n-1-d,k-d
        if d*(d-1)<t:
            continue
        floor = b
        for i in range(k,t+1):
            floor = (floor*i+i-3)//(i-2)
        valid = [m for m in range(floor,t*(d-1)//2+1)
                 if m*r*(r-1)+r*(t-1)*min(d*(d-1),t*d-2*m)>=b*t*(t-1)]
        if valid:
            print(n,d,t,min(valid),max(valid))
