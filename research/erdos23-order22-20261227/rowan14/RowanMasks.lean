import RowanBlock000
import RowanBlock001
import RowanBlock002
import RowanBlock003
import RowanBlock004
import RowanBlock005
import RowanBlock006
import RowanBlock007
import RowanBlock008
import RowanBlock009
import RowanBlock010
import RowanBlock011

namespace RowanMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((RowanBlock000.roots ++ (RowanBlock001.roots ++ RowanBlock002.roots)) ++ (RowanBlock003.roots ++ (RowanBlock004.roots ++ RowanBlock005.roots))) ++ ((RowanBlock006.roots ++ (RowanBlock007.roots ++ RowanBlock008.roots)) ++ (RowanBlock009.roots ++ (RowanBlock010.roots ++ RowanBlock011.roots))))
theorem reject : Good masks :=
  (join (join (join RowanBlock000.exclude (join RowanBlock001.exclude RowanBlock002.exclude)) (join RowanBlock003.exclude (join RowanBlock004.exclude RowanBlock005.exclude))) (join (join RowanBlock006.exclude (join RowanBlock007.exclude RowanBlock008.exclude)) (join RowanBlock009.exclude (join RowanBlock010.exclude RowanBlock011.exclude))))
end RowanMasks
