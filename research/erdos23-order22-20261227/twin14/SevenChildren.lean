import DeepRows
/-! Seven depth-twelve exclusions at order 14 without permutation hints. -/
namespace SevenChildren
open PrefixTree BaseCut
set_option maxHeartbeats 600000000
set_option maxRecDepth 120000
def unpack (m : Nat) : Edges 14 :=
  Finset.univ.filter fun e => e.1.val < 12 ∧ e.2 < e.1 ∧
    m.testBit (e.1.val*(e.1.val-1)/2+e.2.val) = true
theorem case0 : ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = unpack 9223940486522341515 :=
  DeepRows.exclude 0 rfl [] 2 12 _ (by decide +kernel)
theorem case1 : ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = unpack 9224503436475762827 :=
  DeepRows.exclude 0 rfl [] 2 12 _ (by decide +kernel)
theorem case2 : ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = unpack 9224508936206684299 :=
  DeepRows.exclude 0 rfl [] 2 12 _ (by decide +kernel)
theorem case3 : ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = unpack 9225634836113526923 :=
  DeepRows.exclude 0 rfl [] 2 12 _ (by decide +kernel)
theorem case4 : ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = unpack 9225637035119872139 :=
  DeepRows.exclude 0 rfl [] 2 12 _ (by decide +kernel)
theorem case5 : ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = unpack 9226187338533701771 :=
  DeepRows.exclude 0 rfl [] 2 12 _ (by decide +kernel)
theorem case6 : ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = unpack 9230129639630964875 :=
  DeepRows.exclude 0 rfl [] 2 12 _ (by decide +kernel)
def masks : List Nat := [9223940486522341515, 9224503436475762827, 9224508936206684299, 9225634836113526923, 9225637035119872139, 9226187338533701771, 9230129639630964875]
theorem exclusions :
    (masks.map unpack).length = 7 ∧ (masks.map unpack).Nodup ∧
    (∀ P ∈ masks.map unpack, ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 12 = P) := by
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  intro P mem
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp mem
  simp only [masks,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact case0
  · exact case1
  · exact case2
  · exact case3
  · exact case4
  · exact case5
  · exact case6
end SevenChildren
