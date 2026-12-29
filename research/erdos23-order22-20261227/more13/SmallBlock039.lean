import DeepRows
import Direct
namespace SmallBlock039
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 11), (5, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9037989883754571 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9037989884008523 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9037989959243851 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 12), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9037994178975819 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 12), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9037994220656715 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(0, 10), (1, 6), (2, 7), (3, 9), (4, 11), (5, 6), (6, 8), (7, 8), (8, 10), (9, 10)]), ([512], [(0, 9), (1, 5), (2, 3), (3, 10), (4, 11), (6, 7), (7, 9), (8, 10), (9, 11), (10, 11)]), ([3072, 256], [(0, 10), (1, 6), (2, 7), (3, 9), (4, 12), (5, 6), (6, 8), (7, 8), (8, 10), (9, 10), (11, 12)]), ([2560, 256], [(0, 9), (1, 5), (2, 3), (3, 10), (4, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), ([1280, 256], [(11, 12)]), ([768, 256], [(11, 12)]), ([1280], [(0, 10), (1, 6), (2, 7), (3, 9), (4, 11), (5, 6), (6, 8), (7, 10), (8, 10), (10, 11)]), ([768], [(0, 9), (1, 5), (2, 3), (3, 10), (4, 11), (6, 7), (7, 9), (8, 10), (9, 11), (10, 11)]), ([128], [(0, 7), (1, 2), (2, 5), (3, 10), (4, 11), (5, 7), (6, 8), (8, 9), (9, 10), (10, 11)]), ([640], [(0, 7), (1, 2), (2, 5), (3, 10), (4, 11), (5, 7), (6, 8), (8, 9), (9, 10), (10, 11)]), ([384], [(0, 7), (1, 2), (2, 5), (3, 10), (4, 11), (5, 7), (6, 8), (8, 10), (9, 11)]), ([896], [(0, 7), (1, 2), (2, 5), (3, 10), (4, 11), (5, 7), (6, 8), (8, 10), (9, 11)]), ([64], [(0, 6), (2, 10), (3, 8), (4, 11), (8, 9), (9, 10)]), ([576], [(0, 6), (2, 10), (3, 8), (4, 11), (5, 6), (7, 9), (8, 10), (9, 10), (10, 11)]), ([192], [(0, 6), (2, 10), (3, 8), (4, 11), (5, 6), (8, 10), (9, 10), (10, 11)]), ([704], [(0, 6), (2, 10), (3, 8), (4, 11), (5, 6), (8, 10), (9, 10), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 24772565058783307 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([512], [(8, 9)]), ([3072, 768], [(0, 3), (1, 8), (2, 9), (4, 7), (5, 10), (6, 11)]), ([768, 768], [(0, 3), (1, 8), (2, 9), (4, 7), (5, 10), (6, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27022149718054987 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(8, 9)]), ([3072, 768], [(0, 7), (1, 8), (2, 9), (5, 10), (6, 11)]), ([768, 768], [(0, 7), (1, 8), (2, 9), (5, 10), (6, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030428267518027 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9037989883754571, 9037989884008523, 9037989959243851, 9037994178975819, 9037994220656715, 24772565058783307, 27022149718054987, 27030428267518027]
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
end SmallBlock039
