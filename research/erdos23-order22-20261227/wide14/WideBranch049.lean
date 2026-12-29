import DeepRows
import Direct
namespace WideBranch049
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([512], [(0, 6), (1, 9), (3, 8), (4, 7), (5, 11)]), ([1536], [(0, 6), (1, 9), (3, 8), (4, 7), (5, 11)]), ([2048, 256], [(0, 6), (1, 8), (3, 9), (5, 11)]), ([3072, 256], [(0, 6), (1, 8), (3, 9), (5, 11)]), ([512, 256], [(0, 6), (1, 8), (3, 9), (5, 11)]), ([2560, 256], [(0, 6), (1, 8), (3, 9), (5, 11)]), ([1536, 256], [(0, 6), (1, 8), (3, 9), (5, 11)]), ([3584, 256], [(0, 6), (1, 8), (3, 9), (5, 11)]), ([1280], [(0, 6), (1, 8), (3, 9), (5, 11)]), ([768], [(0, 6), (1, 8), (3, 9), (5, 11), (7, 8), (8, 9), (9, 11), (10, 11)]), ([1792], [(0, 6), (1, 8), (3, 9), (5, 11), (7, 8), (8, 9), (9, 11), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 4516815258650763 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 3072, 512], [(0, 7), (1, 9), (2, 10), (3, 10), (4, 11), (5, 8), (6, 12), (7, 13), (8, 13), (12, 13)]), ([1536], [(0, 7), (1, 2), (2, 9), (3, 10), (4, 7), (5, 6), (6, 11), (7, 9), (8, 10), (10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 4529998652901515 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3072, 3072, 512], [(0, 10), (1, 8), (2, 12), (3, 13), (4, 5), (5, 7), (6, 11), (7, 10), (9, 12), (10, 13), (11, 13), (12, 13)]), ([1536], [(0, 7), (1, 8), (2, 9), (4, 10), (6, 11), (9, 11), (10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9020436361382027 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 9), (2, 3), (3, 10), (4, 11), (5, 8), (6, 9), (7, 10), (8, 11), (9, 11), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024793664424075 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 4), (2, 9), (3, 10), (5, 6), (6, 11), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024795811907723 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 9), (2, 5), (3, 10), (4, 11), (5, 8), (6, 9), (7, 8), (8, 10), (9, 11), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024800182372491 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024800232579467 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 6), (2, 9), (3, 10), (4, 9), (5, 9), (6, 11), (7, 8), (8, 11), (9, 10)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024808705198219 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [4516815258650763, 4529998652901515, 9020436361382027, 9024793664424075, 9024795811907723, 9024800182372491, 9024800232579467, 9024808705198219]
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
end WideBranch049
