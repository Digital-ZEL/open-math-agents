import Batch010
import Batch011
import Batch035
import Batch036
import Batch053
import Batch078
import Batch118
import Batch170
import Batch171
import Batch183
import Batch190
import Batch199
import Batch216
import Batch239
import Batch258
import Batch269
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf4x33
def keys : List Nat := [53035255078979044427, 37831967118036140753995, 75610898980993302463563, 113389830843950464173131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 176 (v := 53035255078979044427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 66 (v := 37831967118036140753995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 143 (v := 75610898980993302463563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 5 (v := 113389830843950464173131) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (128, [(3, 4), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (256, [(0, 8), (3, 11), (4, 9), (5, 12), (9, 11), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(3, 4), (6, 7)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (640, [(3, 4), (6, 7)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1152, [(3, 4), (6, 7)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1280, [(0, 8), (3, 11), (4, 9), (5, 12), (9, 11), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1408, [(3, 4), (6, 7)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1664, [(3, 4), (6, 7)]), (1728, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2048, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 10), (5, 12), (8, 11), (9, 11), (11, 12)]), (2560, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 10), (5, 12), (8, 11), (9, 11), (11, 12)])]
theorem walked : RowMask.check 53035255078979044427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 53035255078979044427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 53035255078979044427 keys moves eq walked)
end CedarLeaf4x33
namespace CedarLeaf4x34
def keys : List Nat := [55341098088192738379, 75613204824002516157515, 151171068549916839576651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 188 (v := 55341098088192738379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 155 (v := 75613204824002516157515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 24 (v := 151171068549916839576651) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55341098088192738379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55341098088192738379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55341098088192738379 keys moves eq walked)
end CedarLeaf4x34
namespace CedarLeaf4x35
def keys : List Nat := [57646941097406432331, 4780013423967051646027, 9502379906836696859723, 18947112872575987287115, 75615510667011729851467, 80337877149881375065163, 85060243632751020278859, 94504976598490310706251, 151173374392926053270603, 160618107358665343697995, 170062840324404634125387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 43 (v := 57646941097406432331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 181 (v := 4780013423967051646027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 153 (v := 9502379906836696859723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 8 (v := 18947112872575987287115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 181 (v := 75615510667011729851467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 0 (v := 80337877149881375065163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 61 (v := 85060243632751020278859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 110 (v := 94504976598490310706251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 71 (v := 151173374392926053270603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 48 (v := 160618107358665343697995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 79 (v := 170062840324404634125387) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(3, 4), (6, 7), (11, 12)]), (448, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(3, 4), (6, 7), (11, 12)]), (1472, [(11, 12)]), (2432, [(3, 4), (6, 7), (11, 12)])]
theorem walked : RowMask.check 57646941097406432331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57646941097406432331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57646941097406432331 keys moves eq walked)
end CedarLeaf4x35
namespace CedarLeaf4x36
def keys : List Nat := [62258627115833820235, 4784625109985479033931, 18951724558594414675019, 75620122353030157239371, 80342488835899802453067, 94509588284508738094155, 151177986078944480658507, 170067452010423061513291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 94 (v := 62258627115833820235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 17 (v := 4784625109985479033931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 48 (v := 18951724558594414675019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 17 (v := 75620122353030157239371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 12 (v := 80342488835899802453067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 129 (v := 94509588284508738094155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 117 (v := 151177986078944480658507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 114 (v := 170067452010423061513291) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(128, [(3, 4), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(3, 4), (6, 7)]), (448, [(11, 12)]), (1152, [(3, 4), (6, 7)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1408, [(3, 4), (6, 7)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 62258627115833820235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 62258627115833820235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 62258627115833820235 keys moves eq walked)
end CedarLeaf4x36
