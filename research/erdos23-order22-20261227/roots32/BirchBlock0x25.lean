import Batch011
import Batch025
import Batch044
import Batch078
import Batch085
import Batch150
import Batch239
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x25
def keys : List Nat := [72635112391033521227, 2433818353825856128075, 7156184836695501341771, 18962101043869614376011, 21323284285304436982859, 56741032906826776085579, 151188362564219680359499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 122 (v := 72635112391033521227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 50 (v := 2433818353825856128075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 82 (v := 7156184836695501341771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 66 (v := 18962101043869614376011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 44 (v := 21323284285304436982859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 156 (v := 56741032906826776085579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 139 (v := 151188362564219680359499) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (128, [(6, 7)]), (160, [(6, 7)]), (192, [(5, 6)]), (320, [(5, 6)]), (384, [(6, 7)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1280, [(9, 10)]), (1536, [(8, 9)])]
theorem walked : RowMask.check 72635112391033521227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 72635112391033521227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 72635112391033521227 keys moves eq walked)
end BirchLeaf0x25
