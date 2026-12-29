import DeepRows
import Direct
namespace HorizonBlock022
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(1, 2), (5, 6), (7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(1, 2), (5, 6), (7, 8), (9, 10)]), ([6144, 1536, 1536], [(0, 9), (1, 11), (2, 12), (3, 7), (4, 10), (5, 13), (6, 9), (7, 11), (8, 12), (9, 11), (11, 13), (12, 13)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016046954613131 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([6144, 1536, 1536], [(0, 9), (1, 8), (2, 11), (3, 12), (4, 10), (6, 13), (7, 9), (9, 11), (10, 12), (11, 12), (12, 13)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024800047631243 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([6144, 1536, 1536], [(0, 9), (1, 8), (2, 11), (3, 12), (4, 10), (5, 6), (7, 13), (8, 9), (10, 11), (11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024808688814987 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([6144, 1536, 1536], [(0, 9), (1, 8), (2, 11), (3, 12), (4, 10), (5, 7), (6, 13), (7, 9), (9, 11), (10, 12), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024825867766667 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([6144, 1536, 1536], [(0, 9), (1, 8), (2, 11), (3, 12), (4, 10), (5, 7)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024825935793035 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([512, 512], [(0, 9), (1, 8), (2, 7), (3, 11), (4, 12), (6, 10), (7, 9), (10, 11), (11, 12)]), ([1536, 512], [(11, 12)]), ([512, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 11), (6, 10), (7, 9), (8, 9), (10, 12)]), ([1536, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 11), (6, 10), (7, 9), (8, 9), (10, 12)]), ([256], [(0, 8), (1, 5), (2, 9), (3, 10), (4, 11), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9033596141701195 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([512, 512], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 8), (6, 8), (7, 9), (8, 9), (9, 11), (10, 12)]), ([1536, 512], [(11, 12)]), ([512, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 8), (6, 8), (7, 9), (8, 9), (9, 11), (10, 12)]), ([1536, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (5, 8), (6, 8), (7, 9), (8, 9), (9, 11), (10, 12)]), ([256], [(0, 8), (1, 5), (2, 9), (3, 10), (4, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9033596199307339 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512, 512], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (6, 9), (9, 11), (10, 12)]), ([1536, 512], [(11, 12)]), ([512, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (6, 9), (9, 11), (10, 12)]), ([1536, 1536], [(0, 9), (1, 7), (2, 8), (3, 11), (4, 12), (6, 9), (9, 11), (10, 12)]), ([256], [(0, 8), (1, 5), (2, 9), (3, 10), (4, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9033596325136459 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9016046954613131, 9024800047631243, 9024808688814987, 9024825867766667, 9024825935793035, 9033596141701195, 9033596199307339, 9033596325136459]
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
end HorizonBlock022
