import DeepRows
import Direct
namespace WideBranch012
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 8), (5, 12), (6, 8), (7, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040812592175179 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 7), (5, 8), (6, 12), (7, 10), (8, 11), (10, 12), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18045189147001931 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([512, 512], [(0, 9), (1, 7), (2, 10), (3, 11), (4, 12)]), ([256], [(7, 8), (9, 10)]), ([768], [(7, 8), (9, 10)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030419828443211 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([512, 512], [(0, 9), (1, 7), (2, 10), (3, 11), (4, 12), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), ([256], [(7, 8), (9, 10)]), ([768], [(7, 8), (9, 10)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030419828508747 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(2, 3), (7, 8), (9, 10)]), ([512, 512], [(0, 9), (1, 7), (2, 10), (3, 11), (4, 12), (5, 10), (6, 8), (7, 9), (8, 9), (9, 11), (10, 12), (11, 12)]), ([256], [(2, 3), (7, 8), (9, 10)]), ([768], [(2, 3), (7, 8), (9, 10)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030430372923467 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(5, 6), (7, 8), (9, 10)]), ([512, 512], [(0, 9), (1, 7), (2, 10), (3, 11), (4, 12), (6, 8), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), ([256], [(5, 6), (7, 8), (9, 10)]), ([768], [(5, 6), (7, 8), (9, 10)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030445464029259 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(1, 2), (5, 6), (7, 8), (9, 10)]), ([512, 512], [(0, 9), (1, 7), (2, 10), (3, 11), (4, 12), (6, 8), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), ([256], [(1, 2), (5, 6), (7, 8), (9, 10)]), ([768], [(1, 2), (5, 6), (7, 8), (9, 10)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030445464094795 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(1, 2), (5, 6), (7, 8), (9, 10)]), ([3072, 3072, 512], [(1, 2), (5, 6), (7, 8), (9, 10), (11, 12)]), ([512, 512], [(0, 9), (1, 7), (2, 10), (3, 11), (4, 12), (6, 8), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), ([256], [(1, 2), (5, 6), (7, 8), (9, 10)]), ([768], [(1, 2), (5, 6), (7, 8), (9, 10)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030445465143371 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [18040812592175179, 18045189147001931, 27030419828443211, 27030419828508747, 27030430372923467, 27030445464029259, 27030445464094795, 27030445465143371]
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
end WideBranch012
