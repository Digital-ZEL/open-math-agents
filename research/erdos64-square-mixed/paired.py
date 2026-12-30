from first import legal,Counter
def conflict(R,F,a,b,ap,bp):
 # A ports ap (0,2) linked to B bp (0,3)
 def more(r,e,k,x,used):
  for i in range(len(r)+1):
   if i in used or i<len(r) and r[i]!=k:continue
   for u in range(k) if i<len(r) else [0]:
    y=9*i+u
    f=e if (x,y) in e or (y,x) in e else e+[(x,y)]
    s=r if i<len(r) else r+(k,)
    if legal(f,s):
     for h in [1,-1] if i<len(r) else [1]:
      yield s,f,y,h,used|{i}
 def path(r,e,start,end,used):
  for s,g,y,h,U in more(r,e,7,start,used):
   for t,l,z,j,V in more(s,g,9,9*(y//9)+(y%9+h)%7,U):
    u=9*(z//9)+(z%9+2*j)%9
    f=l if (u,end) in l or (end,u) in l else l+[(u,end)]
    if legal(f,t):yield t,f,V
 for d,w in [(6,4),(7,5)]:
  for s,g,u in path(R,F,9*b+bp(4),9*a+ap(d),{a,b}):
   for t,l,v in path(s,g,9*b+bp(8),9*a+ap(w),u):
    yield t,l

checks=Counter()
def safe(R,F,a,b,x,y):
 assert R[a] in (7,9) and R[b]==9 and (y-x)%9 in (3,6)
 assert all((p,q) in F or (q,p) in F for p,q in [(9*a,9*b+x),(9*a+2,9*b+y)])
 checks[R[a]]+=1
 if R[a]==9:
  assert len(R)<=8
  assert not any(conflict(R,F,a,b,lambda v:v,lambda v:(x+v*(1 if (y-x)%9==3 else -1))%9))
