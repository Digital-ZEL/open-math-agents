"""Validate the exact edge lists and independently check their source inventories."""
from pathlib import Path as P
import ast,json,re,hashlib,sys
def need(b,why):
 if not b:raise ValueError(why)
def audit(folder,src,data):
 rows=json.loads(data)
 report={}
 for n,file,count in [(13,'after13',133),(14,'remaining14',52)]:
  inv=(folder/(file+'.txt')).read_bytes()
  before=[int(x) for x in inv.split()]
  need(len(before)==len(set(before))=={13:82384,14:92760}[n],'inventory')
  part=src.split(f'def rows{n} : List (Row {n}) := [\n')[1].split(']\ntheorem')[0]
  lines=part.splitlines()
  witnesses=[r for r in rows if r[0]==n]
  need(len(lines)==len(witnesses)==count,'count')
  masks=[]
  for line,(_,m,s,t,c,v,margin) in zip(lines,witnesses):
   g=re.fullmatch(r'⟨\{([^}]+)\}, \{([^}]+)\}, \{([^}]+)\}, (\d+), (.+)⟩,?',line)
   need(g,'row')
   es=ast.literal_eval('['+g[1]+']')
   need(all(0<=i<j<11 for j,i in es) and len(es)==len(set(es)),'edge orientation')
   need(sum(1<<(j*(j-1)//2+i) for j,i in es)==m,'mask')
   for f,d in [(2,s),(3,t)]:
    need(list(map(int,g[f].split(',')))==[i for i in range(11) if d>>i&1],'side')
   need(v==int(g[4]),'price bound')
   masks.append(m)
  need(len(set(masks))==count and set(masks)<=set(before),'membership')
  cover={u for u in before if any(u&m==m for m in masks)}
  need(cover==set(masks),'additional containment')
  report[n]=dict(supplied=len(before),weighted=count,remaining=len(before)-count,
       inventory_sha256=hashlib.sha256(inv).hexdigest(),minimal=sum(not any(x!=m and x&m==x for x in masks) for m in masks))
 return report
if __name__=='__main__':
 print(json.dumps(audit(P(sys.argv[1]),P('SweepCertificate.lean').read_text(),P('sufficient.json').read_text()),indent=2))
