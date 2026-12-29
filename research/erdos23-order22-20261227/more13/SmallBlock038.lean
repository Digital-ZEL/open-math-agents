import DeepRows
import Direct
namespace SmallBlock038
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9030291230365771 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9030291297474635 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9031390708439115 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9031392814241867 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9034688123705419 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9035788713269323 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9035790860752971 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9035791003097163 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9030291230365771, 9030291297474635, 9031390708439115, 9031392814241867, 9034688123705419, 9035788713269323, 9035790860752971, 9035791003097163]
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
end SmallBlock038
