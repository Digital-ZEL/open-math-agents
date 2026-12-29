import DeepRows
import Direct
namespace HorizonBlock016
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 6), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 10), (10, 11), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024808637573515 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 6), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 10), (10, 11), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024808638744971 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 6), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 10), (10, 11), (11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024808654350731 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 6), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 10), (10, 11), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024808687905163 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 6), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 10), (10, 11), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024808704674187 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 7), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (10, 11), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024825818483083 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 7), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (10, 11), (11, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024825818614155 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 7), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (10, 11), (11, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024825868814731 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9024808637573515, 9024808638744971, 9024808654350731, 9024808687905163, 9024808704674187, 9024825818483083, 9024825818614155, 9024825868814731]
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
end HorizonBlock016
