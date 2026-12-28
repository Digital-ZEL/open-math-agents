import ast,os,subprocess as sp
from pathlib import Path
def canon(data):
 return sorted(sp.check_output([os.environ.get('LABELG','nauty-labelg'),'-qg'],input=data).splitlines())
def census(n,cap):
 raw=sp.check_output([os.environ.get('GENG','nauty-geng'),'-qt','-D'+str(cap),str(n)])
 def retain(row):
  bits=''.join(format(c-63,'06b') for c in row[1:])
  d=[0]*n
  for i in range(n):
   for j in range(i):
    if bits[i*(i-1)//2+j]=='1':d[i]+=1;d[j]+=1
  return max(d)>=3 and d.count(0)<=1
 return canon(b''.join(x+b'\n' for x in raw.splitlines() if retain(x)))
def packet(n,ms):
 def encode(m):
  bits=''.join(str(m>>i&1) for i in range(n*(n-1)//2))
  bits+='0'*(-len(bits)%6)
  return bytes([63+n]+[63+int(bits[i:i+6],2) for i in range(0,len(bits),6)])+b'\n'
 return canon(b''.join(map(encode,ms)))
if not __debug__:raise RuntimeError
def read(p):return [ast.literal_eval(r) for r in Path(p).read_text().splitlines()]
star=read('../star/star.out')
baseline=read('../star/eight.out')+star[2:]+star[:2]
rows=read('trim.out')
assert len(rows)==len(baseline)==6
for n,cap,(before,ms),(count,kept) in zip([8,8,7,7,6,6],[7,6]*3,baseline,rows):
 assert len(kept)==count and set(kept)<set(ms)
 expected=census(n,cap)
 assert packet(n,kept)==expected
 assert packet(n,kept[1:]+kept[1:2])!=expected
 print(n,cap,before,count,'matched, duplicate rejected')
