import Crown
import Direct
namespace CrownBlock004
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029774678091 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9016029841785931 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9020402052366411 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9024792518788171 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
def roots : List Nat := [9016029774678091, 9016029841785931, 9020402052366411, 9024792518788171]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end CrownBlock004
