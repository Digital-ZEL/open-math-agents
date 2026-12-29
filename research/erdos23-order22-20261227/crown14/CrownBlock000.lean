import Crown
import Direct
namespace CrownBlock000
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9007475210651723 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9007750088557643 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
theorem e2 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9007750088558667 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
theorem e3 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 9009399356000331 :=
  Crown.exclude 0 rfl 11 _ (by decide +kernel)
def roots : List Nat := [9007475210651723, 9007750088557643, 9007750088558667, 9009399356000331]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end CrownBlock000
