import SmallBlock000
import SmallBlock001
import SmallBlock002
import SmallBlock003
import SmallBlock004
import SmallBlock005
import SmallBlock006
import SmallBlock007
import SmallBlock008
import SmallBlock009
import SmallBlock010
import SmallBlock011
import SmallBlock012
import SmallBlock013
import SmallBlock014
import SmallBlock015
import SmallBlock016
import SmallBlock017
import SmallBlock018
import SmallBlock019
import SmallBlock020
import SmallBlock021
import SmallBlock022
import SmallBlock023
import SmallBlock024
import SmallBlock025
import SmallBlock026
import SmallBlock027
import SmallBlock028
import SmallBlock029
import SmallBlock030
import SmallBlock031
import SmallBlock032
import SmallBlock033
import SmallBlock034
import SmallBlock035
import SmallBlock036
import SmallBlock037
import SmallBlock038
import SmallBlock039
import SmallBlock040
import SmallBlock041
import SmallBlock042
import SmallBlock043
import SmallBlock044
import SmallBlock045
import SmallBlock046
import SmallBlock047
import SmallBlock048
import SmallBlock049
import SmallBlock050
import SmallBlock051
import SmallBlock052
import SmallBlock053
import SmallBlock054
import SmallBlock055
import SmallBlock056
import SmallBlock057
import SmallBlock058
import SmallBlock059
import SmallBlock060
import SmallBlock061
import SmallBlock062
import SmallBlock063

namespace SmallMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((((((SmallBlock000.roots ++ SmallBlock001.roots) ++ (SmallBlock002.roots ++ SmallBlock003.roots)) ++ ((SmallBlock004.roots ++ SmallBlock005.roots) ++ (SmallBlock006.roots ++ SmallBlock007.roots))) ++ (((SmallBlock008.roots ++ SmallBlock009.roots) ++ (SmallBlock010.roots ++ SmallBlock011.roots)) ++ ((SmallBlock012.roots ++ SmallBlock013.roots) ++ (SmallBlock014.roots ++ SmallBlock015.roots)))) ++ ((((SmallBlock016.roots ++ SmallBlock017.roots) ++ (SmallBlock018.roots ++ SmallBlock019.roots)) ++ ((SmallBlock020.roots ++ SmallBlock021.roots) ++ (SmallBlock022.roots ++ SmallBlock023.roots))) ++ (((SmallBlock024.roots ++ SmallBlock025.roots) ++ (SmallBlock026.roots ++ SmallBlock027.roots)) ++ ((SmallBlock028.roots ++ SmallBlock029.roots) ++ (SmallBlock030.roots ++ SmallBlock031.roots))))) ++ (((((SmallBlock032.roots ++ SmallBlock033.roots) ++ (SmallBlock034.roots ++ SmallBlock035.roots)) ++ ((SmallBlock036.roots ++ SmallBlock037.roots) ++ (SmallBlock038.roots ++ SmallBlock039.roots))) ++ (((SmallBlock040.roots ++ SmallBlock041.roots) ++ (SmallBlock042.roots ++ SmallBlock043.roots)) ++ ((SmallBlock044.roots ++ SmallBlock045.roots) ++ (SmallBlock046.roots ++ SmallBlock047.roots)))) ++ ((((SmallBlock048.roots ++ SmallBlock049.roots) ++ (SmallBlock050.roots ++ SmallBlock051.roots)) ++ ((SmallBlock052.roots ++ SmallBlock053.roots) ++ (SmallBlock054.roots ++ SmallBlock055.roots))) ++ (((SmallBlock056.roots ++ SmallBlock057.roots) ++ (SmallBlock058.roots ++ SmallBlock059.roots)) ++ ((SmallBlock060.roots ++ SmallBlock061.roots) ++ (SmallBlock062.roots ++ SmallBlock063.roots))))))
theorem reject : Good masks :=
  (join (join (join (join (join (join SmallBlock000.exclude SmallBlock001.exclude) (join SmallBlock002.exclude SmallBlock003.exclude)) (join (join SmallBlock004.exclude SmallBlock005.exclude) (join SmallBlock006.exclude SmallBlock007.exclude))) (join (join (join SmallBlock008.exclude SmallBlock009.exclude) (join SmallBlock010.exclude SmallBlock011.exclude)) (join (join SmallBlock012.exclude SmallBlock013.exclude) (join SmallBlock014.exclude SmallBlock015.exclude)))) (join (join (join (join SmallBlock016.exclude SmallBlock017.exclude) (join SmallBlock018.exclude SmallBlock019.exclude)) (join (join SmallBlock020.exclude SmallBlock021.exclude) (join SmallBlock022.exclude SmallBlock023.exclude))) (join (join (join SmallBlock024.exclude SmallBlock025.exclude) (join SmallBlock026.exclude SmallBlock027.exclude)) (join (join SmallBlock028.exclude SmallBlock029.exclude) (join SmallBlock030.exclude SmallBlock031.exclude))))) (join (join (join (join (join SmallBlock032.exclude SmallBlock033.exclude) (join SmallBlock034.exclude SmallBlock035.exclude)) (join (join SmallBlock036.exclude SmallBlock037.exclude) (join SmallBlock038.exclude SmallBlock039.exclude))) (join (join (join SmallBlock040.exclude SmallBlock041.exclude) (join SmallBlock042.exclude SmallBlock043.exclude)) (join (join SmallBlock044.exclude SmallBlock045.exclude) (join SmallBlock046.exclude SmallBlock047.exclude)))) (join (join (join (join SmallBlock048.exclude SmallBlock049.exclude) (join SmallBlock050.exclude SmallBlock051.exclude)) (join (join SmallBlock052.exclude SmallBlock053.exclude) (join SmallBlock054.exclude SmallBlock055.exclude))) (join (join (join SmallBlock056.exclude SmallBlock057.exclude) (join SmallBlock058.exclude SmallBlock059.exclude)) (join (join SmallBlock060.exclude SmallBlock061.exclude) (join SmallBlock062.exclude SmallBlock063.exclude))))))
end SmallMasks
