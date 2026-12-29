import BeechBlock000
import BeechBlock001
import BeechBlock002
import BeechBlock003
import BeechBlock004
import BeechBlock005
import BeechBlock006
import BeechBlock007
import BeechBlock008
import BeechBlock009
import BeechBlock010
import BeechBlock011

namespace BeechMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((BeechBlock000.roots ++ (BeechBlock001.roots ++ BeechBlock002.roots)) ++ (BeechBlock003.roots ++ (BeechBlock004.roots ++ BeechBlock005.roots))) ++ ((BeechBlock006.roots ++ (BeechBlock007.roots ++ BeechBlock008.roots)) ++ (BeechBlock009.roots ++ (BeechBlock010.roots ++ BeechBlock011.roots))))
theorem reject : Good masks :=
  (join (join (join BeechBlock000.exclude (join BeechBlock001.exclude BeechBlock002.exclude)) (join BeechBlock003.exclude (join BeechBlock004.exclude BeechBlock005.exclude))) (join (join BeechBlock006.exclude (join BeechBlock007.exclude BeechBlock008.exclude)) (join BeechBlock009.exclude (join BeechBlock010.exclude BeechBlock011.exclude))))
end BeechMasks
