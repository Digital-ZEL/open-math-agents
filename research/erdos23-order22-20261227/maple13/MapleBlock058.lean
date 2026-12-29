import DeepRows
import Direct
namespace MapleBlock058
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1536, 1536], [(0, 9), (1, 8), (2, 11), (3, 6), (4, 12), (5, 10), (6, 9), (7, 8), (8, 11), (10, 12), (11, 12)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9029191718869067 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1536, 1536], [(5, 6), (8, 9), (10, 11)]), ([3584, 256], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 12), (6, 8), (7, 9), (8, 10), (9, 12), (10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 9029198127765579 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([512], [(0, 5), (3, 8), (4, 9)]), ([1536], [(0, 5), (3, 8), (4, 9)]), ([256], [(0, 5), (3, 8), (4, 9)]), ([1280], [(0, 5), (3, 8), (4, 9)]), ([768], [(0, 5), (3, 8), (4, 9)]), ([1792], [(0, 5), (3, 8), (4, 9)]), ([3840, 128], [(0, 5), (3, 8), (4, 9)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4505824429152331 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([1280, 1280], [(0, 8), (1, 9), (2, 11), (3, 11), (4, 12), (5, 10), (6, 8), (7, 9), (8, 11), (9, 12)]), ([128], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([1152], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([384], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([1408], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([64], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([1088], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([320], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([1344], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([192], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([1216], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([448], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([1472], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([32], [(0, 1), (2, 5), (3, 6), (4, 7), (8, 10)]), ([288], [(10, 11)]), ([160], [(10, 11)]), ([416], [(10, 11)]), ([96], [(10, 11)]), ([352], [(10, 11)]), ([224], [(10, 11)]), ([480], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 19162839482701899 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1792, 768], [(11, 12)]), ([1792], [(0, 7), (1, 8), (2, 9), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4512438703953995 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([512], [(2, 3), (4, 5), (6, 8), (7, 9)]), ([1536], [(2, 3), (4, 5), (6, 8), (7, 9)]), ([1664, 640], [(11, 12)]), ([640, 1664], [(0, 2), (1, 6), (3, 7), (5, 10), (8, 11), (9, 12), (10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 11259559570704523 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([2560, 1280], [(0, 8), (1, 9), (2, 11), (4, 6), (5, 10), (7, 12), (10, 11)]), ([3328, 128], [(0, 8), (1, 9), (2, 12), (4, 6), (5, 10), (7, 11), (10, 11), (11, 12)]), ([3072, 640], [(0, 9), (1, 10), (2, 11), (3, 4), (4, 8), (5, 7), (6, 12), (7, 9), (8, 10), (9, 11)]), ([2304, 640], [(10, 11)]), ([1280, 640], [(0, 8), (1, 9), (2, 12), (4, 6), (5, 10), (7, 11), (10, 12), (11, 12)]), ([3328, 640], [(0, 8), (1, 9), (2, 12), (4, 6), (5, 10), (7, 11), (10, 12), (11, 12)]), ([384, 640], [(11, 12)]), ([384], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22536709170337867 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1792, 1792], [(0, 7), (1, 9), (2, 10), (4, 6), (5, 11), (6, 12), (8, 9), (9, 10), (10, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4512400166426699 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [9029191718869067, 9029198127765579, 4505824429152331, 19162839482701899, 4512438703953995, 11259559570704523, 22536709170337867, 4512400166426699]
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
end MapleBlock058
