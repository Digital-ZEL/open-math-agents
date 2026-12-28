import ast,os,subprocess as sp
from pathlib import Path
def canon(data):
 return sorted(sp.check_output([os.environ.get('LABELG','nauty-labelg'),'-qg'],input=data).splitlines())
def census(n,cap=7):
 data=sp.check_output([os.environ.get('GENG','nauty-geng'),'-qt',str(n)])
 def high(row):
  bits=''.join(format(c-63,'06b') for c in row[1:])
  d=[0]*n
  for i in range(n):
   for j in range(i):
    if bits[i*(i-1)//2+j]=='1':d[i]+=1;d[j]+=1
  return 3<=max(d)<=cap
 return canon(data),canon(b''.join(x+b'\n' for x in data.splitlines() if high(x)))
def packet(n,masks):
 def encode(m):
  bits=''.join(str(m>>i&1) for i in range(n*(n-1)//2))
  bits+='0'*(-len(bits)%6)
  return bytes([63+n]+[63+int(bits[i:i+6],2) for i in range(0,len(bits),6)])+b'\n'
 return canon(b''.join(map(encode,masks)))
if not __debug__:raise RuntimeError
expected=ast.literal_eval(Path('eight.txt').read_text())
assert packet(8,expected)==census(8)[0]
rows=Path('eight.out').read_text().splitlines()
assert len(rows)==2
for cap,row in zip([7,6],rows):
 count,ms=ast.literal_eval(row)
 full,keep=census(8,cap)
 assert len(ms)==count and packet(8,ms)==keep
 assert packet(8,ms[1:]+ms[1:2])!=keep
 print(8,cap,len(full),count,'all classes matched, duplicate substitution rejected')
left,right=[set(ast.literal_eval(r)[1]) for r in rows]
assert right<left and left-right=={sum(1<<(i*(i-1)//2) for i in range(1,8))}
print('Only the seven-leaf star separates the two searches at depth eight')
