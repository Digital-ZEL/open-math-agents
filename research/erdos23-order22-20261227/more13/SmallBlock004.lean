import DeepRows
import Direct
namespace SmallBlock004
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3072, 512], [(0, 8), (1, 9), (3, 6), (4, 10), (7, 11)]), ([1536], [(0, 8), (1, 9), (3, 6), (4, 10), (7, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9027558477994059 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 512], [(0, 8), (1, 9), (4, 10), (7, 11)]), ([1536], [(0, 8), (1, 9), (4, 10), (7, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9031391736305739 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(0, 7), (5, 8), (6, 10)]), ([3072, 512], [(0, 7), (5, 8), (6, 10)]), ([256], [(0, 7), (5, 8), (6, 10)]), ([1280], [(0, 7), (5, 8), (6, 10)]), ([768], [(0, 7), (5, 8), (6, 10)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22522439195984971 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(0, 7), (1, 3), (2, 10), (3, 5), (4, 9), (5, 8), (6, 7), (7, 11), (9, 10)]), ([3072, 512], [(0, 7), (1, 3), (2, 10), (3, 5), (4, 9), (5, 8), (6, 7), (7, 12), (9, 10), (11, 12)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 7), (1, 3), (2, 10), (3, 5), (4, 9), (5, 8), (6, 7), (7, 11), (9, 10)]), ([256], [(0, 8), (1, 3), (2, 10), (3, 6), (4, 11), (5, 7), (6, 8), (7, 9)]), ([768], [(0, 7), (1, 3), (2, 10), (3, 9), (4, 5), (5, 8), (6, 7), (8, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13524012432955467 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(0, 8), (1, 3), (2, 10), (3, 6), (4, 9), (5, 7), (6, 8), (7, 11), (9, 10)]), ([3072, 512], [(0, 8), (1, 3), (2, 10), (3, 6), (4, 9), (5, 7), (6, 8), (7, 12), (9, 10), (11, 12)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 3), (2, 10), (3, 6), (4, 9), (5, 7), (6, 8), (7, 11), (9, 10)]), ([128], [(0, 7), (1, 3), (2, 10), (3, 5), (4, 11), (5, 8), (6, 7), (7, 9), (9, 10), (10, 11)]), ([640], [(0, 5), (3, 7), (4, 9), (8, 11), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13530609502722123 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([3072, 512], [(0, 9), (1, 3), (2, 10), (3, 5), (4, 11), (5, 8), (6, 9), (7, 12), (9, 10), (10, 11)]), ([256], [(0, 8), (1, 3), (2, 4), (3, 10), (4, 11), (5, 8), (6, 9), (7, 10), (8, 11), (9, 11), (10, 11)]), ([768], [(0, 8), (1, 3), (2, 4), (3, 10), (4, 11), (5, 8), (6, 9), (7, 10), (8, 11), (9, 11), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27024353128421451 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([3072, 512], [(0, 9), (1, 3), (2, 10), (3, 6), (4, 11), (5, 8), (6, 9), (7, 12), (8, 9), (9, 10), (10, 11)]), ([256], [(0, 8), (1, 3), (2, 4), (3, 10), (4, 11), (5, 8), (6, 9), (7, 10), (8, 11), (9, 11), (10, 11)]), ([768], [(0, 8), (1, 3), (2, 4), (3, 10), (4, 11), (5, 8), (6, 9), (7, 10), (8, 11), (9, 11), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27026552151677003 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3072, 512], [(0, 9), (1, 6), (2, 10), (4, 11), (5, 6), (6, 7), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), ([256], [(0, 8), (1, 2), (2, 5), (3, 10), (4, 11), (5, 8), (6, 7), (7, 8), (8, 10), (9, 11)]), ([768], [(0, 8), (1, 2), (2, 5), (3, 10), (4, 11), (5, 8), (6, 7), (7, 8), (8, 10), (9, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27026555440007243 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9027558477994059, 9031391736305739, 22522439195984971, 13524012432955467, 13530609502722123, 27024353128421451, 27026552151677003, 27026555440007243]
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
end SmallBlock004
