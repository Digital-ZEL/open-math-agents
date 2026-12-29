import DeepRows
import Direct
namespace SmallBlock002
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(0, 7), (1, 8), (2, 10), (5, 9), (6, 9), (8, 11), (9, 11)]), ([3072, 512], [(0, 7), (1, 8), (2, 10), (5, 9), (6, 9), (8, 12), (9, 12), (11, 12)]), ([256], [(0, 7), (1, 8), (2, 10), (5, 9), (6, 9), (8, 11), (9, 11)]), ([1280], [(0, 7), (1, 8), (2, 10), (5, 9), (6, 9), (8, 11), (9, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22540031369484363 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(0, 5), (4, 8), (7, 10)]), ([3072, 512], [(0, 5), (4, 8), (7, 10)]), ([256], [(0, 5), (4, 8), (7, 10)]), ([768], [(0, 5), (4, 8), (7, 10)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034800527456331 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(0, 5), (4, 8), (7, 10)]), ([3072, 512], [(0, 5), (4, 8), (7, 10)]), ([256], [(0, 5), (4, 8), (7, 10)]), ([768], [(0, 5), (4, 8), (7, 10)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034817707653195 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(0, 8), (7, 10)]), ([3072, 512], [(0, 8), (7, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (7, 10)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9007370518692939 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(0, 8), (1, 6), (2, 7), (5, 10)]), ([3072, 512], [(0, 8), (1, 6), (2, 7), (5, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 6), (2, 7), (5, 10)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9007807005393995 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(0, 8), (1, 5), (2, 6), (4, 10)]), ([3072, 512], [(0, 8), (1, 5), (2, 6), (4, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 5), (2, 6), (4, 10)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9016573163542603 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([3072, 512], [(0, 7), (1, 9), (2, 10), (4, 5), (5, 8), (6, 11), (7, 12), (8, 12), (11, 12)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 7), (1, 9), (2, 10), (4, 5), (5, 8), (6, 11), (8, 9), (9, 10)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13537208719972427 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3072, 512], [(0, 9), (1, 7), (2, 8), (5, 10), (6, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 18042437679219787 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [22540031369484363, 27034800527456331, 27034817707653195, 9007370518692939, 9007807005393995, 9016573163542603, 13537208719972427, 18042437679219787]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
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
end SmallBlock002
