import DeepRows
import Direct
namespace SmallBlock033
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27022699641571723 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023799153199499 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27023801300683147 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27025998043285899 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27026000190769547 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27026000256838027 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030396089797003 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 9), (5, 12), (6, 8), (7, 10), (8, 11), (10, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030398237280651 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [27022699641571723, 27023799153199499, 27023801300683147, 27025998043285899, 27026000190769547, 27026000256838027, 27030396089797003, 27030398237280651]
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
end SmallBlock033
