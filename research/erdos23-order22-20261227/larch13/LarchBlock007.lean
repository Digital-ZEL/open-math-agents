import DeepRows
import Direct
namespace LarchBlock007
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3328, 640], [(0, 8), (1, 9), (2, 3), (3, 12), (5, 11), (6, 8), (7, 9), (8, 12), (9, 11), (10, 12)]), ([1280, 1664], [(0, 10), (1, 6), (2, 11), (3, 12), (4, 11), (5, 11), (6, 7), (7, 9), (9, 10), (11, 12)]), ([384], [(1, 2), (4, 7), (5, 6), (9, 11)]), ([1408], [(1, 2), (4, 7), (5, 6), (9, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2270493734996107 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(8, 9)]), ([1536], [(8, 9)]), ([1792, 1792], [(0, 6), (1, 8), (2, 9), (3, 9), (4, 11), (5, 12), (7, 8), (8, 9), (9, 11), (10, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4508014870669707 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([896, 640], [(11, 12)]), ([384], [(1, 2), (6, 7), (8, 10), (9, 11)]), ([896], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13515214116960331 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([128], [(1, 3), (2, 4), (5, 7), (6, 8), (10, 11)]), ([1152], [(1, 3), (2, 4), (5, 7), (6, 8), (10, 11)]), ([640], [(1, 3), (2, 4), (5, 7), (6, 8), (10, 11)]), ([1664], [(1, 3), (2, 4), (5, 7), (6, 8), (10, 11)]), ([384], [(1, 3), (2, 4), (5, 7), (6, 8), (10, 11)]), ([1408], [(1, 3), (2, 4), (5, 7), (6, 8), (10, 11)]), ([3712, 64], [(1, 3), (2, 4), (5, 7), (6, 8), (10, 12), (11, 12)]), ([3456, 64], [(1, 3), (2, 4), (5, 7), (6, 8), (10, 12), (11, 12)]), ([320], [(10, 11)]), ([192], [(10, 11)]), ([448], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2273792244127819 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1536], [(0, 6), (5, 9), (8, 11)]), ([1792, 1280], [(11, 12)]), ([1792, 768], [(11, 12)]), ([1792], [(0, 6), (5, 9), (8, 11)]), ([3840, 128], [(0, 6), (5, 9), (8, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4508006268994635 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([3584, 384], [(0, 7), (1, 10), (2, 11), (5, 8), (6, 12), (8, 10), (9, 11), (11, 12)]), ([896], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13515214158895179 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1152], [(9, 10)]), ([1792, 1664], [(0, 6), (1, 9), (2, 10), (3, 10), (4, 11), (5, 12), (7, 9), (8, 10), (9, 11), (10, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2256240826780043 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(8, 9)]), ([1536], [(8, 9)]), ([1792, 1280], [(11, 12)]), ([1792, 768], [(11, 12)]), ([1536, 1792], [(8, 9)]), ([1280, 1792], [(0, 8), (1, 3), (2, 6), (3, 11), (4, 12), (5, 9), (6, 8), (7, 11), (9, 12), (10, 12)]), ([768, 1792], [(0, 8), (1, 3), (2, 6), (3, 11), (4, 12), (5, 9), (6, 8), (7, 11), (9, 12), (10, 12)]), ([1792, 1792], [(0, 8), (1, 3), (2, 6), (3, 11), (4, 12), (5, 9), (6, 8), (7, 11), (9, 12), (10, 12)]), ([3840, 128], [(0, 12), (1, 8), (2, 9), (3, 10), (4, 11), (5, 10), (7, 12), (10, 11)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4508566765508683 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [2270493734996107, 4508014870669707, 13515214116960331, 2273792244127819, 4508006268994635, 13515214158895179, 2256240826780043, 4508566765508683]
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
end LarchBlock007
