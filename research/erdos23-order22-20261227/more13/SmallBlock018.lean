import DeepRows
import Direct
namespace SmallBlock018
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(0, 10), (1, 7), (2, 9), (3, 8), (4, 11), (5, 6), (6, 8), (7, 8), (8, 10), (9, 10)]), ([512], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 11), (8, 9), (9, 10), (10, 11)]), ([3072, 256], [(0, 10), (1, 7), (2, 9), (3, 8), (4, 12), (5, 6), (6, 8), (7, 8), (8, 10), (9, 10), (11, 12)]), ([2560, 256], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), ([768, 256], [(11, 12)]), ([768], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 11), (8, 9), (9, 10), (10, 11)]), ([128], [(0, 7), (1, 6), (2, 10), (4, 11), (5, 9), (9, 10), (10, 11)]), ([640], [(0, 7), (1, 6), (2, 10), (4, 11), (5, 9), (6, 7), (8, 10), (9, 11), (10, 11)]), ([384], [(0, 7), (1, 6), (2, 10), (4, 11), (5, 9), (9, 10), (10, 11)]), ([896], [(0, 7), (1, 6), (2, 10), (4, 11), (5, 9), (6, 7), (8, 10), (9, 11), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31531798907394123 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([3072, 512], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([256], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([1280], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([768], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([1792], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([128], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([1152], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([384], [(0, 6), (2, 8), (3, 7), (4, 10)]), ([1408], [(0, 6), (2, 8), (3, 7), (4, 10)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2261173722486859 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 5), (2, 6), (4, 10), (9, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9008326826334283 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 6), (2, 7), (5, 10), (9, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9009456264447051 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 5), (2, 6), (3, 11), (4, 12), (7, 8), (8, 10), (10, 11), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9013850020059211 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 10), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9025346569836619 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 6), (3, 10), (4, 6), (5, 10), (6, 11), (7, 12), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9025359454738507 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 10), (4, 7), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9025376634607691 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [31531798907394123, 2261173722486859, 9008326826334283, 9009456264447051, 9013850020059211, 9025346569836619, 9025359454738507, 9025376634607691]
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
end SmallBlock018
