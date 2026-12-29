import DeepRows
import Direct
namespace AlderBlock009
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([512], [(1, 2), (5, 6), (8, 9)]), ([640], [(1, 2), (5, 6), (8, 9)]), ([896, 384], [(11, 12)]), ([3072, 896], [(0, 10), (1, 7), (2, 8), (3, 9), (4, 12), (5, 9), (6, 11), (7, 10), (8, 10), (9, 10), (10, 12), (11, 12)]), ([768, 896], [(0, 8), (1, 5), (2, 10), (3, 11), (4, 12), (7, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), ([640, 896], [(1, 2), (5, 6), (8, 9)]), ([384, 896], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11)]), ([896, 896], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31529604045998155 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(8, 9)]), ([640], [(8, 9)]), ([896, 384], [(11, 12)]), ([3072, 896], [(3, 4), (6, 7), (8, 10), (9, 11)]), ([768, 896], [(0, 8), (1, 6), (2, 10), (3, 11), (4, 12), (5, 9), (6, 8), (7, 8), (8, 10), (9, 11), (10, 12)]), ([640, 896], [(8, 9)]), ([384, 896], [(3, 4), (6, 7), (8, 10), (9, 11)]), ([896, 896], [(3, 4), (6, 7), (8, 10), (9, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31529612651796555 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(2, 3), (5, 6), (7, 8), (10, 11)]), ([1792], [(2, 3), (5, 6), (7, 8), (10, 11)]), ([3840, 128], [(2, 3), (5, 6), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4510216100055115 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1152], [(0, 4), (3, 7), (5, 8), (6, 11), (9, 10), (10, 11)]), ([1664], [(0, 4), (3, 7), (5, 8), (6, 11), (9, 10), (10, 11)]), ([3200, 576], [(0, 4), (3, 7), (5, 8), (6, 12), (9, 10), (10, 12), (11, 12)]), ([1664, 576], [(0, 4), (3, 7), (5, 8), (6, 12), (9, 10), (10, 12), (11, 12)]), ([192], [(10, 11)]), ([704], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 11261241075179915 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def roots : List Nat := [31529604045998155, 31529612651796555, 4510216100055115, 11261241075179915]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end AlderBlock009
