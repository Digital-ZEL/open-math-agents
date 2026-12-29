import NarrowRows
import Direct
namespace Front13B010
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([384], [(6, 7), (10, 11)]), ([1408], [(6, 7), (10, 11)]), ([896], [(6, 7), (10, 11)]), ([3456, 576], [(6, 7), (10, 12), (11, 12)]), ([960, 576], [(11, 12)]), ([320], [(10, 11)]), ([832], [(10, 11)]), ([192], [(10, 11)]), ([704], [(10, 11)]), ([448], [(10, 11)]), ([960], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 20266482869012555 :=
  NarrowRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([384], [(6, 7), (10, 11)]), ([1408], [(6, 7), (10, 11)]), ([896], [(6, 7), (10, 11)]), ([3456, 576], [(6, 7), (10, 12), (11, 12)]), ([960, 576], [(11, 12)]), ([320], [(10, 11)]), ([832], [(10, 11)]), ([192], [(10, 11)]), ([704], [(10, 11)]), ([448], [(10, 11)]), ([960], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 20266749156989003 :=
  NarrowRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([384], [(1, 2), (5, 7), (6, 8), (9, 11), (10, 11)]), ([1408], [(1, 2), (5, 7), (6, 8), (9, 11), (10, 11)]), ([896], [(1, 2), (5, 7), (6, 8), (9, 11), (10, 11)]), ([3456, 576], [(1, 2), (5, 7), (6, 8), (9, 12), (10, 12), (11, 12)]), ([960, 576], [(11, 12)]), ([320], [(10, 11)]), ([832], [(10, 11)]), ([192], [(10, 11)]), ([704], [(10, 11)]), ([448], [(10, 11)]), ([960], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 20268398495729739 :=
  NarrowRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([384], [(1, 2), (6, 7), (10, 11)]), ([1408], [(1, 2), (6, 7), (10, 11)]), ([896], [(1, 2), (6, 7), (10, 11)]), ([3456, 576], [(1, 2), (6, 7), (10, 12), (11, 12)]), ([960, 576], [(11, 12)]), ([320], [(10, 11)]), ([832], [(10, 11)]), ([192], [(10, 11)]), ([704], [(10, 11)]), ([448], [(10, 11)]), ([960], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 20268399502366795 :=
  NarrowRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([384], [(6, 7), (10, 11)]), ([1408], [(6, 7), (10, 11)]), ([896], [(6, 7), (10, 11)]), ([3456, 576], [(6, 7), (10, 12), (11, 12)]), ([960, 576], [(11, 12)]), ([320], [(10, 11)]), ([832], [(10, 11)]), ([192], [(10, 11)]), ([704], [(10, 11)]), ([448], [(10, 11)]), ([960], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 20268401658435659 :=
  NarrowRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def roots : List Nat := [20266482869012555, 20266749156989003, 20268398495729739, 20268399502366795, 20268401658435659]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
  · exact e4
end Front13B010
