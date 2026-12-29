import DeepRows
import Direct
namespace WideBranch018
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707905419 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707961419 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029707974731 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708040267 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708105803 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708236875 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708294219 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708485707 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9016029707905419, 9016029707961419, 9016029707974731, 9016029708040267, 9016029708105803, 9016029708236875, 9016029708294219, 9016029708485707]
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
end WideBranch018
