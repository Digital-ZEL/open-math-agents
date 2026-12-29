import DeepRows
import Direct
namespace HorizonBlock036
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1536, 512], [(11, 12)]), ([1536, 1536], [(0, 9), (1, 11), (2, 7), (3, 12), (4, 10), (5, 9), (6, 11), (8, 12), (9, 10)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016006094227595 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(1, 2), (5, 6), (7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(1, 2), (5, 6), (7, 8), (9, 10)]), ([256], [(1, 2), (5, 6), (7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016012595923019 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(7, 8), (9, 10)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016012661921867 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(7, 8), (9, 10)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016012662047819 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(7, 8), (9, 10)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016012662118475 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(7, 8), (9, 10)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016012662904907 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(1, 2), (7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(1, 2), (7, 8), (9, 10)]), ([256], [(1, 2), (7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016030785471563 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(2, 3), (7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(2, 3), (7, 8), (9, 10)]), ([256], [(2, 3), (7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016031863441483 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9016006094227595, 9016012595923019, 9016012661921867, 9016012662047819, 9016012662118475, 9016012662904907, 9016030785471563, 9016031863441483]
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
end HorizonBlock036
