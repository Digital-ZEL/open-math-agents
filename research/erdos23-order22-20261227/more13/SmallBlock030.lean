import DeepRows
import Direct
namespace SmallBlock030
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1536, 1536], [(8, 9), (10, 11)]), ([256], [(0, 8), (1, 4), (2, 6), (3, 10), (4, 11), (5, 9), (6, 8), (7, 11), (9, 10)]), ([768], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9012718371674187 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1536, 1536], [(0, 5), (4, 8), (7, 10), (9, 11)]), ([256], [(0, 5), (4, 8), (7, 10), (9, 11)]), ([768], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9016003971725387 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1536, 1536], [(0, 5), (4, 8), (7, 10), (9, 11)]), ([256], [(0, 5), (4, 8), (7, 10), (9, 11)]), ([768], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9016021151725643 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1536, 1536], [(8, 9), (10, 11)]), ([256], [(0, 8), (1, 4), (2, 7), (3, 10), (4, 11), (5, 9), (6, 8), (7, 11), (8, 11), (9, 10)]), ([768], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9017133532190795 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1536, 1536], [(2, 3), (8, 9), (10, 11)]), ([256], [(0, 8), (1, 6), (3, 7), (4, 10), (5, 11), (7, 8), (9, 10), (10, 11)]), ([768], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9020995767698507 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1536], [(0, 9), (1, 5), (2, 8), (4, 11), (6, 7), (7, 10), (8, 9), (10, 11)]), ([3584, 256], [(0, 8), (1, 2), (2, 9), (3, 10), (4, 11), (5, 8), (6, 7), (7, 12), (8, 9), (9, 10), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9027541503379531 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1536], [(0, 9), (1, 8), (2, 11), (3, 5), (4, 7), (5, 10), (6, 7), (7, 9), (9, 11)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9035790870124619 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(0, 5), (3, 7), (4, 9), (8, 10)]), ([512], [(0, 5), (3, 7), (4, 9), (8, 10)]), ([1536], [(0, 5), (3, 7), (4, 9), (8, 10)]), ([3584, 256], [(0, 5), (3, 7), (4, 9), (8, 10), (11, 12)]), ([768], [(0, 5), (3, 7), (4, 9), (8, 10)]), ([128], [(0, 5), (3, 7), (4, 9), (8, 10)]), ([640], [(0, 5), (3, 7), (4, 9), (8, 10)]), ([384], [(0, 5), (3, 7), (4, 9), (8, 10)]), ([896], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13513000136939595 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9012718371674187, 9016003971725387, 9016021151725643, 9017133532190795, 9020995767698507, 9027541503379531, 9035790870124619, 13513000136939595]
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
end SmallBlock030
