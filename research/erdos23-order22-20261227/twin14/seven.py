from pathlib import Path
xs=list(map(int,Path('seven.txt').read_text().split()))
assert len(xs)==7 and xs==sorted(set(xs))
s="""import DeepRows
/-! Seven depth-twelve exclusions at order 14 without permutation hints. -/
namespace SevenChildren
open PrefixTree BaseCut
set_option maxHeartbeats 600000000
set_option maxRecDepth 120000
def unpack (m : Nat) : Edges 14 :=
  Finset.univ.filter fun e => e.1.val < 12 ∧ e.2 < e.1 ∧
    m.testBit (e.1.val*(e.1.val-1)/2+e.2.val) = true
"""
for i,m in enumerate(xs):
 s+=f"""theorem case{i} : ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = unpack {m} :=
  DeepRows.exclude 0 rfl [] 2 12 _ (by decide +kernel)
"""
s+=f"""def masks : List Nat := {xs}
theorem exclusions :
    (masks.map unpack).length = 7 ∧ (masks.map unpack).Nodup ∧
    (∀ P ∈ masks.map unpack, ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 12 = P) := by
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  intro P mem
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp mem
  simp only [masks,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl
"""
s+=''.join(f'  · exact case{i}\n' for i in range(7))+'end SevenChildren\n'
Path('SevenChildren.lean').write_text(s)
