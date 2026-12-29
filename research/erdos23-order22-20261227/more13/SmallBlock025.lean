import DeepRows
import Direct
namespace SmallBlock025
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([256], [(7, 8)]), ([768], [(7, 8)]), ([2816, 128], [(7, 8), (11, 12)]), ([640], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 8), (5, 7), (6, 9), (7, 11), (8, 10), (9, 10), (10, 11)]), ([384], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), ([896], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31526299068664203 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([256], [(7, 8)]), ([768], [(7, 8)]), ([2816, 128], [(7, 8), (11, 12)]), ([640], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 8), (5, 7), (6, 9), (7, 11), (8, 10), (9, 10), (10, 11)]), ([384], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), ([896], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31527398580291979 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([256], [(0, 1), (2, 4), (3, 5), (7, 8)]), ([768], [(0, 1), (2, 4), (3, 5), (7, 8)]), ([2816, 128], [(0, 1), (2, 4), (3, 5), (7, 8), (11, 12)]), ([640], [(0, 7), (1, 10), (2, 11), (4, 9), (5, 8), (8, 10), (9, 11), (10, 11)]), ([384], [(0, 7), (1, 10), (2, 11), (4, 8), (5, 9), (8, 9), (9, 10), (10, 11)]), ([896], [(0, 7), (1, 10), (2, 11), (4, 8), (5, 9), (6, 7), (7, 10), (8, 11), (9, 11), (10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31529604046129547 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 7), (1, 9), (2, 10), (4, 8), (5, 11), (6, 12), (8, 9), (9, 10)]), ([256], [(0, 5), (3, 8), (4, 6)]), ([1280], [(9, 10)]), ([768], [(0, 5), (3, 8), (4, 6)]), ([1792], [(0, 5), (3, 8), (4, 6)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4512442983127115 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 7), (1, 9), (2, 10), (3, 10), (4, 8), (5, 11), (6, 12), (8, 9), (9, 10)]), ([256], [(0, 8), (1, 5), (2, 6), (3, 7), (4, 11), (10, 11)]), ([1280], [(9, 10)]), ([768], [(0, 7), (1, 8), (3, 9), (4, 10), (6, 11), (8, 11), (9, 11), (10, 11)]), ([1792], [(0, 7), (1, 8), (3, 9), (4, 10), (6, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4512455858657355 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 7), (1, 9), (2, 10), (4, 8), (5, 11), (6, 12), (8, 11)]), ([256], [(0, 8), (1, 5), (2, 6), (3, 7), (4, 11), (10, 11)]), ([1280], [(9, 10)]), ([768], [(0, 8), (1, 5), (2, 6), (3, 7), (4, 11), (10, 11)]), ([1792], [(0, 7), (1, 8), (2, 9), (4, 10), (5, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4512455866914891 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([512], [(0, 5), (4, 9)]), ([1536], [(0, 5), (4, 9)]), ([3584, 256], [(0, 5), (4, 9)]), ([768], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9009400576686155 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(0, 5), (4, 9)]), ([1536], [(0, 5), (4, 9)]), ([3584, 256], [(0, 5), (4, 9)]), ([768], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9010500079794251 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [31526299068664203, 31527398580291979, 31529604046129547, 4512442983127115, 4512455858657355, 4512455866914891, 9009400576686155, 9010500079794251]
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
end SmallBlock025
