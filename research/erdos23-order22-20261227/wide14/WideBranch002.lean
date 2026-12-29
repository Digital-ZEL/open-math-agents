import DeepRows
import Direct
namespace WideBranch002
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([1024, 512], [(0, 9), (1, 5), (2, 8), (3, 10), (4, 11), (6, 7)]), ([3072, 512], [(0, 9), (1, 5), (2, 8), (3, 10), (4, 11), (6, 7)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18034208047958091 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([1024, 512], [(0, 9), (1, 7), (2, 8), (3, 10), (4, 11), (5, 6)]), ([3072, 512], [(0, 9), (1, 7), (2, 8), (3, 10), (4, 11), (5, 6)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18040804169816139 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([1024, 512], [(0, 9), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11)]), ([3072, 512], [(0, 9), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18045186986935371 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([1024, 512], [(0, 9), (1, 7), (2, 8), (3, 6), (4, 10), (5, 11)]), ([3072, 512], [(0, 9), (1, 7), (2, 8), (3, 6), (4, 10), (5, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18045186999518283 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(0, 6), (1, 7), (3, 4), (5, 9), (8, 10)]), ([512], [(0, 6), (1, 7), (3, 4), (5, 9), (8, 10)]), ([3072, 256], [(0, 8), (1, 10), (2, 5), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 12), (9, 11), (10, 11), (11, 12)]), ([512, 256], [(0, 6), (1, 7), (3, 4), (5, 9), (8, 10), (11, 12)]), ([2560, 256], [(0, 6), (1, 7), (3, 4), (5, 9), (8, 10), (11, 12)]), ([768], [(0, 6), (1, 7), (3, 4), (5, 9), (8, 10)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030402598832267 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1024], [(0, 4), (3, 7), (6, 9), (8, 10)]), ([512], [(0, 4), (3, 7), (6, 9), (8, 10)]), ([3072, 256], [(0, 8), (1, 10), (2, 11), (3, 6), (4, 12), (5, 6), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), ([512, 256], [(0, 4), (3, 7), (6, 9), (8, 10), (11, 12)]), ([2560, 256], [(0, 4), (3, 7), (6, 9), (8, 10), (11, 12)]), ([768], [(0, 4), (3, 7), (6, 9), (8, 10)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27030411138048395 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 8), (2, 9), (3, 11), (4, 12), (5, 7), (6, 12), (7, 12), (8, 10), (9, 10)]), ([1024, 512], [(0, 9), (1, 7), (2, 10), (3, 6), (4, 11), (5, 8), (8, 12)]), ([3072, 512], [(0, 9), (1, 7), (2, 10), (3, 6), (4, 11), (5, 8), (8, 12)]), ([256], [(0, 8), (1, 7), (2, 10), (3, 4), (4, 11), (5, 9), (6, 11), (7, 8), (9, 10)]), ([768], [(0, 8), (1, 7), (2, 10), (3, 4), (4, 11), (5, 9), (6, 8), (8, 10), (9, 11), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 27034830575310923 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1024, 1024], [(0, 10), (1, 6), (2, 7), (3, 11), (4, 12), (5, 11), (6, 8), (7, 10), (9, 10), (10, 12)]), ([512], [(6, 7), (8, 9)]), ([1536], [(6, 7), (8, 9)]), ([256], [(0, 5), (3, 8), (4, 9), (7, 11), (9, 11), (10, 11)]), ([1280], [(0, 5), (3, 8), (4, 9), (7, 11), (9, 11), (10, 11)]), ([768], [(0, 5), (3, 8), (4, 9), (7, 11), (10, 11)]), ([1792], [(0, 5), (3, 8), (4, 9), (7, 11), (10, 11)]), ([128], [(6, 7), (8, 9)]), ([384], [(6, 7), (8, 9)]), ([64], [(0, 6), (1, 3), (2, 10), (3, 8), (4, 11), (5, 7), (7, 8), (8, 10), (9, 11)]), ([576], [(0, 5), (3, 9), (4, 8), (6, 7), (7, 11), (8, 9), (9, 11), (10, 11)]), ([192], [(0, 6), (1, 3), (2, 10), (3, 8), (4, 11), (5, 7), (7, 8), (8, 10), (9, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 6766420344182859 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [18034208047958091, 18040804169816139, 18045186986935371, 18045186999518283, 27030402598832267, 27030411138048395, 27034830575310923, 6766420344182859]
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
end WideBranch002
