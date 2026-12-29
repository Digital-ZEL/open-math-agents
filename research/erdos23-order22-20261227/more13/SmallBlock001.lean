import DeepRows
import Direct
namespace SmallBlock001
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(0, 8), (1, 5), (2, 6), (4, 10)]), ([3072, 512], [(0, 8), (1, 5), (2, 6), (4, 10)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27022725335816267 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(0, 8), (1, 4), (2, 10), (3, 6), (4, 7), (5, 9), (6, 8), (7, 11), (8, 11), (9, 10), (10, 11)]), ([3072, 512], [(0, 8), (1, 4), (2, 10), (3, 6), (4, 7), (5, 9), (6, 8), (7, 12), (8, 12), (9, 10), (10, 12), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27022753194383435 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(0, 8), (1, 6), (2, 7), (5, 10)]), ([3072, 512], [(0, 8), (1, 6), (2, 7), (5, 10)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023854773929035 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(0, 8), (1, 6), (2, 10), (3, 4), (4, 7), (5, 9), (7, 11), (9, 10), (10, 11)]), ([3072, 512], [(0, 8), (1, 6), (2, 10), (3, 4), (4, 7), (5, 9), (7, 12), (9, 10), (10, 12), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27026051729266763 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 7), (7, 8), (8, 11), (9, 10)]), ([3072, 256], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 7), (7, 8), (8, 12), (9, 10), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27036993091475531 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10)]), ([3072, 256], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27036995230701643 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10)]), ([3072, 256], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27036995238959179 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(0, 7), (1, 8), (2, 10), (4, 5), (5, 9), (6, 9), (7, 11), (8, 11), (9, 11)]), ([3072, 512], [(0, 7), (1, 8), (2, 10), (4, 5), (5, 9), (6, 9), (7, 12), (8, 12), (9, 12), (11, 12)]), ([256], [(0, 7), (1, 8), (2, 10), (4, 5), (5, 9), (6, 9), (7, 11), (8, 11), (9, 11)]), ([1280], [(0, 7), (1, 8), (2, 10), (4, 5), (5, 9), (6, 9), (7, 11), (8, 11), (9, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22540027108071499 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [27022725335816267, 27022753194383435, 27023854773929035, 27026051729266763, 27036993091475531, 27036995230701643, 27036995238959179, 22540027108071499]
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
end SmallBlock001
