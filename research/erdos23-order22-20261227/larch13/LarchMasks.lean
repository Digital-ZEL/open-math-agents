import LarchBlock000
import LarchBlock001
import LarchBlock002
import LarchBlock003
import LarchBlock004
import LarchBlock005
import LarchBlock006
import LarchBlock007
import LarchBlock008
import LarchBlock009
import LarchBlock010
import LarchBlock011

namespace LarchMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((LarchBlock000.roots ++ (LarchBlock001.roots ++ LarchBlock002.roots)) ++ (LarchBlock003.roots ++ (LarchBlock004.roots ++ LarchBlock005.roots))) ++ ((LarchBlock006.roots ++ (LarchBlock007.roots ++ LarchBlock008.roots)) ++ (LarchBlock009.roots ++ (LarchBlock010.roots ++ LarchBlock011.roots))))
theorem reject : Good masks :=
  (join (join (join LarchBlock000.exclude (join LarchBlock001.exclude LarchBlock002.exclude)) (join LarchBlock003.exclude (join LarchBlock004.exclude LarchBlock005.exclude))) (join (join LarchBlock006.exclude (join LarchBlock007.exclude LarchBlock008.exclude)) (join LarchBlock009.exclude (join LarchBlock010.exclude LarchBlock011.exclude))))
end LarchMasks
