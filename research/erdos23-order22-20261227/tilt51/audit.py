"""Independent full subset check of the literal Lean entries, including both late vertices."""
from pathlib import Path as P
import ast,hashlib,json,re,sys
def need(x,s):
 if not x:raise ValueError(s)
def audit(src,rows,inv):
 before=list(map(int,inv.split()))
 need(len(before)==len(set(before))==82251,'inventory')
 block=src.split('def entries : List Entry := [\n')[1].split(']\n')[0]
 lines=block.splitlines()
 need(len(lines)==len(rows)==51,'length')
 masks=set()
 for line,(n,m,s,t,c,v,p,q) in zip(lines,rows):
  g=re.fullmatch(r'⟨⟨\{([^}]+)\}, \{([^}]+)\}, \{([^}]+)\}, (\d+), (.+)⟩, (\d+), (\d+)⟩,?',line)
  need(g and n==13,'entry')
  edges=ast.literal_eval('['+g[1]+']')
  need(all(0<=i<j<11 for j,i in edges) and len(set(edges))==len(edges),'orientation')
  need(sum(1<<(j*(j-1)//2+i) for j,i in edges)==m and m not in masks,'mask')
  masks.add(m)
  need(s^t==2047 and s&t==0,'partition')
  for side,k in [(s,2),(t,3)]:
   need(list(map(int,g[k].split(',')))==[i for i in range(n) if side>>i&1],'side')
  need((v,p,q)==tuple(int(g[i]) for i in (4,6,7)) and p*q>0,'weights')
  need(c==sum((s>>i^s>>j)&1 for j,i in edges),'cross')
  pairs=[(1<<i)|(1<<j) for j,i in edges]
  worst=equal=0
  for J in range(1<<n):
   if any(J&x==x for x in pairs):continue
   a,b=[min((J&w).bit_count(),1+(J&~w).bit_count()) for w in (s,t)]
   worst=max(worst,p*a+q*b)
   equal=max(equal,a+b)
  need(worst<=v and (27-c)*(p+q)+8*v<18*(p+q),'margin')
  need(2*(27-c)+8*equal>=36,'equal weights also work')
 need(masks<=set(before),'membership')
 return dict(before=len(before),added=len(masks),remaining=len(set(before)-masks),input_sha256=hashlib.sha256(inv).hexdigest())
if __name__=='__main__':
 src=P('Tilt.lean').read_text()
 rows=json.load(open('rows.json'))
 inv=P(sys.argv[1]).read_bytes()
 print(json.dumps(audit(src,rows,inv),indent=2))
 for old,new,reason in [('(1, 0)','(0, 1)','orientation'),('⟩, 1, 2⟩','⟩, 2, 2⟩','weights')]:
  try:audit(src.replace(old,new,1),rows,inv)
  except ValueError as exc:
   if str(exc)!=reason:raise
  else:raise RuntimeError(reason)
  print('Rejected',reason,file=sys.stderr)
