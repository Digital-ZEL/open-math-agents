import CypressBlock000
import CypressBlock001
import CypressBlock002
import CypressBlock003
import CypressBlock004
import CypressBlock005
import CypressBlock006
import CypressBlock007
import CypressBlock008
import CypressBlock009
import CypressBlock010
import CypressBlock011
import CypressBlock012
import CypressBlock013
import CypressBlock014
import CypressBlock015
import CypressBlock016
import CypressBlock017
import CypressBlock018
import CypressBlock019
import CypressBlock020
import CypressBlock021
import CypressBlock022
import CypressBlock023

namespace CypressMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((((CypressBlock000.roots ++ (CypressBlock001.roots ++ CypressBlock002.roots)) ++ (CypressBlock003.roots ++ (CypressBlock004.roots ++ CypressBlock005.roots))) ++ ((CypressBlock006.roots ++ (CypressBlock007.roots ++ CypressBlock008.roots)) ++ (CypressBlock009.roots ++ (CypressBlock010.roots ++ CypressBlock011.roots)))) ++ (((CypressBlock012.roots ++ (CypressBlock013.roots ++ CypressBlock014.roots)) ++ (CypressBlock015.roots ++ (CypressBlock016.roots ++ CypressBlock017.roots))) ++ ((CypressBlock018.roots ++ (CypressBlock019.roots ++ CypressBlock020.roots)) ++ (CypressBlock021.roots ++ (CypressBlock022.roots ++ CypressBlock023.roots)))))
theorem reject : Good masks :=
  (join (join (join (join CypressBlock000.exclude (join CypressBlock001.exclude CypressBlock002.exclude)) (join CypressBlock003.exclude (join CypressBlock004.exclude CypressBlock005.exclude))) (join (join CypressBlock006.exclude (join CypressBlock007.exclude CypressBlock008.exclude)) (join CypressBlock009.exclude (join CypressBlock010.exclude CypressBlock011.exclude)))) (join (join (join CypressBlock012.exclude (join CypressBlock013.exclude CypressBlock014.exclude)) (join CypressBlock015.exclude (join CypressBlock016.exclude CypressBlock017.exclude))) (join (join CypressBlock018.exclude (join CypressBlock019.exclude CypressBlock020.exclude)) (join CypressBlock021.exclude (join CypressBlock022.exclude CypressBlock023.exclude)))))
end CypressMasks
