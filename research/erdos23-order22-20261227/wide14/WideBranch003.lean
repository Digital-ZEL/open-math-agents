import DeepRows
import Direct
namespace WideBranch003
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(2, 3), (5, 6), (8, 9), (10, 11)]), ([1024, 512], [(0, 8), (1, 9), (3, 5), (4, 10), (7, 11)]), ([3072, 512], [(0, 8), (1, 9), (3, 5), (4, 10), (7, 11)]), ([1536], [(0, 8), (1, 9), (3, 5), (4, 10), (7, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9029748911048779 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([1024, 512], [(0, 5), (4, 9), (7, 10), (8, 11)]), ([3072, 512], [(0, 5), (4, 9), (7, 10), (8, 11)]), ([512, 512], [(0, 5), (4, 9), (7, 10), (8, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18016601861470283 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([1024, 512], [(0, 6), (5, 9), (7, 10), (8, 11)]), ([3072, 512], [(0, 6), (5, 9), (7, 10), (8, 11)]), ([512, 512], [(0, 6), (5, 9), (7, 10), (8, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18018805214020683 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(1, 2), (4, 6), (5, 7), (9, 10)]), ([1024, 512], [(0, 9), (1, 10), (2, 5), (3, 11), (4, 7), (5, 12), (6, 8), (7, 10), (8, 12), (10, 11)]), ([3072, 512], [(0, 9), (1, 5), (2, 10), (3, 11), (4, 5), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (11, 12)]), ([2048, 256], [(0, 8), (1, 5), (2, 7), (3, 11), (4, 9), (6, 10)]), ([1024, 256], [(1, 2), (4, 6), (5, 7), (9, 10)]), ([3072, 256], [(1, 2), (4, 6), (5, 7), (9, 10)]), ([512, 256], [(0, 5), (1, 8), (2, 9), (3, 8), (4, 7), (5, 11), (6, 10), (7, 12), (8, 11), (10, 11), (11, 12)]), ([2560, 256], [(0, 5), (1, 8), (2, 9), (3, 8), (4, 7), (5, 11), (6, 10), (7, 12), (8, 11), (10, 11), (11, 12)]), ([1280], [(1, 2), (4, 6), (5, 7), (9, 10)]), ([768], [(0, 5), (2, 8), (3, 9), (4, 5), (6, 11), (7, 8), (8, 9), (9, 11), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 22520240118827147 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([6144, 1024, 512], [(0, 9), (1, 10), (2, 6), (3, 11), (4, 8), (5, 12), (7, 13), (8, 12)]), ([3072, 512], [(0, 9), (1, 6), (2, 10), (3, 11), (4, 8), (5, 10), (6, 12), (7, 9), (8, 12), (9, 11), (10, 12), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27026021664557451 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([6144, 1024, 512], [(0, 9), (1, 10), (2, 6), (3, 11), (4, 8), (5, 12), (7, 13), (8, 13), (12, 13)]), ([3072, 512], [(0, 9), (1, 6), (2, 10), (3, 11), (4, 8), (5, 10), (6, 12), (7, 9), (8, 12), (9, 11), (10, 12), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27026047434361227 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([512], [(8, 9)]), ([1024, 256], [(0, 8), (1, 7), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 8), (9, 10)]), ([3072, 256], [(0, 8), (1, 7), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 8), (9, 10)]), ([512, 256], [(0, 7), (1, 8), (2, 9), (4, 10), (5, 11), (6, 12)]), ([2560, 256], [(0, 7), (1, 8), (2, 9), (4, 10), (5, 11), (6, 12)]), ([768], [(0, 7), (1, 8), (2, 9), (4, 10), (5, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030428235073931 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(8, 9)]), ([1024, 256], [(0, 8), (1, 7), (2, 10), (3, 11), (4, 9), (5, 6), (6, 12), (7, 8), (9, 10), (10, 11)]), ([3072, 256], [(0, 8), (1, 7), (2, 10), (3, 11), (4, 9), (5, 6), (6, 12), (7, 8), (9, 10), (10, 11)]), ([512, 256], [(0, 7), (1, 8), (2, 9), (3, 6), (4, 10), (5, 11), (6, 12), (10, 12), (11, 12)]), ([2560, 256], [(0, 7), (1, 8), (2, 9), (3, 6), (4, 10), (5, 11), (6, 12), (10, 12), (11, 12)]), ([768], [(0, 7), (1, 8), (2, 9), (3, 6), (4, 10), (5, 11), (6, 7), (7, 8), (8, 9)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030428352514443 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9029748911048779, 18016601861470283, 18018805214020683, 22520240118827147, 27026021664557451, 27026047434361227, 27030428235073931, 27030428352514443]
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
end WideBranch003
