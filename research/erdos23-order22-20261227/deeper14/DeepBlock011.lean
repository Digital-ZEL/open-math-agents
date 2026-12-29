import DeepRows
import Direct
namespace DeepBlock011
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(0, 5), (4, 8), (7, 10)]), ([2048, 512], [(5, 6), (8, 9), (10, 11)]), ([1024, 512], [(0, 5), (4, 8), (7, 10)]), ([3072, 512], [(0, 5), (4, 8), (7, 10)]), ([512, 512], [(5, 6), (8, 9), (10, 11)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 5), (4, 8), (7, 10)]), ([256], [(0, 5), (4, 8), (7, 10)]), ([768], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9011605925214283 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([6144, 1024, 1024], [(0, 10), (1, 9), (2, 11), (3, 12), (4, 7), (5, 8), (6, 13), (7, 10), (8, 9), (9, 11), (10, 12), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040793307154571 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(0, 5), (4, 8), (7, 10)]), ([1024, 512], [(0, 5), (4, 8), (7, 10)]), ([3072, 512], [(0, 5), (4, 8), (7, 10)]), ([256], [(0, 5), (4, 8), (7, 10)]), ([768], [(0, 5), (4, 8), (7, 10)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034800527325259 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 7), (2, 8), (3, 11), (4, 12), (5, 11), (6, 9), (7, 10), (8, 10), (9, 10), (10, 12)]), ([512], [(0, 9), (1, 7), (2, 8), (3, 4), (4, 11), (5, 11), (6, 10), (7, 9), (8, 9), (10, 11)]), ([1536], [(0, 9), (1, 7), (2, 8), (3, 4), (4, 11), (5, 11), (6, 10), (7, 9), (8, 9), (10, 11)]), ([256], [(7, 8)]), ([128], [(0, 7), (1, 3), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 10), (8, 9), (9, 11), (10, 11)]), ([384], [(0, 7), (1, 3), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 10), (8, 9), (9, 11), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 13538288837138507 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [9011605925214283, 18040793307154571, 27034800527325259, 13538288837138507]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end DeepBlock011
