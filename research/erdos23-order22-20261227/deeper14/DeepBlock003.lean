import DeepRows
import Direct
namespace DeepBlock003
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([2048, 1024], [(10, 11)]), ([1024, 1024], [(8, 10), (9, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 17592370821195 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([2048, 1024], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10), (8, 11)]), ([1024, 1024], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10), (8, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18029795975960651 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([2048, 1024], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10), (8, 11)]), ([1024, 1024], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10), (8, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18029795984218187 :=
  DeepRows.exclude 0 rfl t2 3 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([2048, 1024], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10), (8, 11)]), ([1024, 1024], [(0, 9), (1, 5), (2, 6), (3, 7), (4, 10), (8, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 18029795992737867 :=
  DeepRows.exclude 0 rfl t3 3 11 _ (by decide +kernel)
def roots : List Nat := [17592370821195, 18029795975960651, 18029795984218187, 18029795992737867]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end DeepBlock003
