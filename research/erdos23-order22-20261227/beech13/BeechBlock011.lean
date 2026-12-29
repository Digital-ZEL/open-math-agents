import DeepRows
import Direct
namespace BeechBlock011
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3328, 640], [(0, 7), (1, 10), (2, 11), (4, 5), (5, 9), (6, 12), (8, 10), (9, 11), (10, 11), (11, 12)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22522398414805067 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3328, 640], [(0, 7), (1, 10), (2, 11), (4, 5), (5, 9), (6, 12), (8, 10), (9, 11), (10, 11), (11, 12)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22522400562288715 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1536], [(0, 9), (1, 6), (2, 8), (3, 7), (4, 11), (5, 10), (6, 9), (7, 9), (10, 11)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 6), (6, 7), (7, 12)]), ([3584, 128], [(0, 9), (1, 6), (2, 8), (3, 7), (4, 12), (5, 10), (6, 9), (7, 9), (10, 12), (11, 12)]), ([2560, 1152], [(0, 9), (1, 6), (2, 8), (3, 7), (4, 12), (5, 10)]), ([1536, 1152], [(0, 9), (1, 6), (2, 8), (3, 7), (4, 12), (5, 10), (6, 9), (7, 9), (10, 12), (11, 12)]), ([2304, 1152], [(0, 8), (1, 9), (2, 10), (4, 12), (5, 6), (6, 7), (7, 11), (11, 12)]), ([1152, 1152], [(0, 10), (1, 6), (2, 8), (3, 11), (4, 12), (5, 9), (7, 11), (8, 11), (9, 10), (10, 11), (11, 12)]), ([384, 1152], [(11, 12)]), ([384], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 6), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)]), ([3584, 64], [(0, 6), (1, 9), (2, 10), (3, 9), (4, 11), (5, 8), (6, 7), (7, 12), (8, 12), (9, 10)]), ([3200, 64], [(0, 6), (1, 9), (2, 10), (3, 9), (4, 11), (5, 8), (6, 7), (7, 12), (8, 12), (9, 10)]), ([2432, 64], [(0, 8), (1, 9), (2, 10), (4, 12), (5, 6), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), ([320], [(0, 6), (1, 9), (2, 10), (3, 9), (4, 11), (5, 8), (7, 10), (8, 9), (9, 11), (10, 11)]), ([192], [(10, 11)]), ([448], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 11289787549947979 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([256], [(7, 8)]), ([768], [(7, 8)]), ([896, 640], [(11, 12)]), ([3584, 384], [(0, 3), (1, 7), (2, 8), (4, 9), (5, 10), (6, 11)]), ([896, 384], [(11, 12)]), ([896], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13511350802389067 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(7, 8), (10, 11)]), ([1792], [(7, 8), (10, 11)]), ([3840, 128], [(7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4505802979752011 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(1, 2), (3, 4), (7, 8), (10, 11)]), ([1792], [(1, 2), (3, 4), (7, 8), (10, 11)]), ([3840, 128], [(1, 2), (3, 4), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4505804040504395 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(2, 3), (7, 8), (10, 11)]), ([1792], [(2, 3), (7, 8), (10, 11)]), ([3840, 128], [(2, 3), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4509099341461579 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(7, 8), (10, 11)]), ([1792], [(7, 8), (10, 11)]), ([3840, 128], [(7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4509099351087179 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [22522398414805067, 22522400562288715, 11289787549947979, 13511350802389067, 4505802979752011, 4505804040504395, 4509099341461579, 4509099351087179]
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
end BeechBlock011
