import MapleBlock000
import MapleBlock001
import MapleBlock002
import MapleBlock003
import MapleBlock004
import MapleBlock005
import MapleBlock006
import MapleBlock007
import MapleBlock008
import MapleBlock009
import MapleBlock010
import MapleBlock011
import MapleBlock012
import MapleBlock013
import MapleBlock014
import MapleBlock015
import MapleBlock016
import MapleBlock017
import MapleBlock018
import MapleBlock019
import MapleBlock020
import MapleBlock021
import MapleBlock022
import MapleBlock023
import MapleBlock024
import MapleBlock025
import MapleBlock026
import MapleBlock027
import MapleBlock028
import MapleBlock029
import MapleBlock030
import MapleBlock031
import MapleBlock032
import MapleBlock033
import MapleBlock034
import MapleBlock035
import MapleBlock036
import MapleBlock037
import MapleBlock038
import MapleBlock039
import MapleBlock040
import MapleBlock041
import MapleBlock042
import MapleBlock043
import MapleBlock044
import MapleBlock045
import MapleBlock046
import MapleBlock047
import MapleBlock048
import MapleBlock049
import MapleBlock050
import MapleBlock051
import MapleBlock052
import MapleBlock053
import MapleBlock054
import MapleBlock055
import MapleBlock056
import MapleBlock057
import MapleBlock058
import MapleBlock059
import MapleBlock060
import MapleBlock061
import MapleBlock062
import MapleBlock063

namespace MapleMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((((((MapleBlock000.roots ++ MapleBlock001.roots) ++ (MapleBlock002.roots ++ MapleBlock003.roots)) ++ ((MapleBlock004.roots ++ MapleBlock005.roots) ++ (MapleBlock006.roots ++ MapleBlock007.roots))) ++ (((MapleBlock008.roots ++ MapleBlock009.roots) ++ (MapleBlock010.roots ++ MapleBlock011.roots)) ++ ((MapleBlock012.roots ++ MapleBlock013.roots) ++ (MapleBlock014.roots ++ MapleBlock015.roots)))) ++ ((((MapleBlock016.roots ++ MapleBlock017.roots) ++ (MapleBlock018.roots ++ MapleBlock019.roots)) ++ ((MapleBlock020.roots ++ MapleBlock021.roots) ++ (MapleBlock022.roots ++ MapleBlock023.roots))) ++ (((MapleBlock024.roots ++ MapleBlock025.roots) ++ (MapleBlock026.roots ++ MapleBlock027.roots)) ++ ((MapleBlock028.roots ++ MapleBlock029.roots) ++ (MapleBlock030.roots ++ MapleBlock031.roots))))) ++ (((((MapleBlock032.roots ++ MapleBlock033.roots) ++ (MapleBlock034.roots ++ MapleBlock035.roots)) ++ ((MapleBlock036.roots ++ MapleBlock037.roots) ++ (MapleBlock038.roots ++ MapleBlock039.roots))) ++ (((MapleBlock040.roots ++ MapleBlock041.roots) ++ (MapleBlock042.roots ++ MapleBlock043.roots)) ++ ((MapleBlock044.roots ++ MapleBlock045.roots) ++ (MapleBlock046.roots ++ MapleBlock047.roots)))) ++ ((((MapleBlock048.roots ++ MapleBlock049.roots) ++ (MapleBlock050.roots ++ MapleBlock051.roots)) ++ ((MapleBlock052.roots ++ MapleBlock053.roots) ++ (MapleBlock054.roots ++ MapleBlock055.roots))) ++ (((MapleBlock056.roots ++ MapleBlock057.roots) ++ (MapleBlock058.roots ++ MapleBlock059.roots)) ++ ((MapleBlock060.roots ++ MapleBlock061.roots) ++ (MapleBlock062.roots ++ MapleBlock063.roots))))))
theorem reject : Good masks :=
  (join (join (join (join (join (join MapleBlock000.exclude MapleBlock001.exclude) (join MapleBlock002.exclude MapleBlock003.exclude)) (join (join MapleBlock004.exclude MapleBlock005.exclude) (join MapleBlock006.exclude MapleBlock007.exclude))) (join (join (join MapleBlock008.exclude MapleBlock009.exclude) (join MapleBlock010.exclude MapleBlock011.exclude)) (join (join MapleBlock012.exclude MapleBlock013.exclude) (join MapleBlock014.exclude MapleBlock015.exclude)))) (join (join (join (join MapleBlock016.exclude MapleBlock017.exclude) (join MapleBlock018.exclude MapleBlock019.exclude)) (join (join MapleBlock020.exclude MapleBlock021.exclude) (join MapleBlock022.exclude MapleBlock023.exclude))) (join (join (join MapleBlock024.exclude MapleBlock025.exclude) (join MapleBlock026.exclude MapleBlock027.exclude)) (join (join MapleBlock028.exclude MapleBlock029.exclude) (join MapleBlock030.exclude MapleBlock031.exclude))))) (join (join (join (join (join MapleBlock032.exclude MapleBlock033.exclude) (join MapleBlock034.exclude MapleBlock035.exclude)) (join (join MapleBlock036.exclude MapleBlock037.exclude) (join MapleBlock038.exclude MapleBlock039.exclude))) (join (join (join MapleBlock040.exclude MapleBlock041.exclude) (join MapleBlock042.exclude MapleBlock043.exclude)) (join (join MapleBlock044.exclude MapleBlock045.exclude) (join MapleBlock046.exclude MapleBlock047.exclude)))) (join (join (join (join MapleBlock048.exclude MapleBlock049.exclude) (join MapleBlock050.exclude MapleBlock051.exclude)) (join (join MapleBlock052.exclude MapleBlock053.exclude) (join MapleBlock054.exclude MapleBlock055.exclude))) (join (join (join MapleBlock056.exclude MapleBlock057.exclude) (join MapleBlock058.exclude MapleBlock059.exclude)) (join (join MapleBlock060.exclude MapleBlock061.exclude) (join MapleBlock062.exclude MapleBlock063.exclude))))))
end MapleMasks
