import JuniperBlock000
import JuniperBlock001
import JuniperBlock002
import JuniperBlock003
import JuniperBlock004
import JuniperBlock005
import JuniperBlock006
import JuniperBlock007
import JuniperBlock008
import JuniperBlock009
import JuniperBlock010
import JuniperBlock011
import JuniperBlock012
import JuniperBlock013
import JuniperBlock014
import JuniperBlock015

namespace JuniperMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((((JuniperBlock000.roots ++ JuniperBlock001.roots) ++ (JuniperBlock002.roots ++ JuniperBlock003.roots)) ++ ((JuniperBlock004.roots ++ JuniperBlock005.roots) ++ (JuniperBlock006.roots ++ JuniperBlock007.roots))) ++ (((JuniperBlock008.roots ++ JuniperBlock009.roots) ++ (JuniperBlock010.roots ++ JuniperBlock011.roots)) ++ ((JuniperBlock012.roots ++ JuniperBlock013.roots) ++ (JuniperBlock014.roots ++ JuniperBlock015.roots))))
theorem reject : Good masks :=
  (join (join (join (join JuniperBlock000.exclude JuniperBlock001.exclude) (join JuniperBlock002.exclude JuniperBlock003.exclude)) (join (join JuniperBlock004.exclude JuniperBlock005.exclude) (join JuniperBlock006.exclude JuniperBlock007.exclude))) (join (join (join JuniperBlock008.exclude JuniperBlock009.exclude) (join JuniperBlock010.exclude JuniperBlock011.exclude)) (join (join JuniperBlock012.exclude JuniperBlock013.exclude) (join JuniperBlock014.exclude JuniperBlock015.exclude))))
end JuniperMasks
