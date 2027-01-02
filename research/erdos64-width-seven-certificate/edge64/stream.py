from pathlib import Path
import sys
if not __debug__:raise RuntimeError
def show(a):return ' '.join(map(str,a))
def keys(i):
 b=Path(f'link64/certificate/L{i}').read_bytes().split(b'\n',1)[1]
 j=0
 while j<len(b):
  n=int.from_bytes(b[j:j+2],'big');j+=2
  yield b[j:j+n];j+=n
 assert j==len(b)
for i in range(int(sys.argv[1])):
 ks=list(keys(i));ns=list(keys(i+1))
 print(len(ks),len(ns))
 for k in ns:print(show(k))
 moves=Path(f'raw64/commands/M{i}').read_bytes()
 paths=Path(f'free64/data/P{i}').read_bytes()
 links=Path(f'link64/certificate/W{i}').read_bytes()
 u=v=w=0
 for key in ks:
  n=sum(t<2 for t in key)
  parts=[show(key)]
  end=u+4+int.from_bytes(links[u:u+4],'little');u+=4
  m=moves[v];v+=1
  for _ in range(m):
   p,b,s,f=moves[v:v+4];v+=4
   size=n+(p==n)+f
   dest=int.from_bytes(links[u:u+4],'little');u+=4
   perm=list(links[u:u+size]);u+=size
   assert dest<len(ns) and sorted(perm)==list(range(size))
   parts.append(show([p,b,s,f,dest,*perm,*(perm.index(x) for x in range(size))]))
  assert u==end
  parts.append('')
  stop=w+2+int.from_bytes(paths[w:w+2],'big');w+=2
  while w<stop:
   d=paths[w];w+=1
   assert 2<=d<=31
   parts.append(show(paths[w:w+d+1]));w+=d+1
  assert w==stop
  print('|'.join(parts))
 assert u==len(links) and v==len(moves) and w==len(paths)
