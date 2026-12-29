import DeepRows
import Direct
namespace SmallBlock023
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 10), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033592907044939 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 5), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033600427432011 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 8), (2, 11), (3, 12), (4, 7), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033609017112651 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 6), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033609017366603 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 6), (5, 11), (6, 7), (7, 12), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033609092601931 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 10), (5, 6), (6, 11), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033611160519755 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 6), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033613312333899 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1536, 1536], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 6), (5, 11), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9033613337499723 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9033592907044939, 9033600427432011, 9033609017112651, 9033609017366603, 9033609092601931, 9033611160519755, 9033613312333899, 9033613337499723]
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
end SmallBlock023
