from math import isqrt
from subprocess import check_output
def f(x):return x//2 if x%2==0 else x+(1+isqrt(x))**2
def walk(n):
 q=isqrt(n)
 x=n
 for i in range(1,1000001):
  x=f(x)
  if 0<x<q*q or n<x<(q+2)**2:return i,x
 raise ValueError(n)
def reference(lo,hi):
 pred={f(i) for i in range(1,hi+1,2)}
 down=up=total=m=s=w=0
 for n in range(lo,hi+1):
  q=isqrt(n)
  if n%2 and q>=5 and q%2 and isqrt(f(n))%2 and n not in pred:
   i,x=walk(n)
   if x<n:down+=1
   else:up+=1
   total+=i
   if i>m:m,s,w=i,n,x
 return [lo,hi,down,up,total,m,s,w]
def test():
 for a,b in [(1,1),(1,24),(23,27),(26,44),(1000,9999),(1,1000001),(30112,48990),(128,404),(49,99),(41,214)]:
  got=list(map(int,check_output(['./escape',str(a),str(b)]).strip().split(b',')))
  want=reference(a,b)
  assert got==want,(got,want)
 print('direct reference verified',flush=True)
if __name__=='__main__':test()
