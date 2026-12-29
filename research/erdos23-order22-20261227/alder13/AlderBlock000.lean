import DeepRows
import Direct
namespace AlderBlock000
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([1792, 768], [(11, 12)]), ([1536, 1792], [(0, 7), (1, 9), (2, 10), (5, 11)]), ([1280, 1792], [(0, 7), (1, 9), (2, 10), (5, 11)]), ([768, 1792], [(0, 7), (1, 9), (2, 10), (5, 11)]), ([1792, 1792], [(0, 7), (1, 9), (2, 10), (5, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4516802407241803 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(3, 4), (7, 8), (10, 11)]), ([1792], [(3, 4), (7, 8), (10, 11)]), ([3840, 128], [(3, 4), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4505820276529227 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(1, 3), (2, 4), (7, 8), (10, 11)]), ([1792], [(1, 3), (2, 4), (7, 8), (10, 11)]), ([3840, 128], [(1, 3), (2, 4), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4505839465432139 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1536], [(0, 9), (1, 6), (2, 3), (3, 8), (4, 11), (5, 6), (6, 10), (7, 9), (9, 11)]), ([128], [(1, 2), (5, 7), (6, 8), (10, 11)]), ([1152], [(1, 2), (5, 7), (6, 8), (10, 11)]), ([640], [(1, 2), (5, 7), (6, 8), (10, 11)]), ([1664], [(1, 2), (5, 7), (6, 8), (10, 11)]), ([384], [(1, 2), (5, 7), (6, 8), (10, 11)]), ([1408], [(1, 2), (5, 7), (6, 8), (10, 11)]), ([3712, 64], [(1, 2), (5, 7), (6, 8), (10, 12), (11, 12)]), ([3456, 64], [(1, 2), (5, 7), (6, 8), (10, 12), (11, 12)]), ([320], [(10, 11)]), ([192], [(10, 11)]), ([448], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2274340951361611 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def roots : List Nat := [4516802407241803, 4505820276529227, 4505839465432139, 2274340951361611]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end AlderBlock000
