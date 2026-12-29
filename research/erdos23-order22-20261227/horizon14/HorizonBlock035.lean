import DeepRows
import Direct
namespace HorizonBlock035
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1536, 512], [(11, 12)]), ([1536, 1536], [(0, 9), (1, 6), (2, 11), (3, 12), (4, 11), (5, 11), (6, 10), (7, 9), (8, 10), (9, 12), (10, 11), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9011608047716491 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(7, 8), (9, 10)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9015995889026123 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(1, 2), (7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(1, 2), (7, 8), (9, 10)]), ([256], [(1, 2), (7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9015996425897035 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(7, 8), (9, 10)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9015997512095819 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(7, 8), (9, 10)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9015997512221771 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(3, 4), (7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(3, 4), (7, 8), (9, 10)]), ([256], [(3, 4), (7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9015999659579467 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(3, 4), (7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(3, 4), (7, 8), (9, 10)]), ([256], [(3, 4), (7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9015999659705419 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(3, 4), (7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(3, 4), (7, 8), (9, 10)]), ([256], [(3, 4), (7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9015999660689483 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9011608047716491, 9015995889026123, 9015996425897035, 9015997512095819, 9015997512221771, 9015999659579467, 9015999659705419, 9015999660689483]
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
end HorizonBlock035
