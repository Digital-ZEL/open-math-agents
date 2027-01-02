from pathlib import Path
import sys
if not __debug__:raise RuntimeError
def keys(i):
 b=Path(f'link64/certificate/L{i}').read_bytes().split(b'\n',1)[1]
 u=0
 while u<len(b):
  n=int.from_bytes(b[u:u+2],'big');u+=2
  yield list(b[u:u+n]);u+=n
 assert u==len(b)
def emit(num):
 print('import Four64\nimport Edge64\nnamespace Concrete64\nopen Edge64 Link64\nset_option maxRecDepth 16384\nset_option maxHeartbeats 12000000')
 j=0;claims=[]
 for i in range(num):
  nextkeys=list(keys(i+1))
  print(f'def next{i} : List Key := {nextkeys}')
  w=Path(f'link64/certificate/W{i}').read_bytes()
  a=Path(f'raw64/commands/M{i}').read_bytes()
  u=v=0
  for key in keys(i):
   tickets=[]
   end=u+4+int.from_bytes(w[u:u+4],'little');u+=4
   m=a[v];v+=1
   for _ in range(m):
    p,b,s,f=a[v:v+4];v+=4
    n=sum(x<2 for x in key)
    size=n+int(n==p)+f
    k=int.from_bytes(w[u:u+4],'little');u+=4
    perm=list(w[u:u+size]);u+=size
    assert k<len(nextkeys) and sorted(perm)==list(range(size))
    inv=[perm.index(x) for x in range(size)]
    tickets.append(f'⟨{k},{perm},{inv}⟩')
   assert u==end
   ns='Star64' if j==1 else 'First64' if j<7 else 'Four64'
   ms='[Root64.rootMove]' if not j else f'{ns}.listed{j}'
   tag=f'key{j}'
   print(f'def {tag} : Key := {key}')
   print(f'def t{j} : List Ticket := ['+','.join(tickets)+']')
   print(f'theorem ok{j} : check next{i} {tag} {ms} t{j} = true := by decide')
   claims.append(f'Closed next{i} {tag} {ms}')
   j+=1
  assert u==len(w) and v==len(a)
 print('theorem verified : '+' ∧\n  '.join(claims)+' :=\n  ⟨'+','.join('Edge64.verified ok'+str(t) for t in range(j))+'⟩')
 print('end Concrete64')
emit(int(sys.argv[1]))
