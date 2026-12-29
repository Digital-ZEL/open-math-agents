import HorizonBlock000
import HorizonBlock001
import HorizonBlock002
import HorizonBlock003
import HorizonBlock004
import HorizonBlock005
import HorizonBlock006
import HorizonBlock007
import HorizonBlock008
import HorizonBlock009
import HorizonBlock010
import HorizonBlock011
import HorizonBlock012
import HorizonBlock013
import HorizonBlock014
import HorizonBlock015
import HorizonBlock016
import HorizonBlock017
import HorizonBlock018
import HorizonBlock019
import HorizonBlock020
import HorizonBlock021
import HorizonBlock022
import HorizonBlock023
import HorizonBlock024
import HorizonBlock025
import HorizonBlock026
import HorizonBlock027
import HorizonBlock028
import HorizonBlock029
import HorizonBlock030
import HorizonBlock031
import HorizonBlock032
import HorizonBlock033
import HorizonBlock034
import HorizonBlock035
import HorizonBlock036
import HorizonBlock037
import HorizonBlock038
import HorizonBlock039
import HorizonBlock040
import HorizonBlock041
import HorizonBlock042
import HorizonBlock043
import HorizonBlock044
import HorizonBlock045
import HorizonBlock046
import HorizonBlock047
import HorizonBlock048
import HorizonBlock049
import HorizonBlock050
import HorizonBlock051
import HorizonBlock052
import HorizonBlock053
import HorizonBlock054
import HorizonBlock055
import HorizonBlock056
import HorizonBlock057
import HorizonBlock058
import HorizonBlock059
import HorizonBlock060
import HorizonBlock061
import HorizonBlock062
import HorizonBlock063

namespace Horizon14
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((((((HorizonBlock000.roots ++ HorizonBlock001.roots) ++ (HorizonBlock002.roots ++ HorizonBlock003.roots)) ++ ((HorizonBlock004.roots ++ HorizonBlock005.roots) ++ (HorizonBlock006.roots ++ HorizonBlock007.roots))) ++ (((HorizonBlock008.roots ++ HorizonBlock009.roots) ++ (HorizonBlock010.roots ++ HorizonBlock011.roots)) ++ ((HorizonBlock012.roots ++ HorizonBlock013.roots) ++ (HorizonBlock014.roots ++ HorizonBlock015.roots)))) ++ ((((HorizonBlock016.roots ++ HorizonBlock017.roots) ++ (HorizonBlock018.roots ++ HorizonBlock019.roots)) ++ ((HorizonBlock020.roots ++ HorizonBlock021.roots) ++ (HorizonBlock022.roots ++ HorizonBlock023.roots))) ++ (((HorizonBlock024.roots ++ HorizonBlock025.roots) ++ (HorizonBlock026.roots ++ HorizonBlock027.roots)) ++ ((HorizonBlock028.roots ++ HorizonBlock029.roots) ++ (HorizonBlock030.roots ++ HorizonBlock031.roots))))) ++ (((((HorizonBlock032.roots ++ HorizonBlock033.roots) ++ (HorizonBlock034.roots ++ HorizonBlock035.roots)) ++ ((HorizonBlock036.roots ++ HorizonBlock037.roots) ++ (HorizonBlock038.roots ++ HorizonBlock039.roots))) ++ (((HorizonBlock040.roots ++ HorizonBlock041.roots) ++ (HorizonBlock042.roots ++ HorizonBlock043.roots)) ++ ((HorizonBlock044.roots ++ HorizonBlock045.roots) ++ (HorizonBlock046.roots ++ HorizonBlock047.roots)))) ++ ((((HorizonBlock048.roots ++ HorizonBlock049.roots) ++ (HorizonBlock050.roots ++ HorizonBlock051.roots)) ++ ((HorizonBlock052.roots ++ HorizonBlock053.roots) ++ (HorizonBlock054.roots ++ HorizonBlock055.roots))) ++ (((HorizonBlock056.roots ++ HorizonBlock057.roots) ++ (HorizonBlock058.roots ++ HorizonBlock059.roots)) ++ ((HorizonBlock060.roots ++ HorizonBlock061.roots) ++ (HorizonBlock062.roots ++ HorizonBlock063.roots))))))
theorem reject : Good masks :=
  (join (join (join (join (join (join HorizonBlock000.exclude HorizonBlock001.exclude) (join HorizonBlock002.exclude HorizonBlock003.exclude)) (join (join HorizonBlock004.exclude HorizonBlock005.exclude) (join HorizonBlock006.exclude HorizonBlock007.exclude))) (join (join (join HorizonBlock008.exclude HorizonBlock009.exclude) (join HorizonBlock010.exclude HorizonBlock011.exclude)) (join (join HorizonBlock012.exclude HorizonBlock013.exclude) (join HorizonBlock014.exclude HorizonBlock015.exclude)))) (join (join (join (join HorizonBlock016.exclude HorizonBlock017.exclude) (join HorizonBlock018.exclude HorizonBlock019.exclude)) (join (join HorizonBlock020.exclude HorizonBlock021.exclude) (join HorizonBlock022.exclude HorizonBlock023.exclude))) (join (join (join HorizonBlock024.exclude HorizonBlock025.exclude) (join HorizonBlock026.exclude HorizonBlock027.exclude)) (join (join HorizonBlock028.exclude HorizonBlock029.exclude) (join HorizonBlock030.exclude HorizonBlock031.exclude))))) (join (join (join (join (join HorizonBlock032.exclude HorizonBlock033.exclude) (join HorizonBlock034.exclude HorizonBlock035.exclude)) (join (join HorizonBlock036.exclude HorizonBlock037.exclude) (join HorizonBlock038.exclude HorizonBlock039.exclude))) (join (join (join HorizonBlock040.exclude HorizonBlock041.exclude) (join HorizonBlock042.exclude HorizonBlock043.exclude)) (join (join HorizonBlock044.exclude HorizonBlock045.exclude) (join HorizonBlock046.exclude HorizonBlock047.exclude)))) (join (join (join (join HorizonBlock048.exclude HorizonBlock049.exclude) (join HorizonBlock050.exclude HorizonBlock051.exclude)) (join (join HorizonBlock052.exclude HorizonBlock053.exclude) (join HorizonBlock054.exclude HorizonBlock055.exclude))) (join (join (join HorizonBlock056.exclude HorizonBlock057.exclude) (join HorizonBlock058.exclude HorizonBlock059.exclude)) (join (join HorizonBlock060.exclude HorizonBlock061.exclude) (join HorizonBlock062.exclude HorizonBlock063.exclude))))))
end Horizon14
