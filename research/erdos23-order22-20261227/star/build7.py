from itertools import combinations,permutations
from pathlib import Path
def bit(i,j):
 i,j=max(i,j),min(i,j)
 return 1<<(i*(i-1)//2+j)
def key(E,p):
 return tuple(bool(E&bit(i,j)) for r,i in enumerate(p) for j in p[:r])
def swaps(p):
 a=list(range(len(p))); out=[]
 for i,x in enumerate(p):
  if a[i]!=x:
   j=a.index(x)
   a[i],a[j]=a[j],a[i]
   out.append((i,j))
 assert tuple(a)==p
 return out
parents=[0]
code=['abbrev Hint := List (Nat × Nat)','def moves : Nat → List (Nat × Hint)']
for k in range(1,8):
 children=[]; rejects=[]
 for old in parents:
  for mask in range(1<<(k-1)):
   if any(old&bit(i,j) for j,i in combinations(range(k-1),2) if mask>>i&1 and mask>>j&1):continue
   E=old|(mask<<((k-1)*(k-2)//2))
   orig=key(E,range(k))
   p=next((p for p in permutations(range(k)) if key(E,p)>orig),None)
   if p is None:children.append(E)
   else: rejects.append((E,swaps(p)))
 print(k,len(children),len(rejects))
 code.append('  | '+str(k)+' => '+str(rejects))
 parents=children
code+=['  | _ => []','def expected : List Nat := '+str(sorted(parents))]
Path('SevenMoves.lean').write_text('\n'.join(code)+'\n')
