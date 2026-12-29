import DeepRows
import Direct
namespace LarchBlock006
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1792], [(0, 7), (1, 8), (2, 10), (4, 11)]), ([3328, 576], [(1, 2), (5, 6), (8, 10), (9, 11)]), ([1792, 576], [(0, 5), (1, 8), (2, 9), (3, 8), (4, 12), (5, 7), (6, 11), (9, 12), (10, 12)]), ([320], [(1, 2), (5, 6), (8, 10), (9, 11)]), ([832], [(1, 2), (5, 6), (8, 10), (9, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 6757641430894987 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(8, 9)]), ([1536], [(8, 9)]), ([1792, 1792], [(0, 6), (1, 8), (2, 9), (3, 9), (4, 11), (5, 12), (7, 8), (8, 9), (9, 11), (10, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4508014887446923 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([896, 640], [(11, 12)]), ([384], [(6, 7), (8, 10), (9, 11)]), ([896], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13515214112766027 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([512], [(0, 9), (1, 6), (2, 7), (3, 8), (4, 11), (5, 6), (6, 10), (7, 9), (8, 10)]), ([1536], [(0, 9), (1, 6), (2, 7), (3, 8), (4, 11), (5, 6), (6, 10), (7, 9), (8, 9), (10, 11)]), ([256], [(7, 8)]), ([1280], [(7, 8)]), ([1408, 1408], [(0, 7), (1, 5), (2, 9), (3, 11), (4, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), ([64], [(5, 6), (7, 9), (8, 10), (9, 11), (10, 11)]), ([320], [(10, 11)]), ([192], [(10, 11)]), ([448], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2282594796374091 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1536], [(0, 5), (4, 9), (8, 11)]), ([1792, 1280], [(11, 12)]), ([1792, 768], [(11, 12)]), ([1792], [(0, 5), (4, 9), (8, 11)]), ([3840, 128], [(0, 5), (4, 9), (8, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4505802962581579 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([3584, 384], [(0, 7), (1, 10), (2, 11), (4, 5), (5, 8), (6, 12), (8, 10), (9, 11), (11, 12)]), ([896], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13515214192449611 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([1536], [(0, 6), (4, 9), (5, 10), (8, 11)]), ([1280], [(9, 10)]), ([1792, 768], [(11, 12)]), ([1792], [(0, 6), (4, 9), (5, 10), (8, 11)]), ([3840, 128], [(0, 6), (4, 9), (5, 10), (8, 12), (11, 12)]), ([1152], [(9, 10)]), ([3328, 640], [(0, 6), (4, 9), (5, 10), (8, 11)]), ([1792, 640], [(0, 6), (4, 9), (5, 10), (8, 11)]), ([1664, 640], [(11, 12)]), ([1664], [(0, 6), (4, 9), (5, 10), (8, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2256236519556171 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(3, 4), (8, 9)]), ([1536], [(3, 4), (8, 9)]), ([1792, 1280], [(11, 12)]), ([1792, 768], [(11, 12)]), ([1536, 1792], [(3, 4), (8, 9)]), ([1280, 1792], [(0, 8), (1, 6), (2, 11), (4, 12), (5, 9), (7, 10), (9, 11), (10, 12)]), ([768, 1792], [(0, 8), (1, 6), (2, 11), (4, 12), (5, 9), (6, 8), (7, 8), (8, 11), (9, 12), (10, 12)]), ([1792, 1792], [(0, 8), (1, 6), (2, 11), (4, 12), (5, 9), (6, 8), (7, 8), (8, 11), (9, 12), (10, 12)]), ([3840, 128], [(0, 12), (1, 8), (2, 9), (3, 10), (4, 11), (5, 6), (6, 10), (7, 11), (8, 11), (9, 12), (10, 11), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4509116521322571 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [6757641430894987, 4508014887446923, 13515214112766027, 2282594796374091, 4505802962581579, 13515214192449611, 2256236519556171, 4509116521322571]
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
end LarchBlock006
