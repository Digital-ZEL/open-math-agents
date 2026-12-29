from pathlib import Path
import json,sys
items=[]
for d,prefix in zip(map(Path,sys.argv[1:]),['LeafLive','BandLeaf','TwelveLeaf'],strict=True):
 leaves={}
 for line in (d/'selected.out').read_text().splitlines():
  m=int(''.join(f'{ord(x)-63:06b}' for x in line.split()[0][1:])[::-1],2)
  leaves.setdefault(m%2**66,[]).append(m)
 for i,(r,(ps,a,b)) in enumerate(json.loads((d/'moves.json').read_text()).items()):
  for j,p in enumerate(ps):
   items.append((p,f'{prefix}{i}x{j}',sorted(leaves[p])))
items.sort()
out=['import TwelveRoots','import KeyGroups','namespace KeyBundle','set_option maxHeartbeats 900000000','set_option maxRecDepth 120000']
for k,(p,n,keys) in enumerate(items):
 out+=[f'def g{k} : KeyGroups.Group := ({p},{keys})',f'theorem link{k} : {n}.rows.map Prod.fst = g{k}.2 := by decide +kernel',f'theorem good{k} : KeyGroups.fits g{k} = true := by decide +kernel']
out+=['def groups := ['+', '.join(f'g{k}' for k in range(len(items)))+']','theorem ok : groups.all KeyGroups.fits = true := by','  simp only [groups,List.all_cons,List.all_nil,Bool.true_and,'+', '.join(f'good{k}' for k in range(len(items)))+']','end KeyBundle']
Path('KeyBundle.lean').write_text('\n'.join(out)+'\n')
