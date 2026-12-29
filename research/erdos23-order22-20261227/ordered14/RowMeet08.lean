import DeepRows
import DuoSeven
/-! Direct checks of a subset of the candidates flagged by the intersection test. -/
namespace RowMeet08
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245891136667714635, 9245892236179216459, 9245892236179278219, 9245892236179802251]
def hints0 : DeepRows.Table := [([768], [(11, 12)]), ([1280], [(11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack 9245891136667714635 :=
  DeepRows.exclude 0 rfl hints0 2 12 _ (by decide +kernel)
def hints1 : DeepRows.Table := [([768], [(11, 12)]), ([1280], [(11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack 9245892236179216459 :=
  DeepRows.exclude 0 rfl hints1 2 12 _ (by decide +kernel)
def hints2 : DeepRows.Table := [([768], [(11, 12)]), ([1280], [(11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack 9245892236179278219 :=
  DeepRows.exclude 0 rfl hints2 2 12 _ (by decide +kernel)
def hints3 : DeepRows.Table := [([768], [(11, 12)]), ([1280], [(11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack 9245892236179802251 :=
  DeepRows.exclude 0 rfl hints3 2 12 _ (by decide +kernel)
theorem checked : ∀ m ∈ masks, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack m := by
  intro m hm
  simp only [masks,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl|rfl|rfl|rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end RowMeet08
