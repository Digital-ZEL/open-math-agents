import WideBranch000
import WideBranch001
import WideBranch002
import WideBranch003
import WideBranch004
import WideBranch005
import WideBranch006
import WideBranch007
import WideBranch008
import WideBranch009
import WideBranch010
import WideBranch011
import WideBranch012
import WideBranch013
import WideBranch014
import WideBranch015
import WideBranch016
import WideBranch017
import WideBranch018
import WideBranch019
import WideBranch020
import WideBranch021
import WideBranch022
import WideBranch023
import WideBranch024
import WideBranch025
import WideBranch026
import WideBranch027
import WideBranch028
import WideBranch029
import WideBranch030
import WideBranch031
import WideBranch032
import WideBranch033
import WideBranch034
import WideBranch035
import WideBranch036
import WideBranch037
import WideBranch038
import WideBranch039
import WideBranch040
import WideBranch041
import WideBranch042
import WideBranch043
import WideBranch044
import WideBranch045
import WideBranch046
import WideBranch047
import WideBranch048
import WideBranch049
import WideBranch050
import WideBranch051
import WideBranch052
import WideBranch053
import WideBranch054
import WideBranch055

namespace Wider14
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((((WideBranch000.roots ++ (WideBranch001.roots ++ WideBranch002.roots)) ++ ((WideBranch003.roots ++ WideBranch004.roots) ++ (WideBranch005.roots ++ WideBranch006.roots))) ++ ((WideBranch007.roots ++ (WideBranch008.roots ++ WideBranch009.roots)) ++ ((WideBranch010.roots ++ WideBranch011.roots) ++ (WideBranch012.roots ++ WideBranch013.roots)))) ++ (((WideBranch014.roots ++ (WideBranch015.roots ++ WideBranch016.roots)) ++ ((WideBranch017.roots ++ WideBranch018.roots) ++ (WideBranch019.roots ++ WideBranch020.roots))) ++ ((WideBranch021.roots ++ (WideBranch022.roots ++ WideBranch023.roots)) ++ ((WideBranch024.roots ++ WideBranch025.roots) ++ (WideBranch026.roots ++ WideBranch027.roots))))) ++ ((((WideBranch028.roots ++ (WideBranch029.roots ++ WideBranch030.roots)) ++ ((WideBranch031.roots ++ WideBranch032.roots) ++ (WideBranch033.roots ++ WideBranch034.roots))) ++ ((WideBranch035.roots ++ (WideBranch036.roots ++ WideBranch037.roots)) ++ ((WideBranch038.roots ++ WideBranch039.roots) ++ (WideBranch040.roots ++ WideBranch041.roots)))) ++ (((WideBranch042.roots ++ (WideBranch043.roots ++ WideBranch044.roots)) ++ ((WideBranch045.roots ++ WideBranch046.roots) ++ (WideBranch047.roots ++ WideBranch048.roots))) ++ ((WideBranch049.roots ++ (WideBranch050.roots ++ WideBranch051.roots)) ++ ((WideBranch052.roots ++ WideBranch053.roots) ++ (WideBranch054.roots ++ WideBranch055.roots))))))
theorem reject : Good masks :=
  (join (join (join (join (join WideBranch000.exclude (join WideBranch001.exclude WideBranch002.exclude)) (join (join WideBranch003.exclude WideBranch004.exclude) (join WideBranch005.exclude WideBranch006.exclude))) (join (join WideBranch007.exclude (join WideBranch008.exclude WideBranch009.exclude)) (join (join WideBranch010.exclude WideBranch011.exclude) (join WideBranch012.exclude WideBranch013.exclude)))) (join (join (join WideBranch014.exclude (join WideBranch015.exclude WideBranch016.exclude)) (join (join WideBranch017.exclude WideBranch018.exclude) (join WideBranch019.exclude WideBranch020.exclude))) (join (join WideBranch021.exclude (join WideBranch022.exclude WideBranch023.exclude)) (join (join WideBranch024.exclude WideBranch025.exclude) (join WideBranch026.exclude WideBranch027.exclude))))) (join (join (join (join WideBranch028.exclude (join WideBranch029.exclude WideBranch030.exclude)) (join (join WideBranch031.exclude WideBranch032.exclude) (join WideBranch033.exclude WideBranch034.exclude))) (join (join WideBranch035.exclude (join WideBranch036.exclude WideBranch037.exclude)) (join (join WideBranch038.exclude WideBranch039.exclude) (join WideBranch040.exclude WideBranch041.exclude)))) (join (join (join WideBranch042.exclude (join WideBranch043.exclude WideBranch044.exclude)) (join (join WideBranch045.exclude WideBranch046.exclude) (join WideBranch047.exclude WideBranch048.exclude))) (join (join WideBranch049.exclude (join WideBranch050.exclude WideBranch051.exclude)) (join (join WideBranch052.exclude WideBranch053.exclude) (join WideBranch054.exclude WideBranch055.exclude))))))
end Wider14
