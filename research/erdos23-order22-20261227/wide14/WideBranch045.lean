import DeepRows
import Direct
namespace WideBranch045
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 11), (4, 7), (5, 8), (6, 12), (7, 13), (8, 9), (9, 10), (10, 11), (11, 13), (12, 13)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18041062207718475 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (4, 7), (5, 8), (6, 12), (7, 13), (8, 9), (9, 10), (10, 11), (11, 13), (12, 13)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18041337085625419 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (4, 7), (5, 8), (6, 12), (7, 13), (8, 9), (9, 10), (10, 11), (11, 13), (12, 13)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18041337622496331 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([512, 512], [(0, 9), (1, 5), (2, 10), (3, 11), (4, 12), (6, 7), (7, 9), (8, 10), (9, 11), (10, 12)]), ([256], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([1280], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([768], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([128], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([640], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 22520198309414987 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([3072, 3072, 512], [(1, 2), (5, 7), (6, 8), (9, 10), (11, 12)]), ([512, 512], [(0, 9), (1, 5), (2, 10), (3, 11), (4, 12), (6, 7), (7, 9), (8, 10), (9, 11), (10, 12)]), ([256], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([1280], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([768], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([128], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([640], [(1, 2), (5, 7), (6, 8), (9, 10)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 22520215489284171 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([512], [(0, 5), (2, 6), (3, 7), (4, 9)]), ([1536], [(0, 5), (2, 6), (3, 7), (4, 9)]), ([2048, 256], [(10, 11)]), ([3072, 256], [(0, 8), (1, 4), (2, 10), (3, 9), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (11, 12)]), ([512, 256], [(0, 5), (2, 6), (3, 7), (4, 9)]), ([2560, 256], [(10, 11)]), ([1536, 256], [(0, 5), (2, 6), (3, 7), (4, 9)]), ([3584, 256], [(0, 5), (2, 6), (3, 7), (4, 9)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9026994844076107 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([3072, 512], [(0, 8), (1, 9), (2, 6), (3, 10), (4, 10), (6, 11), (7, 9), (8, 12), (9, 12), (10, 11)]), ([512, 512], [(0, 8), (1, 9), (2, 3), (3, 6), (4, 10), (6, 11), (7, 12), (10, 11)]), ([1536, 512], [(11, 12)]), ([1536], [(0, 8), (1, 9), (2, 3), (3, 6), (4, 10), (6, 11), (7, 8), (8, 9), (9, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9027009866958923 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([512], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (6, 9), (7, 9), (9, 11), (10, 11)]), ([1536], [(0, 9), (1, 5), (2, 6), (3, 8), (4, 11), (6, 9), (7, 9), (9, 11), (10, 11)]), ([2048, 256], [(10, 11)]), ([3072, 256], [(0, 8), (1, 9), (2, 10), (4, 11), (7, 12)]), ([512, 256], [(0, 8), (1, 9), (2, 3), (3, 10), (4, 11), (7, 12)]), ([2560, 256], [(10, 11)]), ([1536, 256], [(0, 8), (1, 9), (2, 3), (3, 10), (4, 11), (7, 12)]), ([3584, 256], [(0, 8), (1, 9), (2, 3), (3, 10), (4, 11), (7, 12)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9031390733600843 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [18041062207718475, 18041337085625419, 18041337622496331, 22520198309414987, 22520215489284171, 9026994844076107, 9027009866958923, 9031390733600843]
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
end WideBranch045
