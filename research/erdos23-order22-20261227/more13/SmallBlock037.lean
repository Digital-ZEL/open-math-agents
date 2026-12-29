import DeepRows
import Direct
namespace SmallBlock037
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 11), (4, 6), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27030961870936139 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (4, 6), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 12)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27032612216313931 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (3, 4), (4, 6), (5, 9), (6, 8), (7, 12), (8, 10), (9, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27032614372382795 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034798354667595 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([3072, 768], [(0, 8), (1, 10), (2, 11), (4, 5), (5, 9), (6, 12), (7, 8), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 27034802649634891 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([512], [(4, 5), (8, 9)]), ([1536], [(4, 5), (8, 9)]), ([3584, 256], [(4, 5), (8, 9), (11, 12)]), ([1792, 256], [(11, 12)]), ([1280], [(0, 7), (1, 8), (2, 10), (4, 6), (5, 9), (6, 11), (7, 11), (8, 11), (9, 11)]), ([768], [(0, 7), (1, 8), (2, 9), (4, 6), (5, 10), (6, 11), (7, 11), (8, 11), (9, 11), (10, 11)]), ([1792], [(0, 7), (1, 8), (2, 9), (4, 6), (5, 10), (6, 11), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4514633549546571 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 11), (10, 11)]), ([1536], [(0, 7), (1, 9), (2, 10), (4, 8), (5, 11), (6, 11), (9, 11), (10, 11)]), ([3584, 256], [(0, 7), (1, 9), (2, 10), (4, 8), (5, 12), (6, 12), (9, 12), (10, 12), (11, 12)]), ([1792, 256], [(11, 12)]), ([1280], [(0, 7), (1, 8), (2, 10), (4, 9), (5, 11), (6, 9), (9, 10), (10, 11)]), ([768], [(0, 7), (1, 8), (2, 9), (4, 10), (5, 11), (6, 10), (10, 11)]), ([1792], [(0, 7), (1, 8), (2, 9), (4, 10), (5, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4519031461713995 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9028092131874891 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [27030961870936139, 27032612216313931, 27032614372382795, 27034798354667595, 27034802649634891, 4514633549546571, 4519031461713995, 9028092131874891]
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
end SmallBlock037
