"""Find an optimal visible column set for the Duo cross-edge budget."""
import argparse,json
from erdos23_budget import evaluate

def select(n,k,m):
    baseline=evaluate(n,k,m,[])
    d=baseline['cap']
    t=n-k
    adj=[0]*k
    for i in range(k):
        row=(m>>(i*(i-1)//2))&((1<<i)-1)
        adj[i]|=row
        while row:
            b=row&-row
            adj[b.bit_length()-1]|=1<<i
            row-=b
    independent=[0]
    useful=[]
    for i in range(k):
        spare=d-adj[i].bit_count()
        if spare==0 or any(not adj[j]&((2<<i)-1) for j in range(i+1,k)):
            continue
        independent += [x|(1<<i) for x in independent if not x&adj[i]]
        # Removing i lowers the largest neighborhood by at most one.
        if spare<t: useful.append((i,spare))
    best=(baseline['budget'],0,())
    def visit(start,mask,price,columns):
        nonlocal best
        if price>=best[0]:return
        width=max((s&~mask).bit_count() for s in independent)
        best=min(best,(price+t*width,len(columns),columns))
        for j in range(start,len(useful)):
            i,cost=useful[j]
            visit(j+1,mask|1<<i,price+cost,columns+(i,))
    visit(0,0,0,())
    result=evaluate(n,k,m,best[2]) if best[2] else baseline
    if result['budget']!=best[0]:raise ValueError('budget mismatch')
    return dict(columns=list(best[2]),baseline=baseline['budget'],**result)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for field in ('order','depth','mask'):p.add_argument(field,type=int)
    a=p.parse_args()
    print(json.dumps(select(a.order,a.depth,a.mask)))
