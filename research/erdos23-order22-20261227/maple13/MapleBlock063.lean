import DeepRows
import Direct
namespace MapleBlock063
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 8), (2, 11), (3, 6), (4, 12), (5, 10), (6, 9), (7, 8), (8, 11), (10, 12), (11, 12)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9029193883261003 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 8), (2, 11), (3, 6), (4, 12), (5, 10), (6, 9), (7, 8), (8, 11), (10, 12), (11, 12)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9029193925204043 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([512], [(0, 5), (3, 9), (4, 8)]), ([1536], [(0, 5), (3, 9), (4, 8)]), ([256], [(0, 5), (3, 9), (4, 8)]), ([1280], [(0, 5), (3, 9), (4, 8)]), ([768], [(0, 5), (3, 9), (4, 8)]), ([1792], [(0, 5), (3, 9), (4, 8)]), ([3584, 128], [(0, 5), (3, 9), (4, 8)]), ([3328, 128], [(0, 5), (3, 9), (4, 8)]), ([2816, 128], [(10, 11)]), ([1792, 128], [(0, 5), (3, 9), (4, 8)]), ([3840, 128], [(0, 5), (3, 9), (4, 8)]), ([896, 128], [(11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4510209590761547 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([512], [(4, 5), (8, 9)]), ([1536], [(4, 5), (8, 9)]), ([256], [(0, 6), (4, 8), (5, 9)]), ([1280], [(0, 6), (4, 8), (5, 9)]), ([768], [(0, 6), (4, 8), (5, 9)]), ([1792], [(0, 6), (4, 8), (5, 9)]), ([3584, 128], [(4, 5), (8, 9)]), ([3328, 128], [(0, 6), (4, 8), (5, 9)]), ([2816, 128], [(10, 11)]), ([1792, 128], [(0, 6), (4, 8), (5, 9)]), ([3840, 128], [(0, 6), (4, 8), (5, 9)]), ([896, 128], [(11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4510218176627787 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([256], [(7, 8)]), ([768], [(7, 8)]), ([2816, 128], [(7, 8), (11, 12)]), ([896, 128], [(11, 12)]), ([640], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 11), (8, 9), (9, 10), (10, 11)]), ([3072, 384], [(0, 10), (1, 7), (2, 8), (3, 9), (4, 12), (5, 9), (6, 11), (7, 10), (8, 10), (9, 10), (10, 12), (11, 12)]), ([2560, 384], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 12)]), ([768, 384], [(7, 8)]), ([640, 384], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 12), (5, 8), (6, 7), (7, 11), (8, 10), (9, 12)]), ([384, 384], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 12), (5, 8), (6, 7), (7, 11), (8, 10), (9, 12)]), ([896, 384], [(11, 12)]), ([896], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 11), (8, 9), (9, 10), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31531796625692747 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([256], [(0, 5), (3, 8), (4, 9), (7, 11), (10, 11)]), ([1280], [(0, 5), (3, 8), (4, 9), (7, 11), (10, 11)]), ([768], [(0, 5), (3, 8), (4, 9), (7, 11), (10, 11)]), ([1792], [(0, 5), (3, 8), (4, 9), (7, 11), (10, 11)]), ([3840, 128], [(0, 5), (3, 8), (4, 9), (7, 12), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4505824588470347 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([1280, 1792], [(0, 9), (1, 11), (2, 6), (3, 7), (4, 10), (5, 8)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2264996184721803 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([1280, 1792], [(0, 10), (1, 6), (2, 11), (3, 12), (4, 9), (5, 11), (6, 8), (7, 10), (9, 12), (10, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2264998332205451 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9029193883261003, 9029193925204043, 4510209590761547, 4510218176627787, 31531796625692747, 4505824588470347, 2264996184721803, 2264998332205451]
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
end MapleBlock063
