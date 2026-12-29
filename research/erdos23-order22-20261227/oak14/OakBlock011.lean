import DeepRows
import Direct
namespace OakBlock011
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([2048, 256], [(10, 11)]), ([1024, 256], [(9, 10)]), ([3072, 256], [(9, 10)]), ([2560, 256], [(10, 11)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 7), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (10, 11), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024825817372747 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([2048, 256], [(10, 11)]), ([2560, 256], [(10, 11)]), ([3584, 3584, 256], [(0, 8), (1, 10), (2, 11), (3, 5), (4, 12), (5, 13), (6, 8), (7, 10), (8, 11), (9, 13), (10, 12)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9009406884841867 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([2048, 256], [(10, 11)]), ([2560, 256], [(10, 11)]), ([3584, 3584, 256], [(0, 8), (1, 10), (2, 11), (3, 7), (4, 12), (5, 13), (6, 8), (7, 10), (8, 11), (9, 10), (10, 12), (11, 13), (12, 13)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029841983883 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([512], [(1, 2), (6, 7), (8, 9)]), ([768, 256], [(11, 12)]), ([2048, 768], [(10, 11)]), ([3072, 3072, 768], [(0, 10), (1, 8), (2, 9), (3, 12), (4, 13), (5, 11), (6, 10), (7, 8), (8, 9), (9, 12), (10, 13), (12, 13)]), ([512, 768], [(1, 2), (6, 7), (8, 9)]), ([7168, 256, 768], [(0, 8), (1, 10), (2, 11), (3, 6), (4, 12), (5, 9), (6, 13), (7, 8), (8, 10), (9, 11), (10, 13), (11, 12)]), ([768, 768], [(0, 8), (1, 10), (2, 11), (3, 6), (4, 12), (5, 9), (6, 8), (7, 10), (8, 11), (9, 11), (10, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030411045574731 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [9024825817372747, 9009406884841867, 9016029841983883, 27030411045574731]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end OakBlock011
