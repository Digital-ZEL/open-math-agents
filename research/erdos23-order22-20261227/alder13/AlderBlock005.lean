import DeepRows
import Direct
namespace AlderBlock005
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3328, 640], [(0, 7), (1, 8), (2, 10), (4, 11), (5, 12), (6, 7), (7, 8), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22522447739820107 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(0, 9), (1, 6), (2, 7), (3, 8), (4, 11), (5, 8), (6, 11), (7, 10), (8, 9), (9, 11)]), ([1536], [(0, 9), (1, 6), (2, 7), (3, 8), (4, 11), (5, 8), (6, 11), (7, 10), (8, 9), (9, 11)]), ([1408, 1152], [(11, 12)]), ([384], [(6, 7), (10, 11)]), ([1408], [(6, 7), (10, 11)]), ([64], [(0, 6), (1, 3), (2, 9), (3, 10), (4, 11), (5, 7), (7, 10), (8, 9), (9, 11)]), ([320], [(10, 11)]), ([192], [(10, 11)]), ([448], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2282590451275851 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(4, 5), (7, 8), (10, 11)]), ([1792], [(4, 5), (7, 8), (10, 11)]), ([3840, 128], [(4, 5), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4508040657568843 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3584, 384], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 12), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13532797721450571 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def roots : List Nat := [22522447739820107, 2282590451275851, 4508040657568843, 13532797721450571]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end AlderBlock005
