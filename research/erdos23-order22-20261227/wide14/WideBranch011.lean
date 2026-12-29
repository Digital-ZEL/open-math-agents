import DeepRows
import Direct
namespace WideBranch011
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 7), (2, 8), (3, 10), (4, 11), (5, 10), (6, 12), (7, 9), (8, 9), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040788954126411 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 7), (2, 8), (3, 10), (4, 11), (5, 10), (6, 10), (7, 12), (8, 9), (9, 12), (10, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040789019990091 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 7), (2, 8), (3, 10), (4, 11), (5, 10), (7, 12), (8, 9), (9, 12), (10, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040789087098955 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 7), (2, 8), (3, 10), (4, 11), (5, 11), (6, 12), (7, 9), (8, 9)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040791118387275 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 7), (2, 8), (3, 10), (4, 11), (5, 6), (6, 12), (7, 9), (8, 9)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040804103952459 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 7), (2, 8), (3, 10), (4, 11), (5, 6), (6, 10), (7, 12), (8, 9), (9, 12), (10, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040804119484491 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 7), (2, 10), (3, 8), (4, 11), (5, 10), (6, 10), (7, 12), (8, 9), (9, 12), (10, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040806191466571 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 7), (5, 12), (6, 12), (7, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040812575397963 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [18040788954126411, 18040789019990091, 18040789087098955, 18040791118387275, 18040804103952459, 18040804119484491, 18040806191466571, 18040812575397963]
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
end WideBranch011
