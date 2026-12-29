import Batch011
import Batch170
import Batch239
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf5x37
def keys : List Nat := [55354037144216077387, 75613217763058539496523, 151171081488972862915659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 21 (v := 55354037144216077387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 171 (v := 75613217763058539496523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 49 (v := 151171081488972862915659) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55354037144216077387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55354037144216077387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55354037144216077387 keys moves eq walked)
end BirchLeaf5x37
