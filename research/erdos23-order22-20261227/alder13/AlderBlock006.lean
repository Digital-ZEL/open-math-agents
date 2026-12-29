import DeepRows
import Direct
namespace AlderBlock006
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3328, 640], [(0, 7), (1, 8), (2, 10), (3, 5), (4, 11), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22522447790151755 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(1, 2), (5, 6), (9, 10)]), ([256], [(0, 4), (3, 8)]), ([1280], [(1, 2), (5, 6), (9, 10)]), ([768], [(0, 4), (3, 8)]), ([1792], [(0, 4), (3, 8)]), ([1152], [(1, 2), (5, 6), (9, 10)]), ([1792, 1664], [(0, 4), (3, 8)]), ([64], [(1, 2), (5, 6), (9, 10)]), ([576], [(10, 11)]), ([320], [(10, 11)]), ([832], [(10, 11)]), ([192], [(10, 11)]), ([704], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2254037508557195 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(1, 2), (7, 8), (10, 11)]), ([1792], [(1, 2), (7, 8), (10, 11)]), ([3840, 128], [(1, 2), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4508582867567691 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([640], [(0, 7), (1, 6), (2, 11), (4, 10), (5, 9), (9, 11)]), ([3584, 384], [(0, 7), (1, 10), (2, 11), (4, 6), (5, 8), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), ([896], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13515205669623883 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def roots : List Nat := [22522447790151755, 2254037508557195, 4508582867567691, 13515205669623883]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end AlderBlock006
