import DeepRows
import Direct
namespace SmallBlock045
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 6), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023818280409163 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 6), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023818346272843 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (5, 6), (6, 9), (7, 12), (9, 10), (10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023820414190667 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 11), (4, 7), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023832225486923 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (4, 7), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023833303423051 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 7), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023835450906699 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 7), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023835460278347 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 7), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023835593250891 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [27023818280409163, 27023818346272843, 27023820414190667, 27023832225486923, 27023833303423051, 27023835450906699, 27023835460278347, 27023835593250891]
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
end SmallBlock045
