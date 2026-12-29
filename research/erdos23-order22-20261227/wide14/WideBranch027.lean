import DeepRows
import Direct
namespace WideBranch027
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18032025140332939 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18032025190672779 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18032029367150987 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18032033663158667 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18032042252052875 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18032042268830091 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18032042302384523 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18032042302529931 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [18032025140332939, 18032025190672779, 18032029367150987, 18032033663158667, 18032042252052875, 18032042268830091, 18032042302384523, 18032042302529931]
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
end WideBranch027
