import DeepRows
import Direct
namespace WideBranch019
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708564555 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708684171 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708691851 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708818507 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029708819339 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029709088843 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029709342795 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([2048, 512], [(8, 9), (10, 11)]), ([3072, 3072, 512], [(7, 8), (9, 10), (11, 12)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([1024, 1536], [(7, 8), (9, 10)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029709534283 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9016029708564555, 9016029708684171, 9016029708691851, 9016029708818507, 9016029708819339, 9016029709088843, 9016029709342795, 9016029709534283]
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
end WideBranch019
