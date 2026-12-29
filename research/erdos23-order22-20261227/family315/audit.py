"""Bind Lean entries, positive and dual witnesses, and the original inventories."""
import ast,hashlib,json,re,sys,subprocess as sp
from collections import Counter
from pathlib import Path as P

def need(x,why):
 if not x:raise ValueError(why)

def positive(src,rows):
 lines=src.split('def entries : List (Cert 13) := [\n')[1].split(']\n')[0].splitlines()
 need(len(rows)==len(lines)==195,'size')
 for line,(m,cuts) in zip(lines,rows):
  g=re.fullmatch(r'⟨⟨\{([^}]+)\}, (.+), \(fun S => (.+)\), (\d+), (.+)⟩, (\d+)⟩,?',line)
  need(g,'syntax')
  edges=ast.literal_eval('['+g[1]+']')
  need(all(0<=i<j<11 for j,i in edges) and len(set(edges))==len(edges),'orientation')
  need(m==sum(1<<(j*(j-1)//2+i) for j,i in edges),'edge mask')
  need(len(set(s for s,w in cuts))==len(cuts) and all(0<s<2048 and 0<w<=10000 for s,w in cuts),'cuts')
  def side(s):return '{'+','.join(str(i) for i in range(11) if s>>i&1)+'}'
  need(g[2]=='{'+','.join(side(s) for s,w in cuts)+'}','sides')
  need(g[3]==''.join(f'if S = {side(s)} then {w} else ' for s,w in cuts)+'0','weights')
  pairs=[(1<<j)|(1<<i) for j,i in edges]
  old=sum(w*(27-sum((s>>j^s>>i)&1 for j,i in edges)) for s,w in cuts)
  worst=max(sum(w*min((s&J).bit_count(),1+(J&~s).bit_count()) for s,w in cuts)
    for J in range(8192) if not any(J&x==x for x in pairs))
  def bill(i,j):
   return sum(w for s,w in cuts if (s>>i&1)==(s>>j&1))
  base=sum(bill(i,j) for j,i in edges)
  late=sorted((bill(i,j) for j in range(11,13) for i in range(j)),reverse=True)
  k=27-len(edges)
  need(0<=k<=len(late),'size')
  t=int(g[6])
  cost=base+sum(late[:k])
  need(cost==base+k*t+sum(max(0,x-t) for x in late),'threshold')
  need(old+8*worst>=18*sum(w for s,w in cuts),'previous bound')
  if m==213201903977547:print('first',base,k,late[:k],cost,old,worst,file=sys.stderr)
  need(worst<=int(g[4]) and cost+8*int(g[4])<18*sum(w for s,w in cuts),'price')

if __name__=='__main__':
 src=P('FamilyCut.lean').read_text()
 rows=json.load(open('rows.json'))
 positive(src,rows)
 for x,y,why in [('(1, 0)','(0, 1)','orientation'),('then 4 else','then 1 else','weights'),('⟩, 7⟩','⟩, 0⟩','threshold')]:
  try:positive(src.replace(x,y,1),rows)
  except ValueError as exc:
   if str(exc)!=why:raise
  else:raise ValueError('accepted mutation')
  print('Rejected',why,file=sys.stderr)
 folder=P(sys.argv[1])
 out={}
 for n,size in [(13,81958),(14,92643)]:
  data=(folder/f'next{n}.txt').read_bytes()
  inv=list(map(int,data.split()))
  done=[m for m,_ in rows] if n==13 else []
  need(len(inv)==len(set(inv))==size and len(set(done))==len(done) and set(done)<=set(inv),'inventory')
  out[n]=dict(added=len(done),remaining=size-len(done),sha256=hashlib.sha256(data).hexdigest())
 print(json.dumps(dict(inventory=out,sizes=Counter(len(c) for m,c in rows)),indent=2))
