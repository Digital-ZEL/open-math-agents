"""Integer implementation of the swap-pruned tree, with the same label convention as Lean."""
from itertools import combinations
from functools import cache
@cache
def swaps(k):
    out=[]
    for i,j in combinations(range(k),2):
        p=list(range(k));p[i],p[j]=j,i
        out.append([(p[u],p[v],u,v) for u in range(k) for v in range(u)
                    if {u,v}!={p[u],p[v]}])
    return out
def maximal(A):
    for move in swaps(len(A)):
        for i,j,u,v in move:
            d=((A[i]>>j)&1)-((A[u]>>v)&1)
            if d>0:return False
            if d<0:break
    return True
def tree(n,a):
    def walk(A,m):
        k=len(A)
        if k==n:
            yield sum((row&((1<<i)-1))<<(n*i) for i,row in enumerate(A))
            return
        for mask in range(1<<k):
            d=mask.bit_count()
            left=n-k-1
            if d>=a or m+d>27 or m+d+left*(a-1)<18:continue
            B=A.copy()
            t=mask
            while t:
                b=t&-t;i=b.bit_length()-1;t-=b
                if B[i]&mask or B[i].bit_count()+1>=a:break
                B[i]|=1<<k
            else:
                B.append(mask)
                if maximal(B):yield from walk(B,m+d)
    return sorted(walk([],0))
if __name__=='__main__':print(tree(9,7))
