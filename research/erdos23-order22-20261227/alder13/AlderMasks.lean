import AlderBlock000
import AlderBlock001
import AlderBlock002
import AlderBlock003
import AlderBlock004
import AlderBlock005
import AlderBlock006
import AlderBlock007
import AlderBlock008
import AlderBlock009
import AlderBlock010
import AlderBlock011

namespace AlderMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((AlderBlock000.roots ++ (AlderBlock001.roots ++ AlderBlock002.roots)) ++ (AlderBlock003.roots ++ (AlderBlock004.roots ++ AlderBlock005.roots))) ++ ((AlderBlock006.roots ++ (AlderBlock007.roots ++ AlderBlock008.roots)) ++ (AlderBlock009.roots ++ (AlderBlock010.roots ++ AlderBlock011.roots))))
theorem reject : Good masks :=
  (join (join (join AlderBlock000.exclude (join AlderBlock001.exclude AlderBlock002.exclude)) (join AlderBlock003.exclude (join AlderBlock004.exclude AlderBlock005.exclude))) (join (join AlderBlock006.exclude (join AlderBlock007.exclude AlderBlock008.exclude)) (join AlderBlock009.exclude (join AlderBlock010.exclude AlderBlock011.exclude))))
end AlderMasks
