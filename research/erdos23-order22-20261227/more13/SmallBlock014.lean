import DeepRows
import Direct
namespace SmallBlock014
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([512], [(0, 7), (1, 6), (2, 9), (4, 10), (5, 8), (8, 11)]), ([1536], [(0, 7), (1, 6), (2, 9), (4, 10), (5, 8), (8, 11)]), ([3584, 256], [(0, 7), (1, 6), (2, 9), (4, 10), (5, 8), (8, 12), (11, 12)]), ([1280], [(0, 7), (1, 6), (2, 9), (4, 10), (5, 8), (8, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4530009532340299 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(0, 5), (4, 9)]), ([1536], [(0, 5), (4, 9)]), ([3584, 256], [(0, 5), (4, 9)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9010516047509579 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([512], [(0, 7), (1, 5), (2, 6), (4, 9)]), ([1536], [(0, 7), (1, 5), (2, 6), (4, 9)]), ([3584, 256], [(0, 7), (1, 5), (2, 6), (4, 9)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9013798690228619 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([512], [(0, 6), (2, 9), (4, 8), (7, 11)]), ([1536], [(0, 6), (2, 9), (4, 8), (7, 11)]), ([3584, 256], [(0, 6), (2, 9), (4, 8), (7, 12), (11, 12)]), ([768], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9013817808066635 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(7, 8), (9, 10)]), ([1536, 1536], [(8, 9), (10, 11)]), ([256], [(7, 8), (9, 10)]), ([768], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9016029707991115 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 11), (7, 9), (8, 9), (9, 11), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 11), (7, 9), (8, 9), (9, 11), (10, 11)]), ([3584, 256], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 12), (7, 9), (8, 9), (9, 12), (10, 12), (11, 12)]), ([768], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9022598868441163 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 11), (7, 9), (8, 9), (9, 11), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 11), (7, 9), (8, 9), (9, 11), (10, 11)]), ([3584, 256], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 12), (7, 9), (8, 9), (9, 12), (10, 12), (11, 12)]), ([768], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9022611753343051 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(0, 9), (1, 6), (2, 7), (3, 5), (4, 11), (10, 11)]), ([1536], [(0, 9), (1, 6), (2, 7), (3, 5), (4, 11), (10, 11)]), ([3584, 256], [(0, 8), (1, 10), (2, 11), (3, 6), (5, 12), (7, 9), (9, 10), (10, 11), (11, 12)]), ([768], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9022613909411915 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [4530009532340299, 9010516047509579, 9013798690228619, 9013817808066635, 9016029707991115, 9022598868441163, 9022611753343051, 9022613909411915]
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
end SmallBlock014
