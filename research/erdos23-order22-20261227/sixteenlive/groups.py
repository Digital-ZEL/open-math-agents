from pathlib import Path
import json
data=json.loads(Path('moves.json').read_text())
pairs=sorted((p,f'SixteenLeaf{i}x{j}') for i,(ps,a,b) in enumerate(data.values()) for j,p in enumerate(ps))
assert len(pairs)==100
s=['import SixteenRoots','import MergeKeys','namespace FreshGroups','set_option maxHeartbeats 900000000','set_option maxRecDepth 120000']
for k,(p,n) in enumerate(pairs):
 s+=[f'def g{k} : KeyGroups.Group := ({p}, {n}.keys)',f'theorem link{k} : {n}.rows.map Prod.fst = g{k}.2 := {n}.linked',f'theorem ok{k} : KeyGroups.fits g{k} = true := by decide +kernel']
s+=['def groups := ['+', '.join(f'g{k}' for k in range(len(pairs)))+']','theorem fits : groups.all KeyGroups.fits = true := by','  simp only [groups,List.all_cons,List.all_nil,Bool.true_and,'+', '.join(f'ok{k}' for k in range(len(pairs)))+']','end FreshGroups']
Path('FreshGroups.lean').write_text('\n'.join(s)+'\n')
