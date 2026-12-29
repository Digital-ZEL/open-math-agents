import Crown
import Direct
namespace CrownBlock003
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016012536087627 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016012595791947 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029711729739 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029715957835 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
def roots : List Nat := [9016012536087627, 9016012595791947, 9016029711729739, 9016029715957835]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end CrownBlock003
