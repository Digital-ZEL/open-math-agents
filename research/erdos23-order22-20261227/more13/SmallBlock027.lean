import DeepRows
import Direct
namespace SmallBlock027
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([512], [(0, 5), (4, 9), (6, 7)]), ([1536], [(0, 5), (4, 9), (6, 7)]), ([3584, 256], [(0, 5), (4, 9), (6, 7)]), ([768], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9018195449559115 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(0, 5), (1, 2), (4, 9), (6, 7)]), ([1536], [(0, 5), (1, 2), (4, 9), (6, 7)]), ([3584, 256], [(0, 5), (1, 2), (4, 9), (6, 7)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9018196527495243 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 12), (7, 9), (8, 9), (10, 11), (11, 12)]), ([256], [(0, 8), (1, 4), (2, 9), (3, 10), (4, 11), (5, 7), (6, 8), (7, 11), (8, 9), (9, 10), (10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033591997864011 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([512], [(0, 9), (1, 6), (2, 7), (3, 5), (4, 11), (10, 11)]), ([1536], [(0, 9), (1, 6), (2, 7), (3, 5), (4, 11), (10, 11)]), ([3072, 256], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (6, 8), (8, 10), (9, 11), (11, 12)]), ([2560, 256], [(0, 9), (1, 6), (2, 7), (3, 5), (4, 12), (10, 12), (11, 12)]), ([1536, 256], [(0, 9), (1, 6), (2, 7), (3, 5), (4, 12), (10, 12), (11, 12)]), ([3584, 256], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (6, 8), (8, 10), (9, 11), (11, 12)]), ([768], [(0, 8), (1, 6), (2, 11), (3, 4), (4, 10), (5, 9), (6, 8), (7, 10), (9, 11), (10, 11)]), ([128], [(0, 7), (1, 3), (2, 9), (3, 10), (4, 11), (5, 6), (6, 7), (7, 10), (8, 9), (9, 11)]), ([384], [(0, 7), (1, 3), (2, 9), (3, 10), (4, 11), (5, 6), (6, 7), (7, 10), (8, 9), (9, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13526213536782411 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (6, 9), (7, 9), (9, 11), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (6, 9), (7, 9), (9, 11), (10, 11)]), ([3584, 256], [(0, 8), (1, 9), (2, 3), (3, 10), (4, 11), (7, 12)]), ([128], [(0, 7), (1, 5), (3, 10), (4, 11), (6, 9), (9, 10), (10, 11)]), ([640], [(0, 7), (1, 5), (3, 10), (4, 11), (6, 9), (8, 10), (9, 11), (10, 11)]), ([384], [(0, 7), (1, 5), (3, 10), (4, 11), (6, 9), (9, 10), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13534990360971339 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(9, 10)]), ([1536], [(0, 7), (1, 9), (2, 10), (4, 5), (5, 8), (6, 11), (8, 9), (9, 10)]), ([3584, 256], [(0, 7), (1, 9), (2, 10), (4, 5), (5, 8), (6, 12), (8, 9), (9, 10), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13537191540103243 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([1536], [(0, 7), (1, 9), (2, 10), (4, 6), (5, 8), (6, 11), (8, 9), (9, 10), (10, 11)]), ([3584, 256], [(0, 7), (1, 9), (2, 10), (4, 6), (5, 8), (6, 12), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13537191607212107 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(9, 10)]), ([1536], [(0, 7), (1, 9), (2, 10), (5, 8), (6, 11), (8, 9), (9, 10)]), ([3584, 256], [(0, 7), (1, 9), (2, 10), (5, 8), (6, 12), (8, 9), (9, 10), (11, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13537195801516107 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9018195449559115, 9018196527495243, 9033591997864011, 13526213536782411, 13534990360971339, 13537191540103243, 13537191607212107, 13537195801516107]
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
end SmallBlock027
