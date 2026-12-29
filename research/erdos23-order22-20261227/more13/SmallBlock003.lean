import DeepRows
import Direct
namespace SmallBlock003
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3072, 512], [(0, 9), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 18045185384973387 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 512], [(0, 9), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 18045188077454411 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3072, 512], [(0, 9), (1, 6), (2, 7), (3, 10), (4, 11), (5, 8), (8, 12), (9, 10)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 18045191290291275 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3072, 512], [(0, 9), (1, 6), (2, 10), (3, 4), (4, 11), (5, 8), (7, 12), (8, 9), (9, 10), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27027149017913419 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([3072, 256], [(0, 8), (1, 10), (2, 6), (3, 6), (4, 11), (5, 9), (6, 12), (7, 8), (8, 10), (9, 12), (10, 11), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27027663336052811 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(0, 5), (4, 8), (7, 10)]), ([3072, 512], [(0, 5), (4, 8), (7, 10)]), ([256], [(0, 5), (4, 8), (7, 10)]), ([768], [(0, 5), (4, 8), (7, 10)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030402481207371 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(0, 5), (4, 8), (7, 10)]), ([3072, 512], [(0, 5), (4, 8), (7, 10)]), ([256], [(0, 5), (4, 8), (7, 10)]), ([768], [(0, 5), (4, 8), (7, 10)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030419661207627 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3072, 256], [(0, 8), (1, 3), (2, 10), (3, 5), (4, 11), (5, 9), (6, 8), (7, 12), (8, 9), (9, 10), (10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27035352405448779 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [18045185384973387, 18045188077454411, 18045191290291275, 27027149017913419, 27027663336052811, 27030402481207371, 27030419661207627, 27035352405448779]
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
end SmallBlock003
