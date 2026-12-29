import DeepRows
import Direct
namespace SmallBlock010
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 7), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9024834575079499 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 6), (4, 7), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9024843022669899 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 6), (4, 7), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9024843081390155 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 6), (4, 7), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9024843097905227 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 6), (5, 7), (6, 11), (7, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9024847296529483 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 6), (5, 7), (6, 11), (7, 12), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9024851620856907 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(0, 7), (1, 6), (2, 10), (5, 9)]), ([512], [(0, 7), (1, 6), (2, 10), (5, 9)]), ([3072, 256], [(0, 7), (1, 6), (2, 10), (5, 9)]), ([2560, 256], [(0, 7), (1, 6), (2, 10), (5, 9)]), ([1280, 256], [(11, 12)]), ([768, 256], [(11, 12)]), ([1280], [(0, 7), (1, 6), (2, 10), (5, 9)]), ([768], [(0, 7), (1, 6), (2, 10), (5, 9)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22524597538723915 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3072, 512], [(0, 9), (1, 10), (2, 11), (3, 5), (4, 6), (5, 12), (6, 10), (7, 11), (8, 11), (10, 12), (11, 12)]), ([256], [(0, 8), (1, 6), (2, 7), (3, 4), (4, 11), (5, 11), (6, 8), (7, 8), (9, 11), (10, 11)]), ([1280], [(0, 8), (1, 6), (2, 7), (3, 4), (4, 11), (5, 11), (6, 8), (7, 8), (9, 11), (10, 11)]), ([768], [(0, 8), (1, 6), (2, 7), (3, 4), (4, 11), (5, 11), (6, 8), (7, 8), (9, 11), (10, 11)]), ([128], [(0, 7), (1, 3), (2, 8), (3, 10), (4, 11), (5, 6), (6, 7), (7, 10), (9, 11)]), ([640], [(0, 7), (1, 3), (2, 8), (3, 10), (4, 11), (5, 6), (6, 7), (7, 10), (9, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22524651058239563 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9024834575079499, 9024843022669899, 9024843081390155, 9024843097905227, 9024847296529483, 9024851620856907, 22524597538723915, 22524651058239563]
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
end SmallBlock010
