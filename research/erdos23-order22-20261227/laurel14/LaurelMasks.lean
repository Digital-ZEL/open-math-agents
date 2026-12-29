import LaurelBlock000
import LaurelBlock001
import LaurelBlock002
import LaurelBlock003
import LaurelBlock004
import LaurelBlock005
import LaurelBlock006
import LaurelBlock007

namespace LaurelMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((LaurelBlock000.roots ++ LaurelBlock001.roots) ++ (LaurelBlock002.roots ++ LaurelBlock003.roots)) ++ ((LaurelBlock004.roots ++ LaurelBlock005.roots) ++ (LaurelBlock006.roots ++ LaurelBlock007.roots)))
theorem reject : Good masks :=
  (join (join (join LaurelBlock000.exclude LaurelBlock001.exclude) (join LaurelBlock002.exclude LaurelBlock003.exclude)) (join (join LaurelBlock004.exclude LaurelBlock005.exclude) (join LaurelBlock006.exclude LaurelBlock007.exclude)))
end LaurelMasks
