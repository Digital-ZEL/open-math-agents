import DeepRows
import Direct
namespace WideBranch028
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 8), (4, 12), (5, 13), (6, 9), (7, 10), (8, 11), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18032042319153547 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([512], [(8, 9)]), ([256], [(7, 8)]), ([768], [(7, 8)]), ([2048, 128], [(0, 4), (1, 7), (2, 8), (3, 9), (5, 10), (6, 11)]), ([1024, 128], [(0, 4), (1, 7), (2, 8), (3, 9), (5, 10), (6, 11)]), ([3072, 128], [(0, 4), (1, 7), (2, 8), (3, 9), (5, 10), (6, 11)]), ([512, 128], [(8, 9)]), ([2560, 128], [(8, 9)]), ([256, 128], [(0, 4), (1, 7), (2, 8), (3, 9), (5, 10), (6, 11)]), ([2304, 128], [(0, 4), (1, 7), (2, 8), (3, 9), (5, 10), (6, 11)]), ([768, 128], [(7, 8), (11, 12)]), ([2816, 128], [(7, 8), (11, 12)]), ([128, 128], [(0, 4), (1, 7), (2, 8), (3, 9), (5, 10), (6, 11)]), ([640, 128], [(11, 12)]), ([384, 128], [(11, 12)]), ([896, 128], [(11, 12)]), ([640], [(8, 9)]), ([384], [(0, 4), (1, 7), (2, 8), (3, 9), (5, 10), (6, 11)]), ([896], [(0, 4), (1, 7), (2, 8), (3, 9), (5, 10), (6, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 31526301231822923 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([256], [(7, 8)]), ([768], [(7, 8)]), ([2560, 128], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 8), (5, 7), (6, 9), (7, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), ([256, 128], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 11), (6, 12)]), ([2304, 128], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 11), (6, 12), (9, 10), (10, 11), (11, 12)]), ([768, 128], [(7, 8), (11, 12)]), ([2816, 128], [(7, 8), (11, 12)]), ([640], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 8), (5, 7), (6, 9), (7, 11), (8, 10), (9, 10), (10, 11)]), ([384], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), ([896], [(0, 3), (1, 7), (2, 8), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 31527398579243403 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([2048, 512], [(0, 3), (1, 5), (2, 6), (4, 8), (7, 9), (10, 11)]), ([3072, 3072, 512], [(0, 10), (1, 12), (2, 13), (3, 7), (4, 11), (5, 11), (6, 9), (7, 10), (8, 12), (9, 13), (12, 13)]), ([1536], [(0, 4), (3, 7), (5, 9), (6, 10), (8, 11), (9, 11), (10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 4530013710066059 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([2048, 256], [(0, 1), (2, 4), (3, 5), (7, 8), (10, 11)]), ([3072, 3072, 256], [(0, 10), (1, 7), (2, 12), (3, 13), (4, 13), (5, 9), (6, 11), (7, 10), (8, 10), (9, 12), (10, 13), (11, 12)]), ([1280], [(0, 7), (1, 9), (2, 10), (4, 8), (5, 6), (6, 11), (8, 10)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 4534394560317579 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([2048, 512], [(4, 5), (6, 7), (8, 9), (10, 11)]), ([3072, 3072, 512], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (6, 12), (7, 13)]), ([1536], [(0, 8), (1, 4), (2, 9), (3, 10), (5, 6), (7, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9026994835163275 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([2048, 512], [(1, 2), (4, 7), (5, 6), (8, 9), (10, 11)]), ([3072, 3072, 512], [(0, 8), (1, 9), (2, 10), (3, 4), (4, 11), (5, 7), (6, 12), (7, 13), (12, 13)]), ([1536], [(0, 8), (1, 4), (2, 9), (3, 10), (5, 6), (6, 11), (7, 8), (8, 9), (9, 10), (10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9033591904929931 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([2048, 512], [(2, 3), (4, 5), (6, 7), (8, 9), (10, 11)]), ([3072, 3072, 512], [(0, 8), (1, 9), (2, 10), (3, 6), (4, 11), (5, 7), (6, 12), (7, 13), (11, 12)]), ([1536], [(0, 8), (1, 6), (2, 9), (3, 10), (4, 9), (5, 9), (6, 11), (7, 8), (8, 11), (9, 10)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9033604798220427 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [18032042319153547, 31526301231822923, 31527398579243403, 4530013710066059, 4534394560317579, 9026994835163275, 9033591904929931, 9033604798220427]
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
end WideBranch028
