import DeepRows
import Direct
namespace SmallBlock000
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 1024], [(10, 11)]), ([1024, 1024], [(8, 10), (9, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 17592216418379 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 1024], [(10, 11)]), ([1024, 1024], [(8, 10), (9, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 17592318100555 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(0, 8), (1, 3), (2, 10), (3, 5), (4, 6), (5, 9), (6, 8), (7, 11), (8, 9), (9, 10)]), ([3072, 512], [(0, 8), (1, 3), (2, 10), (3, 5), (4, 6), (5, 9), (6, 8), (7, 12), (8, 9), (9, 10), (11, 12)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030971538806859 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(0, 8), (1, 6), (2, 10), (5, 9), (7, 11), (9, 11)]), ([3072, 512], [(0, 8), (1, 6), (2, 10), (5, 9), (7, 12), (9, 12), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034815534536779 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(0, 9), (1, 7), (2, 6), (3, 10)]), ([3072, 256], [(0, 8), (1, 5), (2, 3), (3, 10), (4, 11), (6, 7), (7, 8), (8, 12), (9, 10), (10, 11), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27035902228367435 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(0, 8), (1, 9), (2, 10), (4, 6), (6, 11), (9, 10)]), ([3072, 128], [(0, 8), (1, 9), (2, 10), (4, 6), (6, 12), (9, 10), (11, 12)]), ([1152], [(0, 8), (1, 9), (2, 10), (4, 6), (6, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 11283190555740555 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024], [(0, 3), (1, 7), (2, 8), (4, 10)]), ([3072, 512], [(0, 3), (1, 7), (2, 8), (4, 10)]), ([1536], [(0, 3), (1, 7), (2, 8), (4, 10)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13517415363250571 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(0, 8), (1, 6), (2, 9), (4, 10), (5, 9), (6, 9), (7, 8), (9, 11), (10, 11)]), ([3072, 128], [(0, 8), (1, 6), (2, 9), (4, 10), (5, 9), (6, 9), (7, 8), (9, 12), (10, 12), (11, 12)]), ([1152], [(0, 8), (1, 6), (2, 9), (4, 10), (5, 9), (6, 9), (7, 8), (9, 11), (10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 20286008943839627 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [17592216418379, 17592318100555, 27030971538806859, 27034815534536779, 27035902228367435, 11283190555740555, 13517415363250571, 20286008943839627]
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
end SmallBlock000
