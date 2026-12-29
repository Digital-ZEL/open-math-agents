import DeepRows
import Direct
namespace SmallBlock015
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 11), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 11), (10, 11)]), ([3584, 256], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 12), (10, 12), (11, 12)]), ([768], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9022631089084491 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(0, 6), (5, 9)]), ([1536], [(0, 6), (5, 9)]), ([3584, 256], [(0, 6), (5, 9)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9029198082409547 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([512], [(0, 6), (4, 7), (5, 9)]), ([1536], [(0, 6), (4, 7), (5, 9)]), ([3584, 256], [(0, 6), (4, 7), (5, 9)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9029198245463115 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12)]), ([128], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)]), ([640], [(0, 1), (2, 5), (3, 6), (4, 7), (9, 10)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13529509911402571 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([512], [(0, 8), (1, 9), (2, 6), (3, 10), (4, 10), (6, 11), (7, 9), (8, 9), (10, 11)]), ([1536], [(0, 8), (1, 9), (2, 3), (3, 6), (4, 10), (6, 11), (7, 8), (8, 9), (9, 11)]), ([3584, 128], [(0, 7), (1, 5), (3, 10), (4, 11), (6, 9)]), ([640], [(0, 7), (1, 5), (3, 10), (4, 11), (6, 9), (8, 10), (9, 11), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13530609494329419 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(6, 7), (9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (5, 11), (7, 12)]), ([128], [(6, 7), (9, 10)]), ([640], [(6, 7), (9, 10)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13532795561384011 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(1, 2), (6, 7), (9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (5, 11)]), ([128], [(1, 2), (6, 7), (9, 10)]), ([640], [(1, 2), (6, 7), (9, 10)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13532795565578315 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(1, 2), (6, 7), (9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (4, 5), (5, 11), (8, 12), (9, 12), (10, 12), (11, 12)]), ([128], [(1, 2), (6, 7), (9, 10)]), ([640], [(1, 2), (6, 7), (9, 10)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13532799860545611 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9022631089084491, 9029198082409547, 9029198245463115, 13529509911402571, 13530609494329419, 13532795561384011, 13532795565578315, 13532799860545611]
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
end SmallBlock015
