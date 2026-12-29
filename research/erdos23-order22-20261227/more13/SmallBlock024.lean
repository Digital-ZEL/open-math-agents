import DeepRows
import Direct
namespace SmallBlock024
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 11), (6, 10), (7, 9), (8, 9), (10, 12)]), ([256], [(7, 8)]), ([128], [(0, 7), (1, 3), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 10), (8, 9), (9, 11), (10, 11)]), ([384], [(0, 7), (1, 3), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 10), (8, 9), (9, 11), (10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13537189325641803 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 12), (6, 10), (7, 9), (8, 9), (10, 11), (11, 12)]), ([256], [(7, 8)]), ([128], [(0, 7), (1, 4), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 11), (8, 9), (9, 10)]), ([384], [(0, 7), (1, 4), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 11), (8, 9), (9, 10)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13537191490033739 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 12), (6, 10), (7, 9), (8, 9), (10, 11), (11, 12)]), ([256], [(7, 8)]), ([128], [(0, 7), (1, 4), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 11), (8, 9), (9, 10)]), ([384], [(0, 7), (1, 4), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 11), (8, 9), (9, 10)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13537191491016779 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 10), (6, 9), (9, 11), (10, 12), (11, 12)]), ([256], [(7, 8)]), ([128], [(0, 7), (1, 6), (2, 9), (3, 10), (4, 11), (5, 8), (6, 11), (8, 11)]), ([384], [(0, 7), (1, 6), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (8, 9), (9, 10), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13537204475803723 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([512], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 9)]), ([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 11), (4, 6), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27024364801169483 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([512], [(3, 4), (6, 7), (8, 9)]), ([3072, 768], [(0, 8), (1, 10), (2, 11), (4, 6), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27031512700491851 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([512], [(1, 2), (3, 4), (6, 7), (8, 9)]), ([3072, 768], [(0, 8), (1, 10), (2, 11), (4, 6), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27031512704686155 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 9)]), ([3072, 768], [(0, 8), (1, 10), (2, 11), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034798350473291 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [13537189325641803, 13537191490033739, 13537191491016779, 13537204475803723, 27024364801169483, 27031512700491851, 27031512704686155, 27034798350473291]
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
end SmallBlock024
