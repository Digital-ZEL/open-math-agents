import DeepRows
import Direct
namespace WideBranch041
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 8), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 13), (11, 13)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18036397483038795 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 8), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 13), (11, 13)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18036399487916107 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 8), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 13), (11, 13)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18036431708559435 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 8), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040787866818635 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 8), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040787871012939 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 8), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040788944754763 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 8), (5, 12), (6, 13), (8, 9), (9, 10), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040788953012299 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 8), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040791092238411 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [18036397483038795, 18036399487916107, 18036431708559435, 18040787866818635, 18040787871012939, 18040788944754763, 18040788953012299, 18040791092238411]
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
end WideBranch041
