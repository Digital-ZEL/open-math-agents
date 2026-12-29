import DeepRows
import Direct
namespace SmallBlock034
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030398303349131 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 768], [(0, 10), (1, 8), (2, 9), (3, 12), (4, 11), (6, 7), (7, 10), (10, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030402648640395 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 6), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (9, 11), (10, 11), (11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030411055081867 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 6), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (9, 11), (10, 11), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030411122182539 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([3072, 512], [(0, 10), (1, 6), (2, 8), (3, 9), (4, 12), (5, 7)]), ([256], [(1, 2), (5, 7), (6, 8)]), ([768], [(1, 2), (5, 7), (6, 8)]), ([128], [(1, 2), (5, 7), (6, 8)]), ([1152], [(1, 2), (5, 7), (6, 8)]), ([640], [(1, 2), (5, 7), (6, 8)]), ([384], [(1, 2), (5, 7), (6, 8)]), ([896], [(1, 2), (5, 7), (6, 8)]), ([64], [(0, 6), (2, 7), (3, 10), (4, 11), (5, 6), (8, 10), (9, 11)]), ([576], [(0, 6), (2, 7), (3, 10), (4, 11), (5, 6), (8, 10), (9, 11)]), ([320], [(0, 6), (2, 7), (3, 10), (4, 11), (5, 6), (8, 10), (9, 11)]), ([832], [(0, 6), (2, 7), (3, 10), (4, 11), (5, 6), (8, 10), (9, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 29273957207181387 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(0, 6), (3, 9), (4, 7), (5, 10)]), ([512], [(0, 6), (3, 9), (4, 7), (5, 10)]), ([1536], [(0, 6), (3, 9), (4, 7), (5, 10)]), ([3584, 256], [(0, 6), (3, 9), (4, 7), (5, 10)]), ([1280], [(0, 6), (3, 9), (4, 7), (5, 10)]), ([128], [(0, 6), (3, 9), (4, 7), (5, 10)]), ([1152], [(0, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), ([640], [(0, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), ([1664], [(0, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), ([384], [(0, 6), (3, 9), (4, 7), (5, 10)]), ([1408], [(0, 6), (3, 7), (4, 9), (5, 10), (8, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2274891856544843 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1536, 1536], [(0, 7), (5, 8), (6, 10), (9, 11)]), ([256], [(0, 7), (5, 8), (6, 10), (9, 11)]), ([1280], [(0, 7), (5, 8), (6, 10), (9, 11)]), ([768], [(0, 7), (5, 8), (6, 10), (9, 11)]), ([1792], [(0, 7), (5, 8), (6, 10), (9, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4508040686502987 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 7), (2, 11), (3, 12), (4, 6), (5, 10), (10, 11), (11, 12)]), ([256], [(0, 5), (4, 8)]), ([1280], [(0, 5), (4, 8)]), ([768], [(0, 5), (4, 8)]), ([1792], [(0, 5), (4, 8)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4516836750211147 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [27030398303349131, 27030402648640395, 27030411055081867, 27030411122182539, 29273957207181387, 2274891856544843, 4508040686502987, 4516836750211147]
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
end SmallBlock034
