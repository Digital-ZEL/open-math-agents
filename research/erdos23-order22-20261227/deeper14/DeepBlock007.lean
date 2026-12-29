import DeepRows
import Direct
namespace DeepBlock007
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 6), (6, 12), (7, 10), (10, 11), (11, 12)]), ([512], [(0, 9), (1, 6), (2, 10), (3, 5), (4, 11), (5, 8), (7, 10), (10, 11)]), ([256], [(0, 8), (1, 6), (2, 10), (3, 4), (4, 11), (5, 9), (6, 8), (7, 11), (9, 10)]), ([768], [(0, 8), (1, 6), (2, 10), (3, 4), (4, 11), (5, 9), (6, 8), (7, 8), (8, 10), (9, 11), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27028216325871691 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 7), (6, 11), (8, 11), (9, 10), (10, 11)]), ([512], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 11), (6, 9), (7, 9), (8, 10), (9, 11), (10, 11)]), ([256], [(0, 8), (1, 7), (2, 3), (3, 10), (4, 11), (5, 10), (6, 10), (7, 8), (8, 9), (10, 11)]), ([768], [(0, 8), (1, 7), (2, 3), (3, 10), (4, 11), (5, 10), (6, 10), (7, 8), (8, 9), (10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27028231416776779 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 7), (6, 12), (8, 10), (9, 10)]), ([512], [(0, 9), (1, 7), (2, 10), (3, 5), (4, 11), (5, 8), (6, 8), (8, 10), (10, 11)]), ([256], [(0, 8), (1, 7), (2, 10), (3, 4), (4, 11), (5, 9), (6, 11), (7, 8), (9, 10)]), ([768], [(0, 8), (1, 7), (2, 10), (3, 4), (4, 11), (5, 9), (6, 8), (8, 10), (9, 11), (10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27032631552055371 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 6), (6, 12), (7, 10), (10, 11), (11, 12)]), ([512], [(0, 9), (1, 6), (2, 7), (3, 10), (4, 11), (5, 10), (6, 8), (7, 9), (10, 11)]), ([256], [(0, 8), (1, 6), (2, 10), (3, 4), (4, 11), (5, 9), (6, 8), (7, 11), (9, 10)]), ([768], [(0, 8), (1, 6), (2, 10), (3, 4), (4, 11), (5, 9), (6, 8), (7, 8), (8, 10), (9, 11), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034813395638347 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [27028216325871691, 27028231416776779, 27032631552055371, 27034813395638347]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end DeepBlock007
