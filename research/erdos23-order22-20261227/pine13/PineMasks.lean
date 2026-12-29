import PineBlock000
import PineBlock001
import PineBlock002
import PineBlock003
import PineBlock004
import PineBlock005
import PineBlock006
import PineBlock007
import PineBlock008
import PineBlock009
import PineBlock010
import PineBlock011
import PineBlock012
import PineBlock013
import PineBlock014
import PineBlock015

namespace PineMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((((PineBlock000.roots ++ PineBlock001.roots) ++ (PineBlock002.roots ++ PineBlock003.roots)) ++ ((PineBlock004.roots ++ PineBlock005.roots) ++ (PineBlock006.roots ++ PineBlock007.roots))) ++ (((PineBlock008.roots ++ PineBlock009.roots) ++ (PineBlock010.roots ++ PineBlock011.roots)) ++ ((PineBlock012.roots ++ PineBlock013.roots) ++ (PineBlock014.roots ++ PineBlock015.roots))))
theorem reject : Good masks :=
  (join (join (join (join PineBlock000.exclude PineBlock001.exclude) (join PineBlock002.exclude PineBlock003.exclude)) (join (join PineBlock004.exclude PineBlock005.exclude) (join PineBlock006.exclude PineBlock007.exclude))) (join (join (join PineBlock008.exclude PineBlock009.exclude) (join PineBlock010.exclude PineBlock011.exclude)) (join (join PineBlock012.exclude PineBlock013.exclude) (join PineBlock014.exclude PineBlock015.exclude))))
end PineMasks
