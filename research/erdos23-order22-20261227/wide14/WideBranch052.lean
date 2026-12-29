import DeepRows
import Direct
namespace WideBranch052
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 10), (10, 12), (11, 13)]), ([256], [(7, 8), (9, 10)]), ([768], [(7, 8), (9, 10)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030398186100811 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 10), (10, 12), (11, 13)]), ([256], [(7, 8), (9, 10)]), ([768], [(7, 8), (9, 10)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030398187083851 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 10), (10, 12), (11, 13)]), ([256], [(7, 8), (9, 10)]), ([768], [(7, 8), (9, 10)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030402514622539 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 10), (10, 12), (11, 13)]), ([256], [(7, 8), (9, 10)]), ([768], [(7, 8), (9, 10)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030402515081291 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(2, 3), (7, 8), (9, 10)]), ([3072, 3072, 512], [(2, 3), (7, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 7), (2, 10), (3, 11), (4, 12), (5, 10), (6, 10), (7, 13), (8, 9), (9, 13), (10, 11), (11, 12)]), ([256], [(2, 3), (7, 8), (9, 10)]), ([768], [(2, 3), (7, 8), (9, 10)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030404670228555 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(5, 6), (7, 8), (9, 10)]), ([3072, 3072, 512], [(5, 6), (7, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 10), (10, 12), (11, 13)]), ([256], [(5, 6), (7, 8), (9, 10)]), ([768], [(5, 6), (7, 8), (9, 10)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030411104426059 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(2, 3), (5, 6), (7, 8), (9, 10)]), ([3072, 3072, 512], [(2, 3), (5, 6), (7, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 10), (10, 12), (11, 13)]), ([256], [(2, 3), (5, 6), (7, 8), (9, 10)]), ([768], [(2, 3), (5, 6), (7, 8), (9, 10)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030411104557131 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(1, 3), (2, 4), (5, 6), (7, 8), (9, 10)]), ([3072, 3072, 512], [(1, 3), (2, 4), (5, 6), (7, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 10), (10, 12), (11, 13)]), ([256], [(1, 3), (2, 4), (5, 6), (7, 8), (9, 10)]), ([768], [(1, 3), (2, 4), (5, 6), (7, 8), (9, 10)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030411105015883 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [27030398186100811, 27030398187083851, 27030402514622539, 27030402515081291, 27030404670228555, 27030411104426059, 27030411104557131, 27030411105015883]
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
end WideBranch052
