import DeepRows
import Direct
namespace WideBranch007
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(0, 8), (1, 7), (2, 3), (3, 6), (4, 10), (5, 6), (7, 8), (9, 11)]), ([1024, 512], [(0, 8), (1, 7), (2, 3), (3, 6), (4, 10), (5, 6), (7, 8), (9, 12), (11, 12)]), ([3072, 512], [(0, 8), (1, 7), (2, 3), (3, 6), (4, 10), (5, 6), (7, 8), (9, 12), (11, 12)]), ([7168, 512, 512], [(0, 8), (1, 7), (2, 3), (3, 6), (4, 10), (5, 6), (7, 8), (9, 13), (11, 13), (12, 13)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 7), (2, 3), (3, 6), (4, 10), (5, 6), (7, 8), (9, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9009452040652875 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(0, 7), (1, 5), (2, 10), (3, 6), (4, 8), (6, 11), (7, 10), (8, 10), (9, 11)]), ([1024, 512], [(0, 7), (1, 5), (2, 10), (3, 6), (4, 8), (6, 12), (7, 10), (8, 10), (9, 12), (11, 12)]), ([3072, 512], [(0, 7), (1, 5), (2, 10), (3, 6), (4, 8), (6, 12), (7, 10), (8, 10), (9, 12), (11, 12)]), ([7168, 512, 512], [(0, 7), (1, 5), (2, 10), (3, 6), (4, 8), (6, 13), (7, 10), (8, 10), (9, 13), (11, 13), (12, 13)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 7), (1, 5), (2, 10), (3, 6), (4, 8), (6, 11), (7, 10), (8, 10), (9, 11)]), ([256], [(0, 5), (1, 7), (2, 8), (3, 7), (4, 10), (5, 6), (6, 11), (7, 11), (9, 11)]), ([768], [(0, 5), (1, 7), (2, 8), (3, 7), (4, 10), (5, 6), (6, 11), (7, 11), (9, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 13515205720017291 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 7), (2, 8), (3, 11), (4, 12), (5, 9), (6, 11), (7, 9), (8, 10), (11, 12)]), ([512], [(0, 9), (1, 7), (2, 8), (3, 6), (4, 11), (5, 10), (8, 10)]), ([1536], [(0, 9), (1, 7), (2, 8), (3, 6), (4, 11), (5, 10), (6, 9), (10, 11)]), ([256], [(0, 8), (1, 9), (2, 10), (3, 5), (4, 11), (5, 7), (7, 9), (9, 10)]), ([2048, 128], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8)]), ([1024, 128], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8)]), ([3072, 128], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8)]), ([512, 128], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8)]), ([2560, 128], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8)]), ([1536, 128], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8)]), ([3584, 128], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8)]), ([256, 128], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8)]), ([2304, 128], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8)]), ([384], [(0, 7), (1, 9), (2, 10), (4, 11), (5, 8), (6, 7), (7, 9), (8, 10), (9, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 13541593814472779 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 3), (2, 10), (3, 11), (4, 9), (5, 8), (6, 12), (7, 11), (8, 10), (11, 12)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18014954783901835 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 4), (2, 10), (3, 11), (5, 6), (6, 12), (7, 9), (8, 10), (9, 11), (10, 12)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18015543127312523 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 5), (2, 10), (3, 11), (4, 5), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18016640634062987 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 5), (2, 10), (3, 11), (4, 5), (5, 8), (6, 12), (7, 9), (8, 10), (9, 11), (11, 12)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18016642638940299 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 512], [(0, 9), (1, 6), (2, 10), (3, 11), (4, 10), (5, 10), (6, 12), (7, 9), (8, 12), (9, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18018803074599051 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [9009452040652875, 13515205720017291, 13541593814472779, 18014954783901835, 18015543127312523, 18016640634062987, 18016642638940299, 18018803074599051]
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
end WideBranch007
