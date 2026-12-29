import DeepRows
import Direct
namespace MapleBlock051
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 8), (2, 11), (3, 5), (4, 12), (5, 10), (6, 9), (7, 8), (8, 11), (9, 10), (10, 12), (11, 12)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9026992796145739 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 8), (2, 7), (3, 11), (4, 12), (5, 7), (6, 10), (7, 9), (9, 11), (10, 12)]), ([3584, 256], [(0, 8), (1, 9), (3, 10), (4, 11), (5, 7), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033588750489675 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 7), (2, 11), (3, 6), (4, 12), (5, 10), (6, 9), (8, 11), (10, 12), (11, 12)]), ([256], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 11), (7, 9)]), ([768], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 11), (7, 9), (9, 10), (10, 11)]), ([3584, 128], [(0, 7), (1, 9), (2, 10), (3, 10), (4, 11), (5, 12), (6, 7), (7, 9), (8, 10), (9, 11), (10, 12)]), ([2816, 128], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 12), (7, 9), (9, 10), (10, 12), (11, 12)]), ([384], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 11), (7, 9)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13524018799908939 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1536], [(0, 7), (5, 9), (6, 10), (8, 11)]), ([1280], [(9, 10)]), ([1792, 768], [(11, 12)]), ([1792], [(0, 7), (5, 9), (6, 10), (8, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4512404373275723 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1792, 768], [(11, 12)]), ([1792], [(0, 7), (1, 8), (2, 9), (3, 8), (4, 10), (5, 11), (6, 7), (7, 9), (9, 10), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4512431158401099 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([256], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 11)]), ([768], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 11)]), ([2816, 128], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 12), (11, 12)]), ([896, 128], [(11, 12)]), ([3072, 640], [(0, 10), (1, 7), (2, 9), (3, 8), (4, 12), (5, 11), (6, 10), (8, 9), (10, 12)]), ([2304, 640], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 12), (11, 12)]), ([768, 640], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 12), (11, 12)]), ([640, 640], [(0, 7), (1, 10), (2, 11), (4, 12), (5, 9), (6, 7), (7, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), ([384, 640], [(11, 12)]), ([896, 640], [(11, 12)]), ([384], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 11), (9, 10), (10, 11)]), ([896], [(0, 8), (1, 5), (2, 6), (3, 10), (4, 11), (9, 10), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31529621224757323 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1536], [(0, 7), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 11), (7, 9), (8, 9), (9, 10), (10, 11)]), ([1792, 1280], [(11, 12)]), ([1792, 768], [(11, 12)]), ([1792], [(0, 7), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 11), (7, 9), (8, 9), (9, 10), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4514599189682251 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1792, 768], [(11, 12)]), ([1536, 1792], [(0, 7), (1, 9), (2, 10), (4, 5), (5, 11), (6, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), ([1280, 1792], [(9, 10)]), ([768, 1792], [(0, 7), (1, 9), (2, 10), (4, 5), (5, 11), (6, 12), (7, 8)]), ([1792, 1792], [(0, 7), (1, 9), (2, 10), (4, 5), (5, 11), (6, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4512415131703371 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9026992796145739, 9033588750489675, 13524018799908939, 4512404373275723, 4512431158401099, 31529621224757323, 4514599189682251, 4512415131703371]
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
end MapleBlock051
