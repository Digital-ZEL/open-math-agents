import OakBlock000
import OakBlock001
import OakBlock002
import OakBlock003
import OakBlock004
import OakBlock005
import OakBlock006
import OakBlock007
import OakBlock008
import OakBlock009
import OakBlock010
import OakBlock011
import OakBlock012
import OakBlock013
import OakBlock014
import OakBlock015
import OakBlock016
import OakBlock017
import OakBlock018
import OakBlock019
import OakBlock020
import OakBlock021
import OakBlock022
import OakBlock023

namespace OakMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((((OakBlock000.roots ++ (OakBlock001.roots ++ OakBlock002.roots)) ++ (OakBlock003.roots ++ (OakBlock004.roots ++ OakBlock005.roots))) ++ ((OakBlock006.roots ++ (OakBlock007.roots ++ OakBlock008.roots)) ++ (OakBlock009.roots ++ (OakBlock010.roots ++ OakBlock011.roots)))) ++ (((OakBlock012.roots ++ (OakBlock013.roots ++ OakBlock014.roots)) ++ (OakBlock015.roots ++ (OakBlock016.roots ++ OakBlock017.roots))) ++ ((OakBlock018.roots ++ (OakBlock019.roots ++ OakBlock020.roots)) ++ (OakBlock021.roots ++ (OakBlock022.roots ++ OakBlock023.roots)))))
theorem reject : Good masks :=
  (join (join (join (join OakBlock000.exclude (join OakBlock001.exclude OakBlock002.exclude)) (join OakBlock003.exclude (join OakBlock004.exclude OakBlock005.exclude))) (join (join OakBlock006.exclude (join OakBlock007.exclude OakBlock008.exclude)) (join OakBlock009.exclude (join OakBlock010.exclude OakBlock011.exclude)))) (join (join (join OakBlock012.exclude (join OakBlock013.exclude OakBlock014.exclude)) (join OakBlock015.exclude (join OakBlock016.exclude OakBlock017.exclude))) (join (join OakBlock018.exclude (join OakBlock019.exclude OakBlock020.exclude)) (join OakBlock021.exclude (join OakBlock022.exclude OakBlock023.exclude)))))
end OakMasks
