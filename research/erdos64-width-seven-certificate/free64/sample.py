from pathlib import Path
import sys
for i in range(10):
 k=(Path('link64/certificate')/f'L{i}').read_bytes().split(b'\n',1)[1]
 p=Path(f'free64/data/P{i}').read_bytes()
 u=v=0
 while u<len(k):
  n=int.from_bytes(k[u:u+2],'big');u+=2
  key=k[u:u+n];u+=n
  stop=v+2+int.from_bytes(p[v:v+2],'big');v+=2
  while v<stop:
   d=p[v];v+=1
   path=list(p[v:v+d+1]);v+=d+1
   if len(sys.argv)>1:
    path[1]=path[0]
   print(n,*key,1 if d%2 else 2,*path)
   if len(sys.argv)>1:sys.exit()
  assert v==stop
 assert u==len(k) and v==len(p)
