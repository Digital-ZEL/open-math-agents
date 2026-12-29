import DeepRows
import Direct
namespace SmallBlock012
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([512], [(0, 5), (3, 7), (4, 9)]), ([1536], [(0, 5), (3, 7), (4, 9)]), ([3584, 256], [(0, 5), (3, 7), (4, 9)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9026994843097163 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(0, 5), (4, 9)]), ([1536], [(0, 5), (4, 9)]), ([3584, 256], [(0, 5), (4, 9)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9026994901694539 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([512], [(0, 5), (3, 9), (4, 7)]), ([1536], [(0, 5), (3, 9), (4, 7)]), ([3584, 256], [(0, 5), (3, 9), (4, 7)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9028092207110219 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (6, 9), (7, 9), (9, 11), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (6, 9), (7, 9), (9, 11), (10, 11)]), ([3584, 256], [(0, 8), (1, 2), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 12), (8, 9), (9, 10), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9031389794076747 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9031390800713803 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (8, 9), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (8, 9), (10, 11)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9031390809102411 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (6, 9), (7, 9), (9, 11), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (6, 9), (7, 9), (9, 11), (10, 11)]), ([3584, 256], [(0, 8), (1, 9), (2, 3), (3, 10), (4, 11), (7, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9031390867818571 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (8, 9), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (8, 9), (10, 11)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9031392956586059 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9026994843097163, 9026994901694539, 9028092207110219, 9031389794076747, 9031390800713803, 9031390809102411, 9031390867818571, 9031392956586059]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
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
end SmallBlock012
