import DeepRows
import Direct
namespace SmallBlock052
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 11), (7, 8), (8, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27028197031876683 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 5), (4, 6), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27028199137679435 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030944695523403 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 4), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27031494447142987 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 4), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27031494451337291 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 4), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27031495525079115 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 7), (5, 8), (6, 12), (8, 9), (9, 10), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27031495533336651 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 4), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27031495534450763 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [27028197031876683, 27028199137679435, 27030944695523403, 27031494447142987, 27031494451337291, 27031495525079115, 27031495533336651, 27031495534450763]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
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
end SmallBlock052
