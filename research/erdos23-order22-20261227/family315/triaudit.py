"""Check the literal cuts against every independent subset, including late vertices."""
import ast,hashlib,json,re,sys
from pathlib import Path as P
def need(b,msg):
 if not b:raise ValueError(msg)
def audit(src,rows,folder):
 output={}
 need(len(rows)==120,'size')
 for n,expected,count in [(14,92643,120)]:
  raw=(folder/f'next{n}.txt').read_bytes()
  inv=list(map(int,raw.split()))
  before=set(inv)
  need(len(before)==len(inv),'duplicates')
  need(len(before)==expected,'inventory')
  block=src.split(f'namespace LastThree\n')[1].split('def cases14 : List Late14.Entry := [\n')[1].split(']\n')[0]
  lines=block.splitlines()
  entries=[r for r in rows if r[0]==n]
  need(len(lines)==len(entries)==count,'count')
  for line,(_,m,s,t,c,v,p,q) in zip(lines,entries):
   g=re.fullmatch(r'⟨⟨\{([^}]+)\}, \{([^}]+)\}, \{([^}]+)\}, (\d+), (.+)⟩, (\d+), (\d+)⟩,?',line)
   need(g,'entry')
   edges=ast.literal_eval('['+g[1]+']')
   need(all(0<=i<j<11 for j,i in edges) and len(set(edges))==len(edges),'orientation')
   need(m in before and sum(1<<(j*(j-1)//2+i) for j,i in edges)==m,'membership')
   before.remove(m)
   need(0<s<2048 and 0<t<2048 and s!=t and s^t==2047,'side conditions')
   for w,k,z in [(s,2,c),(t,3,c)]:
    need(list(map(int,g[k].split(',')))==[i for i in range(n) if w>>i&1],'side')
    need(sum((w>>i^w>>j)&1 for j,i in edges)==z,'crossing')
   need((v,p,q)==tuple(int(g[i]) for i in (4,6,7)) and min(p,q)>0,'weights')
   pairs=[(1<<i)|(1<<j) for j,i in edges]
   worst=0
   for J in range(1<<n):
    if any(J&x==x for x in pairs):continue
    a,b=[min((J&w).bit_count(),1+(J&~w).bit_count()) for w in (s,t)]
    worst=max(worst,p*a+q*b)
   # Direct worst-case internal cost, allowing even infeasible extra edges.
   def bill(i,j):
    return sum(w for side,w in [(s,p),(t,q)] if (side>>i&1)==(side>>j&1))
   from itertools import combinations
   internal=list(combinations(range(11,n),2))
   cross=sorted((bill(i,j) for j in range(11,n) for i in range(11)),reverse=True)
   base=sum(bill(i,j) for j,i in edges)
   gap=28-len(edges)
   need(gap>=3,'edge cap')
   def amount(K):
    return base+sum(bill(i,j) for i,j in K)+sum(cross[:gap-len(K)])
   price=max(amount(K) for r in range(3) for K in combinations(internal,r))
   need(price==(p+q)*(28-c)-min(p,q)*(gap-2),'joint')
   need(worst==v and price+7*v<18*(p+q),'margin')
   need(amount(internal)+7*v>=18*(p+q),'triangle assumption unnecessary')
  output[n]=dict(added=count,remaining=len(before),input_sha256=hashlib.sha256(raw).hexdigest())
 return output
if __name__=='__main__':
 src=P('TriangleCut.lean').read_text()
 rows=json.load(open('trirows.json'))
 args=(rows,P(sys.argv[1]))
 print(json.dumps(audit(src,*args),indent=2))
 for old,new,reason in [('(1, 0)','(0, 1)','orientation'),('⟩, 1, 1⟩','⟩, 2, 2⟩','weights')]:
  try:audit(src.replace(old,new,1),*args)
  except ValueError as exc:
   if str(exc)!=reason:raise
  else:raise RuntimeError(reason)
  print('Rejected',reason,file=sys.stderr)
