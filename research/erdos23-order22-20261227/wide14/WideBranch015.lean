import DeepRows
import Direct
namespace WideBranch015
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 12), (4, 13), (5, 9), (6, 10), (7, 11), (8, 12), (9, 13), (10, 13), (11, 13), (12, 13)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18014420135455115 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 12), (4, 13), (5, 9), (6, 10), (7, 11), (8, 12), (9, 13), (10, 13), (11, 13), (12, 13)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18014424497523083 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 12), (4, 13), (5, 9), (6, 10), (7, 11), (8, 12), (9, 13), (10, 13), (11, 13), (12, 13)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18014437182155147 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 12), (4, 13), (5, 9), (6, 10), (7, 11), (8, 12), (9, 13), (10, 13), (11, 13), (12, 13)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18014437249255819 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 12), (4, 13), (5, 9), (6, 10), (7, 11), (8, 12), (9, 13), (10, 13), (11, 13), (12, 13)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18014437315324299 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 12), (4, 13), (5, 9), (6, 10), (7, 11), (8, 12), (9, 13), (10, 13), (11, 13), (12, 13)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18014439387826315 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 12), (4, 13), (5, 9), (6, 10), (7, 11), (8, 12), (9, 13), (10, 13), (11, 13), (12, 13)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18014441493113227 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(9, 10), (11, 12)]), ([7168, 512, 512], [(0, 9), (1, 10), (2, 11), (3, 12), (4, 13), (5, 9), (6, 10), (7, 11), (8, 12), (9, 13), (10, 13), (11, 13), (12, 13)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18014450067057035 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [18014420135455115, 18014424497523083, 18014437182155147, 18014437249255819, 18014437315324299, 18014439387826315, 18014441493113227, 18014450067057035]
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
end WideBranch015
