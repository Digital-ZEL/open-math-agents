import DeepRows
import Direct
namespace DeepBlock006
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(0, 9), (1, 4), (2, 7), (3, 10), (5, 6)]), ([1024, 256], [(0, 9), (1, 4), (2, 7), (3, 10), (5, 6)]), ([3072, 256], [(0, 8), (1, 10), (2, 3), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27031495592511627 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(0, 4), (3, 7), (6, 10)]), ([1024, 256], [(0, 4), (3, 7), (6, 10)]), ([3072, 256], [(0, 4), (3, 7), (6, 10)]), ([1280], [(0, 4), (3, 7), (6, 10)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 22539997060276619 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 11), (7, 10), (10, 12)]), ([512], [(8, 9)]), ([256], [(0, 8), (1, 3), (2, 6), (3, 10), (4, 11), (5, 9), (6, 8), (7, 10), (9, 11), (10, 11)]), ([768], [(0, 8), (1, 3), (2, 6), (3, 10), (4, 11), (5, 9), (6, 8), (7, 10), (9, 11), (10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27026564898166859 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 11), (7, 10), (10, 12)]), ([512], [(8, 9)]), ([256], [(0, 8), (1, 3), (2, 6), (3, 10), (4, 11), (5, 9), (6, 8), (7, 10), (9, 11), (10, 11)]), ([768], [(0, 8), (1, 3), (2, 6), (3, 10), (4, 11), (5, 9), (6, 8), (7, 10), (9, 11), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27026564902361163 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [27031495592511627, 22539997060276619, 27026564898166859, 27026564902361163]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end DeepBlock006
