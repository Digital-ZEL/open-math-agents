import Batch011
import Batch035
import Batch053
import Batch078
import Batch099
import Batch170
import Batch183
import Batch199
import Batch239
import Batch258
import Batch269
import Batch278
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf0x37
def keys : List Nat := [55346164637773530187, 75613209890552096949323, 151171073616466420368459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 12 (v := 55346164637773530187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 167 (v := 75613209890552096949323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 40 (v := 151171073616466420368459) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55346164637773530187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55346164637773530187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55346164637773530187 keys moves eq walked)
end DeltaLeaf0x37
namespace DeltaLeaf0x38
def keys : List Nat := [57652007646987224139, 4780018490516632437835, 9502384973386277651531, 18947117939125568078923, 28391850904864858506315, 75615515733561310643275, 80337882216430955856971, 94504981665039891498059, 151173379459475634062411, 160618112425214924489803, 170062845390954214917195, 179507578356693505344587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 56 (v := 57652007646987224139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 191 (v := 4780018490516632437835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 164 (v := 9502384973386277651531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 15 (v := 18947117939125568078923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 121 (v := 28391850904864858506315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 191 (v := 75615515733561310643275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 5 (v := 80337882216430955856971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 117 (v := 94504981665039891498059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 84 (v := 151173379459475634062411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 59 (v := 160618112425214924489803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 86 (v := 170062845390954214917195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 10 (v := 179507578356693505344587) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 57652007646987224139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57652007646987224139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57652007646987224139 keys moves eq walked)
end DeltaLeaf0x38
