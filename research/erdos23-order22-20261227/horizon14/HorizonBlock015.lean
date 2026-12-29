import DeepRows
import Direct
namespace HorizonBlock015
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(9, 10)]), ([512], [(8, 9)]), ([1536], [(8, 9)]), ([1024, 256], [(9, 10)]), ([3072, 256], [(9, 10)]), ([1536, 256], [(8, 9), (11, 12)]), ([3584, 256], [(8, 9), (11, 12)]), ([256, 256], [(0, 7), (1, 8), (2, 5), (3, 9), (4, 10), (5, 11), (6, 12), (7, 8), (9, 11), (10, 11)]), ([1280, 256], [(11, 12)]), ([768, 256], [(11, 12)]), ([1792, 256], [(11, 12)]), ([1280], [(9, 10)]), ([768], [(0, 7), (1, 8), (2, 5), (3, 9), (4, 10), (5, 11), (6, 7), (7, 8), (8, 11)]), ([1792], [(0, 7), (1, 8), (2, 5), (3, 9), (4, 10), (5, 11), (6, 7), (7, 8), (8, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 4512430147307595 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(5, 6), (7, 8), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(5, 6), (7, 8), (9, 10)]), ([1536, 1536], [(0, 9), (1, 11), (2, 12), (3, 7), (4, 10), (6, 8), (7, 9), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016046954750347 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024793672288651 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024795752671627 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 12), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024800048679307 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 12), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024800065456523 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 12), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024800114739595 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(9, 10)]), ([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 12), (10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024800232180107 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [4512430147307595, 9016046954750347, 9024793672288651, 9024795752671627, 9024800048679307, 9024800065456523, 9024800114739595, 9024800232180107]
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
end HorizonBlock015
