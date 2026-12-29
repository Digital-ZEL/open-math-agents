import DeepRows
import Direct
namespace WideBranch055
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([256], [(7, 8), (9, 10)]), ([768], [(7, 8), (9, 10)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030396021703755 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(3, 4), (7, 8), (9, 10)]), ([256], [(3, 4), (7, 8), (9, 10)]), ([768], [(3, 4), (7, 8), (9, 10)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030398169187403 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([256], [(7, 8), (9, 10)]), ([768], [(7, 8), (9, 10)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030411171529803 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(1, 2), (7, 8), (9, 10)]), ([256], [(1, 2), (7, 8), (9, 10)]), ([768], [(1, 2), (7, 8), (9, 10)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030429294953547 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (7, 8), (9, 10)]), ([512], [(0, 9), (1, 6), (2, 7), (3, 10), (4, 11), (5, 7), (6, 7), (7, 9)]), ([512, 256], [(0, 9), (1, 6), (2, 7), (3, 10), (4, 12), (5, 7), (6, 7), (7, 9), (11, 12)]), ([2560, 256], [(0, 9), (1, 6), (2, 7), (3, 10), (4, 12), (5, 7), (6, 7), (7, 9), (11, 12)]), ([256, 256], [(0, 8), (1, 5), (2, 10), (3, 11), (4, 12), (6, 7), (7, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), ([768, 256], [(11, 12)]), ([768], [(0, 9), (1, 6), (2, 7), (3, 10), (4, 11), (5, 7), (6, 7), (7, 9)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034800560932939 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 6), (5, 11), (6, 9), (7, 10), (8, 11), (9, 11), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024817227634763 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 6), (5, 11), (6, 9), (7, 10), (9, 11), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024817244411979 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 7), (2, 3), (3, 9), (4, 10), (5, 9), (6, 9), (7, 8), (8, 11), (9, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024828023572555 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [27030396021703755, 27030398169187403, 27030411171529803, 27030429294953547, 27034800560932939, 9024817227634763, 9024817244411979, 9024828023572555]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
  · exact e4
  · exact e5
  · exact e6
  · exact e7
end WideBranch055
