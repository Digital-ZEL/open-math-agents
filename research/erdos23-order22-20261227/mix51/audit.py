"""Bind Lean entries, positive and dual witnesses, and the original inventories."""
import ast,hashlib,json,re,sys,subprocess as sp
from collections import Counter
from pathlib import Path as P

def need(x,why):
 if not x:raise ValueError(why)

def positive(src,rows):
 lines=src.split('def entries : List (Entry 13) := [\n')[1].split(']\n')[0].splitlines()
 need(len(rows)==len(lines)==51,'size')
 for line,(m,cuts) in zip(lines,rows):
  g=re.fullmatch(r'⟨\{([^}]+)\}, (.+), \(fun S => (.+)\), (\d+), (.+)⟩,?',line)
  need(g,'syntax')
  edges=ast.literal_eval('['+g[1]+']')
  need(all(0<=i<j<11 for j,i in edges) and len(set(edges))==len(edges),'orientation')
  need(m==sum(1<<(j*(j-1)//2+i) for j,i in edges),'edge mask')
  need(len(set(s for s,w in cuts))==len(cuts) and all(0<s<2048 and 0<w<=10000 for s,w in cuts),'cuts')
  def side(s):return '{'+','.join(str(i) for i in range(11) if s>>i&1)+'}'
  need(g[2]=='{'+','.join(side(s) for s,w in cuts)+'}','sides')
  need(g[3]==''.join(f'if S = {side(s)} then {w} else ' for s,w in cuts)+'0','weights')
  pairs=[(1<<j)|(1<<i) for j,i in edges]
  cost=sum(w*(27-sum((s>>j^s>>i)&1 for j,i in edges)) for s,w in cuts)
  worst=max(sum(w*min((s&J).bit_count(),1+(J&~s).bit_count()) for s,w in cuts)
    for J in range(8192) if not any(J&x==x for x in pairs))
  need(worst<=int(g[4]) and cost+8*int(g[4])<18*sum(w for s,w in cuts),'price')

def verify(folder):
 rows=json.load(open('rows.json'))
 src=P('MixCut.lean').read_text()
 positive(src,rows)
 for old,new,why in [('(1, 0)','(0, 1)','orientation'),('then 3 else','then 2 else','weights')]:
  try:positive(src.replace(old,new,1),rows)
  except ValueError as e:
   if str(e)!=why:raise
  else:raise ValueError('accepted mutation')
  print('Rejected',why,file=sys.stderr)
 for j,code in [(2047,6),(0,7)]:
  p=sp.run(['./verify'],input=f'D 13 497958235702347 {j} 1\n'.encode(),capture_output=True)
  need(p.returncode==code,'dual mutation')
  print('Rejected dual sample',j,file=sys.stderr)
 result={}
 for n,count in [(13,82184),(14,92706)]:
  inv=(folder/f'next{n}.txt').read_bytes()
  keys=list(map(int,inv.split()))
  need(len(keys)==len(set(keys))==count,'inventory')
  data=P(f'certs{n}').read_bytes()
  lines=data.splitlines()
  need(len(lines)==count,'coverage')
  hits=[]
  for m,line in zip(keys,lines):
   kind,*nums=line.split()
   k,x,*rest=map(int,nums)
   need(k==n and m==x and 0<=x<2**55 and len(rest)>0 and len(rest)%2==0,'key')
   need(kind in [b'P',b'D'] and all(0<=i<2048 for i in rest[::2]) and all(w>0 for w in rest[1::2]) and sum(rest[1::2])<=10000,'range')
   if kind==b'P':hits.append([x,[list(z) for z in zip(rest[::2],rest[1::2])]])
  need(hits==(rows if n==13 else []),'positive ledger')
  negatives=int(sp.check_output(['./verify'],input=data))
  need(negatives==count-len(hits),'dual count')
  result[n]=dict(input_sha256=hashlib.sha256(inv).hexdigest(),before=count,
    support=dict(Counter(len(cuts) for m,cuts in hits)),added=len(hits),remaining=negatives)
 return result
if __name__=='__main__':print(json.dumps(verify(P(sys.argv[1])),indent=2))
