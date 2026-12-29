from pathlib import Path
import json
data=json.loads(Path('moves.json').read_text())
pairs=sorted((p,f'BirchLeaf{i}x{j}') for i,(ps,a,b) in enumerate(data.values()) for j,p in enumerate(ps))
assert len(pairs)==276
s=['import BirchRoots','import MergeKeys','namespace BirchGroups','set_option maxHeartbeats 900000000','set_option maxRecDepth 120000']
for k,(p,n) in enumerate(pairs):
 s+=[f'def g{k} : KeyGroups.Group := ({p}, {n}.keys)',f'theorem link{k} : ExactSlot.covered g{k}.2 := {n}.checked']
s+=['def groups := ['+', '.join(f'g{k}' for k in range(len(pairs)))+']']
s+=['''
def linear (g : KeyGroups.Group) : Bool :=
  !g.2.isEmpty && decide (g.2.IsChain (· < ·)) &&
    g.2.all (fun m => m % 2^66 == g.1 && decide (m < 2^78))

theorem ordered : groups.all linear = true := by decide +kernel

theorem fits : groups.all KeyGroups.fits = true := by
  apply List.all_eq_true.mpr
  intro g hg
  obtain ⟨pair,bits⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ordered g hg)
  obtain ⟨ne,sorted⟩ := Bool.and_eq_true_iff.mp pair
  have asc : g.2.IsChain (· < ·) := of_decide_eq_true sorted
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨ne,decide_eq_true asc.pairwise.nodup⟩,bits⟩
end BirchGroups''']
Path('BirchGroups.lean').write_text('\n'.join(s)+'\n')
