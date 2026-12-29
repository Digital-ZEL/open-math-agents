import DeepRows
import Direct
namespace HorizonBlock055
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(8, 9), (10, 11)]), ([512, 512], [(8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([2048, 1536], [(8, 9), (10, 11)]), ([512, 1536], [(8, 9), (10, 11)]), ([1536, 1536], [(8, 9), (10, 11)]), ([2048, 256], [(10, 11)]), ([3072, 256], [(0, 8), (1, 10), (2, 11), (3, 7), (4, 12), (5, 6)]), ([2560, 256], [(10, 11)]), ([3584, 256], [(0, 8), (1, 10), (2, 11), (3, 7), (4, 12), (5, 6)]), ([768], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029842776459 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 1536], [(0, 4), (3, 9), (8, 11)]), ([2048, 256], [(10, 11)]), ([2560, 256], [(10, 11)]), ([3072, 3584, 256], [(0, 8), (1, 10), (2, 11), (4, 12), (5, 13), (6, 8), (7, 10), (8, 11), (9, 12), (10, 13), (12, 13)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9017097023785355 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 1536], [(5, 9), (8, 11)]), ([2048, 256], [(10, 11)]), ([2560, 256], [(10, 11)]), ([3072, 3584, 256], [(5, 8), (6, 10), (7, 11), (9, 12)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9020402052367243 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([2048, 256], [(10, 11)]), ([1024, 256], [(9, 10)]), ([3072, 256], [(9, 10)]), ([2560, 256], [(10, 11)]), ([1536, 256], [(0, 8), (1, 9), (2, 3), (3, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)]), ([3584, 256], [(0, 8), (1, 9), (2, 3), (3, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024793663834187 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([2048, 256], [(10, 11)]), ([1024, 256], [(9, 10)]), ([3072, 256], [(9, 10)]), ([2560, 256], [(10, 11)]), ([1536, 256], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 9), (7, 10), (9, 12), (10, 11), (11, 12)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 12), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024800064542795 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([2048, 256], [(10, 11)]), ([1024, 256], [(9, 10)]), ([3072, 256], [(9, 10)]), ([2560, 256], [(10, 11)]), ([1536, 256], [(0, 8), (1, 5), (2, 9), (3, 10), (4, 11), (6, 7), (7, 12)]), ([3584, 256], [(0, 8), (1, 5), (2, 9), (3, 10), (4, 11), (6, 7), (7, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024800106285131 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([2048, 256], [(10, 11)]), ([1024, 256], [(9, 10)]), ([3072, 256], [(9, 10)]), ([2560, 256], [(10, 11)]), ([1536, 256], [(0, 8), (1, 9), (2, 6), (3, 10), (4, 11), (5, 12), (6, 8), (7, 9), (9, 10), (10, 11), (11, 12)]), ([3584, 256], [(0, 8), (1, 9), (2, 6), (3, 10), (4, 11), (5, 12), (6, 8), (7, 9), (9, 10), (10, 11), (11, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024808696219723 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([2048, 256], [(10, 11)]), ([1024, 256], [(9, 10)]), ([3072, 256], [(9, 10)]), ([2560, 256], [(10, 11)]), ([1536, 256], [(0, 8), (1, 9), (3, 6), (4, 10), (5, 11), (6, 12), (7, 8), (8, 9), (9, 12)]), ([3584, 256], [(0, 8), (1, 9), (3, 6), (4, 10), (5, 11), (6, 12), (7, 8), (8, 9), (9, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024809698657355 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9016029842776459, 9017097023785355, 9020402052367243, 9024793663834187, 9024800064542795, 9024800106285131, 9024808696219723, 9024809698657355]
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
end HorizonBlock055
