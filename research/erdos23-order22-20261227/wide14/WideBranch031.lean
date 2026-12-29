import DeepRows
import Direct
namespace WideBranch031
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 5), (4, 6), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18020997735454795 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 5), (2, 6), (3, 10), (4, 11), (7, 12), (8, 13)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18020997777135691 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 5), (4, 6), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18020999882938443 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 5), (4, 6), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18020999908104267 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 5), (4, 6), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 12), (11, 13), (12, 13)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18021002030159947 :=
  DeepRows.exclude 0 rfl t4 3 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (3, 5), (4, 6), (5, 12), (6, 10), (7, 11), (8, 13), (10, 12), (11, 12)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18021017071130699 :=
  DeepRows.exclude 0 rfl t5 3 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (4, 7), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 11), (11, 12), (12, 13)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18023745440782411 :=
  DeepRows.exclude 0 rfl t6 3 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([2048, 512], [(10, 11)]), ([3072, 3072, 512], [(0, 9), (1, 10), (2, 11), (4, 7), (5, 12), (6, 13), (7, 9), (8, 10), (9, 11), (10, 11), (11, 12), (12, 13)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18023762616195147 :=
  DeepRows.exclude 0 rfl t7 3 11 _ (by decide +kernel)
def roots : List Nat := [18020997735454795, 18020997777135691, 18020999882938443, 18020999908104267, 18021002030159947, 18021017071130699, 18023745440782411, 18023762616195147]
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
end WideBranch031
