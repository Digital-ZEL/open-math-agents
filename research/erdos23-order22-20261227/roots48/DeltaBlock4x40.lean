import Batch010
import Batch011
import Batch053
import Batch078
import Batch170
import Batch171
import Batch190
import Batch199
import Batch239
import Batch269
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x39
def keys : List Nat := [55340535138223064139, 75613204261052546483275, 151171067986966869902411]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 187 (v := 55340535138223064139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 154 (v := 75613204261052546483275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 23 (v := 151171067986966869902411) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55340535138223064139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55340535138223064139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55340535138223064139 keys moves eq walked)
end DeltaLeaf4x39
namespace DeltaLeaf4x40
def keys : List Nat := [59952221156650452043, 9504685186895940879435, 18949418152635231306827, 75617815947070973871179, 85062548912810264298571, 94507281878549554725963, 151175679672985297290315, 170065145604463878145099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 77 (v := 59952221156650452043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 182 (v := 9504685186895940879435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 32 (v := 18949418152635231306827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 9 (v := 75617815947070973871179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 74 (v := 85062548912810264298571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 122 (v := 94507281878549554725963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 102 (v := 151175679672985297290315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 100 (v := 170065145604463878145099) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 59952221156650452043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59952221156650452043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59952221156650452043 keys moves eq walked)
end DeltaLeaf4x40
