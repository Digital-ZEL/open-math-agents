import DeepRows
import Direct
namespace SmallBlock026
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([512], [(0, 6), (5, 9)]), ([1536], [(0, 6), (5, 9)]), ([3584, 256], [(0, 6), (5, 9)]), ([768], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9011597851690059 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(0, 6), (5, 9)]), ([1536], [(0, 6), (5, 9)]), ([3584, 256], [(0, 6), (5, 9)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9011599462302795 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([512], [(0, 5), (4, 9)]), ([1536], [(0, 5), (4, 9)]), ([3584, 256], [(0, 5), (4, 9)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9013797403048011 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([512], [(0, 5), (3, 9), (4, 7), (8, 11), (10, 11)]), ([1536], [(0, 5), (3, 9), (4, 7), (8, 11), (10, 11)]), ([3584, 256], [(0, 5), (3, 9), (4, 7), (8, 12), (10, 12), (11, 12)]), ([768], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9013800720472139 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 3), (3, 6), (4, 11), (6, 9), (7, 9), (8, 11), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 3), (3, 6), (4, 11), (6, 9), (7, 9), (8, 11), (10, 11)]), ([3584, 256], [(0, 9), (1, 5), (2, 3), (3, 6), (4, 12), (6, 9), (7, 9), (8, 12), (10, 12), (11, 12)]), ([768], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9014347363846219 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([512], [(0, 7), (6, 9)]), ([1536], [(0, 7), (6, 9)]), ([3584, 256], [(0, 7), (6, 9)]), ([768], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9015996014691403 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([512], [(0, 7), (1, 5), (2, 6), (4, 9)]), ([1536], [(0, 7), (1, 5), (2, 6), (4, 9)]), ([3584, 256], [(0, 7), (1, 5), (2, 6), (4, 9)]), ([768], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9015997713553483 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(0, 7), (1, 5), (2, 6), (4, 9)]), ([1536], [(0, 7), (1, 5), (2, 6), (4, 9)]), ([3584, 256], [(0, 7), (1, 5), (2, 6), (4, 9)]), ([768], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9017097225050187 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9011597851690059, 9011599462302795, 9013797403048011, 9013800720472139, 9014347363846219, 9015996014691403, 9015997713553483, 9017097225050187]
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
end SmallBlock026
