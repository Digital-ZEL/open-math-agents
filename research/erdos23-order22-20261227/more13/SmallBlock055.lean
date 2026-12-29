import DeepRows
import Direct
namespace SmallBlock055
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034796233594955 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034796282681419 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034800502413387 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3072, 768], [(0, 5), (4, 8), (6, 10), (7, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034800527784011 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034800544094283 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034800561133643 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (3, 6), (4, 7), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (10, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034800561592395 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3072, 768], [(0, 9), (1, 10), (2, 11), (4, 6), (5, 7), (6, 8), (7, 12), (8, 9), (9, 10), (10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27035342200833099 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [27034796233594955, 27034796282681419, 27034800502413387, 27034800527784011, 27034800544094283, 27034800561133643, 27034800561592395, 27035342200833099]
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
end SmallBlock055
