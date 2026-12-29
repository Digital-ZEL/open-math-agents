import DeepRows
import Direct
namespace DeepBlock004
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 1024], [(0, 8), (1, 6), (2, 10), (5, 9), (7, 11)]), ([1024, 1024], [(0, 8), (1, 6), (2, 10), (5, 9), (7, 11)]), ([512], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 11), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27028218464770123 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(0, 7), (1, 5), (2, 9), (3, 10), (4, 8), (6, 11)]), ([1024, 512], [(0, 7), (1, 5), (2, 9), (3, 10), (4, 8), (6, 11)]), ([3072, 512], [(0, 7), (1, 5), (2, 9), (3, 10), (4, 8), (6, 11)]), ([1536], [(0, 7), (1, 5), (2, 9), (3, 10), (4, 8), (6, 11), (8, 9), (9, 10)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 13537195818355595 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 10)]), ([1024, 512], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 10)]), ([3072, 512], [(0, 7), (1, 9), (2, 10), (3, 5), (4, 8), (5, 11), (6, 12), (7, 9), (8, 9), (9, 10), (10, 11)]), ([1536], [(0, 7), (1, 9), (2, 10), (3, 5), (4, 8), (5, 11), (6, 7), (7, 9), (8, 10), (9, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 13537204409338251 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024, 1024], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 7), (7, 11), (8, 12), (9, 10)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18029793836734539 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [27028218464770123, 13537195818355595, 13537204409338251, 18029793836734539]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end DeepBlock004
