import DeepRows
import Direct
namespace DeepBlock009
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 6), (6, 7), (7, 10), (10, 11), (11, 12)]), ([512], [(8, 9)]), ([256], [(0, 8), (1, 6), (2, 7), (3, 10), (4, 11), (5, 9), (6, 8), (7, 8), (9, 10), (10, 11)]), ([768], [(0, 8), (1, 6), (2, 7), (3, 10), (4, 11), (5, 9), (6, 8), (7, 8), (9, 10), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034843451824203 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 6), (6, 7), (7, 10), (10, 11), (11, 12)]), ([512], [(8, 9)]), ([256], [(0, 8), (1, 6), (2, 7), (3, 10), (4, 11), (5, 9), (6, 8), (7, 8), (9, 10), (10, 11)]), ([768], [(0, 8), (1, 6), (2, 7), (3, 10), (4, 11), (5, 9), (6, 8), (7, 8), (9, 10), (10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034843460212811 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 6), (6, 7), (7, 10), (10, 11), (11, 12)]), ([512], [(8, 9)]), ([256], [(0, 8), (1, 6), (2, 7), (3, 10), (4, 11), (5, 10), (6, 9), (7, 8), (8, 9), (10, 11)]), ([768], [(0, 8), (1, 6), (2, 7), (3, 10), (4, 11), (5, 10), (6, 9), (7, 8), (8, 9), (10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034843460409419 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 6), (6, 7), (7, 10), (10, 11), (11, 12)]), ([512], [(8, 9)]), ([256], [(0, 8), (1, 6), (2, 7), (3, 10), (4, 11), (5, 9), (6, 8), (7, 8), (9, 10), (10, 11)]), ([768], [(0, 8), (1, 6), (2, 7), (3, 10), (4, 11), (5, 9), (6, 8), (7, 8), (9, 10), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034843477186635 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [27034843451824203, 27034843460212811, 27034843460409419, 27034843477186635]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end DeepBlock009
