import YewBlock000
import YewBlock001
import YewBlock002
import YewBlock003
import YewBlock004
import YewBlock005
import YewBlock006
import YewBlock007

namespace YewMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((YewBlock000.roots ++ YewBlock001.roots) ++ (YewBlock002.roots ++ YewBlock003.roots)) ++ ((YewBlock004.roots ++ YewBlock005.roots) ++ (YewBlock006.roots ++ YewBlock007.roots)))
theorem reject : Good masks :=
  (join (join (join YewBlock000.exclude YewBlock001.exclude) (join YewBlock002.exclude YewBlock003.exclude)) (join (join YewBlock004.exclude YewBlock005.exclude) (join YewBlock006.exclude YewBlock007.exclude)))
end YewMasks
