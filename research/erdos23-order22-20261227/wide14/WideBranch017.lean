import DeepRows
import Direct
namespace WideBranch017
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(6, 7), (8, 9), (10, 11)]), ([512, 512], [(6, 7), (8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(6, 7), (8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(6, 7), (8, 9), (10, 11)]), ([1536, 1536], [(6, 7), (8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016012661880907 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707581515 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707597899 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707704395 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707712587 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707728971 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707770763 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707835467 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9016012661880907, 9016029707581515, 9016029707597899, 9016029707704395, 9016029707712587, 9016029707728971, 9016029707770763, 9016029707835467]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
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
end WideBranch017
