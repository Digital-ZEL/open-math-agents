import HazelBlock000
import HazelBlock001
import HazelBlock002
import HazelBlock003
import HazelBlock004
import HazelBlock005
import HazelBlock006
import HazelBlock007
import HazelBlock008
import HazelBlock009
import HazelBlock010
import HazelBlock011
import HazelBlock012
import HazelBlock013
import HazelBlock014
import HazelBlock015

namespace HazelMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((((HazelBlock000.roots ++ HazelBlock001.roots) ++ (HazelBlock002.roots ++ HazelBlock003.roots)) ++ ((HazelBlock004.roots ++ HazelBlock005.roots) ++ (HazelBlock006.roots ++ HazelBlock007.roots))) ++ (((HazelBlock008.roots ++ HazelBlock009.roots) ++ (HazelBlock010.roots ++ HazelBlock011.roots)) ++ ((HazelBlock012.roots ++ HazelBlock013.roots) ++ (HazelBlock014.roots ++ HazelBlock015.roots))))
theorem reject : Good masks :=
  (join (join (join (join HazelBlock000.exclude HazelBlock001.exclude) (join HazelBlock002.exclude HazelBlock003.exclude)) (join (join HazelBlock004.exclude HazelBlock005.exclude) (join HazelBlock006.exclude HazelBlock007.exclude))) (join (join (join HazelBlock008.exclude HazelBlock009.exclude) (join HazelBlock010.exclude HazelBlock011.exclude)) (join (join HazelBlock012.exclude HazelBlock013.exclude) (join HazelBlock014.exclude HazelBlock015.exclude))))
end HazelMasks
