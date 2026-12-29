import DeepRows
import Direct
namespace DeepBlock014
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024, 256], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 9), (6, 11), (9, 12), (11, 12)]), ([3072, 256], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 9), (6, 11), (9, 12), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 13526194209294731 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([6144, 1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 11), (7, 13), (8, 10), (9, 10), (11, 12)]), ([512], [(0, 3), (1, 8), (2, 9), (4, 7), (5, 10), (7, 11), (10, 11)]), ([256], [(0, 3), (1, 8), (2, 9), (4, 7), (5, 10), (7, 11), (10, 11)]), ([768], [(0, 3), (1, 8), (2, 9), (4, 7), (5, 10), (7, 11), (10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27022166931347531 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([6144, 1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 12), (6, 13), (7, 10), (10, 11), (11, 12), (12, 13)]), ([512], [(8, 9)]), ([256], [(0, 4), (1, 8), (2, 9), (3, 4), (4, 7), (5, 10), (6, 11), (7, 8), (8, 9)]), ([768], [(0, 4), (1, 8), (2, 9), (3, 4), (4, 7), (5, 10), (6, 11), (7, 8), (8, 9)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27022701739907147 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([6144, 1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 7), (6, 13), (7, 10), (10, 11), (11, 12)]), ([512], [(8, 9)]), ([256], [(0, 7), (1, 8), (2, 9), (3, 4), (4, 6), (5, 10), (6, 11), (10, 11)]), ([768], [(0, 7), (1, 8), (2, 9), (3, 4), (4, 6), (5, 10), (6, 11), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030428386072651 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [13526194209294731, 27022166931347531, 27022701739907147, 27030428386072651]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end DeepBlock014
