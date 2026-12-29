import DeepRows
import Direct
namespace WideBranch050
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3072, 3072, 512], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 11), (6, 12), (7, 13)]), ([1536], [(0, 8), (1, 9), (2, 3), (3, 10), (5, 11), (6, 8), (7, 9), (8, 10), (9, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9025893176051851 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 3072, 512], [(0, 10), (1, 12), (2, 13), (3, 8), (4, 11), (6, 9), (7, 10), (8, 12), (9, 13), (10, 12), (12, 13)]), ([1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9029198178165131 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)]), ([3072, 3072, 512], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10), (11, 12)]), ([512, 512], [(0, 8), (1, 9), (3, 5), (4, 10), (6, 11), (7, 12), (10, 11)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 9), (3, 5), (4, 10), (6, 11), (7, 8), (8, 9), (9, 10), (10, 11)]), ([128], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)]), ([1152], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)]), ([640], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)]), ([1664], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)]), ([64], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)]), ([576], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)]), ([192], [(10, 11)]), ([704], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 11277150678222923 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(0, 2), (1, 6), (3, 7), (5, 9), (8, 10)]), ([512], [(0, 2), (1, 6), (3, 7), (5, 9), (8, 10)]), ([512, 256], [(0, 2), (1, 6), (3, 7), (5, 9), (8, 10), (11, 12)]), ([2560, 256], [(0, 2), (1, 6), (3, 7), (5, 9), (8, 10), (11, 12)]), ([512, 1280], [(0, 2), (1, 6), (3, 7), (5, 9), (8, 10)]), ([2560, 1280], [(0, 2), (1, 6), (3, 7), (5, 9), (8, 10)]), ([768], [(0, 2), (1, 6), (3, 7), (5, 9), (8, 10)]), ([128], [(0, 2), (1, 6), (3, 7), (5, 9), (8, 10)]), ([640], [(0, 2), (1, 6), (3, 7), (5, 9), (8, 10)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 22522406929827979 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(1, 2), (5, 8), (6, 7), (9, 10)]), ([3072, 3072, 512], [(1, 2), (5, 8), (6, 7), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 5), (2, 10), (3, 11), (4, 12), (6, 7), (7, 13), (8, 9), (9, 10), (10, 11), (11, 12), (12, 13)]), ([256], [(1, 2), (5, 8), (6, 7), (9, 10)]), ([768], [(1, 2), (5, 8), (6, 7), (9, 10)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27023815116654667 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([256], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([768], [(1, 2), (5, 7), (6, 8), (9, 10)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27025996960041035 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(1, 3), (2, 4), (5, 7), (6, 8), (9, 10)]), ([3072, 3072, 512], [(1, 3), (2, 4), (5, 7), (6, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (10, 12), (11, 13)]), ([256], [(1, 3), (2, 4), (5, 7), (6, 8), (9, 10)]), ([768], [(1, 3), (2, 4), (5, 7), (6, 8), (9, 10)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27025998008621131 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 7), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 10), (10, 12), (11, 13)]), ([256], [(7, 8), (9, 10)]), ([768], [(7, 8), (9, 10)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030394939709515 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9025893176051851, 9029198178165131, 11277150678222923, 22522406929827979, 27023815116654667, 27025996960041035, 27025998008621131, 27030394939709515]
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
end WideBranch050
