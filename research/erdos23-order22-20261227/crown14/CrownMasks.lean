import CrownBlock000
import CrownBlock001
import CrownBlock002
import CrownBlock003
import CrownBlock004
import CrownBlock005

namespace CrownMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((CrownBlock000.roots ++ (CrownBlock001.roots ++ CrownBlock002.roots)) ++ (CrownBlock003.roots ++ (CrownBlock004.roots ++ CrownBlock005.roots)))
theorem reject : Good masks :=
  (join (join CrownBlock000.exclude (join CrownBlock001.exclude CrownBlock002.exclude)) (join CrownBlock003.exclude (join CrownBlock004.exclude CrownBlock005.exclude)))
end CrownMasks
