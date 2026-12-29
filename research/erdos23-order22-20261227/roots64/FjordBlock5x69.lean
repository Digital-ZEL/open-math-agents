import Batch010
import Batch035
import Batch077
import Batch090
import Batch118
import Batch131
import Batch150
import Batch154
import Batch170
import Batch182
import Batch199
import Batch204
import Batch239
import Batch287
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x69
def keys : List Nat := [53054374351399322699, 4775420857221044536395, 18942520305829980177483, 23664886788699625391179, 37831986237308561032267, 42554352720178206245963, 56721452168787141887051, 61443818651656787100747, 75610918100265722741835, 80333284583135367955531, 94500384031744303596619, 99222750514613948810315, 151168781826180046160971, 188947713689137207870539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 182 (v := 53054374351399322699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 164 (v := 4775420857221044536395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 188 (v := 18942520305829980177483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 31 (v := 23664886788699625391179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 71 (v := 37831986237308561032267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 71 (v := 42554352720178206245963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 132 (v := 56721452168787141887051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 101 (v := 61443818651656787100747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 149 (v := 75610918100265722741835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 181 (v := 80333284583135367955531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 104 (v := 94500384031744303596619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 83 (v := 99222750514613948810315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 18 (v := 151168781826180046160971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 61 (v := 188947713689137207870539) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (192, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (704, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 53054374351399322699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 53054374351399322699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 53054374351399322699 keys moves eq walked)
end FjordLeaf5x69
