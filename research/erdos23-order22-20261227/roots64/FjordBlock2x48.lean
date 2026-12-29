import Batch011
import Batch036
import Batch054
import Batch066
import Batch099
import Batch107
import Batch118
import Batch131
import Batch141
import Batch146
import Batch158
import Batch161
import Batch216
import Batch220
import Batch223
import Batch224
import Batch227
import Batch239
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x47
def keys : List Nat := [69176769535654528075, 9513909735274944955467, 28403375666753525810251, 37848108632492816237643, 47292841598232106665035, 66182307529710687519819, 113405972358407139656779, 122850705324146430084171, 141740171255625010938955, 151184904221364301366347]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 113 (v := 69176769535654528075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 18 (v := 9513909735274944955467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 148 (v := 28403375666753525810251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 139 (v := 37848108632492816237643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 2 (v := 47292841598232106665035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 57 (v := 66182307529710687519819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 47 (v := 113405972358407139656779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 20 (v := 122850705324146430084171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 116 (v := 141740171255625010938955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 135 (v := 151184904221364301366347) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1280, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1792, [(7, 8)])]
theorem walked : RowMask.check 69176769535654528075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 69176769535654528075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 69176769535654528075 keys moves eq walked)
end FjordLeaf2x47
namespace FjordLeaf2x48
def keys : List Nat := [71482612544868222027, 4793849095414513435723, 9516215578284158649419, 14238582061153803863115, 28405681509762739504203, 33128047992632384717899, 37850414475502029931595, 42572780958371675145291, 47295147441241320358987, 52017513924110965572683, 66184613372719901213771, 70906979855589546427467, 113408278201416353350731, 118130644684285998564427, 122853011167155643778123, 127575377650025288991819, 141742477098634224632907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 119 (v := 71482612544868222027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 30 (v := 4793849095414513435723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 23 (v := 9516215578284158649419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 93 (v := 14238582061153803863115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 153 (v := 28405681509762739504203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 88 (v := 33128047992632384717899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 143 (v := 37850414475502029931595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 98 (v := 42572780958371675145291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 7 (v := 47295147441241320358987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 110 (v := 52017513924110965572683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 62 (v := 66184613372719901213771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 61 (v := 70906979855589546427467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 51 (v := 113408278201416353350731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 55 (v := 118130644684285998564427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 24 (v := 122853011167155643778123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 76 (v := 127575377650025288991819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 121 (v := 141742477098634224632907) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(2, 3), (4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2048, [(0, 11), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 12), (8, 11), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 71482612544868222027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 71482612544868222027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 71482612544868222027 keys moves eq walked)
end FjordLeaf2x48
