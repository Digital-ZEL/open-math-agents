import FirBlock000
import FirBlock001
import FirBlock002
import FirBlock003
import FirBlock004
import FirBlock005
import FirBlock006
import FirBlock007

namespace FirMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((FirBlock000.roots ++ FirBlock001.roots) ++ (FirBlock002.roots ++ FirBlock003.roots)) ++ ((FirBlock004.roots ++ FirBlock005.roots) ++ (FirBlock006.roots ++ FirBlock007.roots)))
theorem reject : Good masks :=
  (join (join (join FirBlock000.exclude FirBlock001.exclude) (join FirBlock002.exclude FirBlock003.exclude)) (join (join FirBlock004.exclude FirBlock005.exclude) (join FirBlock006.exclude FirBlock007.exclude)))
end FirMasks
