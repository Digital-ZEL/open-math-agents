import DeepRows
import Direct
namespace DeepBlock008
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 6), (7, 10), (10, 11), (11, 12)]), ([512], [(0, 9), (1, 6), (2, 7), (3, 10), (4, 11), (5, 10), (6, 8), (7, 9), (10, 11)]), ([256], [(0, 8), (1, 6), (2, 10), (3, 5), (4, 11), (5, 9), (7, 10), (8, 9), (10, 11)]), ([768], [(0, 8), (1, 6), (2, 10), (3, 5), (4, 11), (5, 9), (6, 8), (7, 8), (8, 10), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034817690605643 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 6), (7, 10), (10, 11), (11, 12)]), ([512], [(0, 9), (1, 6), (2, 10), (3, 7), (4, 11), (5, 8), (6, 7), (7, 9), (8, 9), (9, 10), (10, 11)]), ([256], [(0, 8), (1, 6), (2, 10), (3, 5), (4, 11), (5, 9), (7, 10), (10, 11)]), ([768], [(0, 8), (1, 6), (2, 10), (3, 5), (4, 11), (5, 9), (6, 8), (7, 8), (8, 10), (10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034817707382859 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (7, 10), (10, 11), (11, 12)]), ([512], [(0, 9), (1, 6), (2, 7), (3, 10), (4, 11), (5, 6), (6, 8), (7, 9), (8, 9), (9, 10), (10, 11)]), ([256], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 11), (6, 8), (7, 8), (8, 10), (9, 11)]), ([768], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 11), (6, 8), (7, 8), (8, 10), (9, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034817749125195 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (8, 10), (9, 10)]), ([512], [(1, 2), (5, 6), (8, 9)]), ([256], [(0, 8), (1, 5), (2, 7), (3, 10), (4, 11), (7, 8), (9, 10), (10, 11)]), ([768], [(0, 8), (1, 5), (2, 7), (3, 10), (4, 11), (7, 8), (9, 10), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034834871388235 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [27034817690605643, 27034817707382859, 27034817749125195, 27034834871388235]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end DeepBlock008
