import Batch005
import Batch006
import Batch016
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch114
import Batch123
import Batch129
import Batch134
import Batch166
import Batch175
import Batch180
import Batch185
import Batch214
import Batch217
import Batch219
import Batch234
import Batch240
import Batch243
import Batch248
import Batch250
import Batch251
import Batch285
import Batch291
import Batch306
import Batch309
import Batch311
import Batch312
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x22
def keys : List Nat := [14412391271685882955, 1195004011989097186379, 2375595632706508489803, 4736778874141331096651, 7097962115576153703499, 37793344254228847592523, 40154527495663670199371, 75572276117186009302091, 77933459358620831908939, 80294642600055654515787, 82655825841490477122635, 151130139843100332721227, 153491323084535155328075, 155852506325969977934923, 158213689567404800541771, 226688003569014656140363, 229049186810449478747211, 231410370051884301354059, 233771553293319123960907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 187 (v := 14412391271685882955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 16 (v := 1195004011989097186379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 57 (v := 2375595632706508489803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 149 (v := 4736778874141331096651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 116 (v := 7097962115576153703499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 124 (v := 37793344254228847592523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 75 (v := 40154527495663670199371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 144 (v := 75572276117186009302091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 140 (v := 77933459358620831908939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 98 (v := 80294642600055654515787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 128 (v := 82655825841490477122635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 82 (v := 151130139843100332721227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 65 (v := 153491323084535155328075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 20 (v := 155852506325969977934923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 177 (v := 158213689567404800541771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 40 (v := 226688003569014656140363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 144 (v := 229049186810449478747211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 179 (v := 231410370051884301354059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 78 (v := 233771553293319123960907) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (144, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (160, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (208, [(11, 12)]), (224, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (400, [(0, 4), (1, 9), (2, 11), (3, 12), (5, 10), (6, 7), (7, 8), (8, 9), (9, 11), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (464, [(11, 12)]), (480, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (496, [(11, 12)]), (576, [(0, 9), (1, 7), (2, 8), (3, 4), (5, 12), (6, 11)]), (608, [(0, 9), (1, 7), (2, 8), (3, 4), (5, 12), (6, 11)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1184, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1248, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1536, [(0, 9), (1, 7), (2, 8), (3, 4), (5, 12), (6, 11), (11, 12)]), (1568, [(0, 9), (1, 7), (2, 8), (3, 4), (5, 12), (6, 11), (11, 12)]), (1600, [(0, 9), (1, 7), (2, 8), (3, 4), (5, 12), (6, 11), (11, 12)]), (1632, [(0, 9), (1, 7), (2, 8), (3, 4), (5, 12), (6, 11), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (2592, [(0, 9), (1, 4), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (2656, [(0, 9), (1, 4), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (3616, [(0, 9), (1, 4), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (3648, [(0, 9), (1, 4), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (3680, [(0, 9), (1, 4), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 9), (10, 12)])]
theorem walked : RowMask.check 14412391271685882955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14412391271685882955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14412391271685882955 keys moves eq walked)
end DeltaLeaf5x22
namespace DeltaLeaf5x23
def keys : List Nat := [14988852023989306443, 2376172093458811913291, 4737355334893634520139, 37793920714981151016011, 40155103956415973622859, 42516287197850796229707, 75572852577938312725579, 77934035819373135332427, 80295219060807957939275, 113351784440895474435147, 115712967682330297041995, 118074150923765119648843, 151130716303852636144715, 155853082786722281358411, 188909648166809797854283, 193632014649679443067979, 226688580029766959563851, 231410946512636604777547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 15 (v := 14988852023989306443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 77 (v := 2376172093458811913291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 166 (v := 4737355334893634520139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 142 (v := 37793920714981151016011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 89 (v := 40155103956415973622859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 50 (v := 42516287197850796229707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 161 (v := 75572852577938312725579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 147 (v := 77934035819373135332427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 113 (v := 80295219060807957939275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 13 (v := 113351784440895474435147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 34 (v := 115712967682330297041995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 52 (v := 118074150923765119648843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 101 (v := 151130716303852636144715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 37 (v := 155853082786722281358411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 105 (v := 188909648166809797854283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 78 (v := 193632014649679443067979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 56 (v := 226688580029766959563851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 1 (v := 231410946512636604777547) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (160, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1184, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(11, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(11, 12)]), (1632, [(11, 12)]), (3584, [(0, 9), (1, 7), (2, 8), (3, 12), (4, 12), (5, 12), (6, 11), (9, 10), (11, 12)]), (3648, [(0, 9), (1, 7), (2, 8), (3, 12), (4, 12), (5, 12), (6, 11), (9, 11)])]
theorem walked : RowMask.check 14988852023989306443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14988852023989306443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14988852023989306443 keys moves eq walked)
end DeltaLeaf5x23
namespace DeltaLeaf5x24
def keys : List Nat := [15277082400141018187, 1195868703117552321611, 2376460323834963625035, 3557051944552374928459, 4737643565269786231883, 5918235185987197535307, 7098826806704608838731, 8279418427422020142155, 37794208945357302727755, 40155392186792125334603, 42516575428226947941451, 44877758669661770548299, 75573140808314464437323, 77934324049749287044171, 80295507291184109651019, 82656690532618932257867, 151131004534228787856459, 152311596154946199159883, 155853371017098433070155, 157033962637815844373579, 226688868260143111275595, 231411234743012756489291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 38 (v := 15277082400141018187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 32 (v := 1195868703117552321611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 100 (v := 2376460323834963625035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 136 (v := 3557051944552374928459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 188 (v := 4737643565269786231883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 115 (v := 5918235185987197535307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 127 (v := 7098826806704608838731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 168 (v := 8279418427422020142155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 163 (v := 37794208945357302727755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 104 (v := 40155392186792125334603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 68 (v := 42516575428226947941451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 14 (v := 44877758669661770548299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 179 (v := 75573140808314464437323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 155 (v := 77934324049749287044171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 130 (v := 80295507291184109651019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 132 (v := 82656690532618932257867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 123 (v := 151131004534228787856459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 187 (v := 152311596154946199159883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 58 (v := 155853371017098433070155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 112 (v := 157033962637815844373579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 71 (v := 226688868260143111275595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 15 (v := 231411234743012756489291) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (144, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (160, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (176, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (208, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (224, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (240, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (400, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (432, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (464, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (480, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (496, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1184, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1248, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1536, [(0, 9), (1, 7), (2, 8), (5, 12), (6, 11), (11, 12)]), (1568, [(0, 9), (1, 7), (2, 8), (5, 12), (6, 11), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (1632, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 7), (3, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (2624, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 6), (5, 10), (6, 12), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 15277082400141018187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15277082400141018187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15277082400141018187 keys moves eq walked)
end DeltaLeaf5x24
