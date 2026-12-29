import DeepRows
import Direct
namespace DeepBlock005
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 1024], [(10, 11)]), ([6144, 1024, 1024], [(7, 10), (8, 11), (9, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 8830453774411 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)]), ([1024, 512], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)]), ([3072, 512], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)]), ([512, 512], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024817227438155 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(9, 10)]), ([2048, 512], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)]), ([1024, 512], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)]), ([3072, 512], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)]), ([512, 512], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 5), (2, 6), (3, 9), (4, 10), (7, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024817227569227 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(0, 4), (1, 2), (3, 8), (5, 6), (7, 10)]), ([1024, 512], [(0, 4), (1, 2), (3, 8), (5, 6), (7, 10)]), ([3072, 512], [(0, 4), (1, 2), (3, 8), (5, 6), (7, 10)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030415349000587 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [8830453774411, 9024817227438155, 9024817227569227, 27030415349000587]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end DeepBlock005
