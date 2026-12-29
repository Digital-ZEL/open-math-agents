import Batch003
import Batch015
import Batch020
import Batch027
import Batch031
import Batch038
import Batch041
import Batch049
import Batch058
import Batch073
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch092
import Batch112
import Batch122
import Batch128
import Batch133
import Batch164
import Batch165
import Batch175
import Batch179
import Batch185
import Batch187
import Batch191
import Batch196
import Batch201
import Batch203
import Batch205
import Batch212
import Batch217
import Batch218
import Batch220
import Batch232
import Batch242
import Batch247
import Batch266
import Batch271
import Batch273
import Batch283
import Batch288
import Batch290
import Batch304
import Batch309
import Batch311
import Batch318
import Batch319
import Batch323
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x15
def keys : List Nat := [6341940739437954123, 1186933561456849257547, 2367525182174260560971, 3548116802891671864395, 4728708423609083167819, 5909300044326494471243, 7089891665043905774667, 9451074906478728381515, 11812258147913550988363, 18895807872218018808907, 20076399492935430112331, 21256991113652841415755, 22437582734370252719179, 23618174355087664022603, 24798765975805075326027, 25979357596522486629451, 37785273803696599663691, 40146457045131422270539, 42507640286566244877387, 44868823528001067484235, 75564205666653761373259, 77925388908088583980107, 80286572149523406586955, 82647755390958229193803, 85008938632393051800651, 87370121873827874407499, 94453671598132342228043, 96814854839567164834891, 99176038081001987441739, 101537221322436810048587, 113343137529610923082827, 115704320771045745689675, 118065504012480568296523, 120426687253915390903371, 151122069392568084792395, 155844435875437730006091, 170011535324046665647179, 174733901806916310860875, 188901001255525246501963, 193623367738394891715659, 226679933118482408211531, 231402299601352053425227, 245569399049960989066315, 250291765532830634280011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 125 (v := 6341940739437954123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 21 (v := 1186933561456849257547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 174 (v := 2367525182174260560971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 35 (v := 3548116802891671864395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 99 (v := 4728708423609083167819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 15 (v := 5909300044326494471243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 143 (v := 7089891665043905774667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 15 (v := 9451074906478728381515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 137 (v := 11812258147913550988363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 12 (v := 18895807872218018808907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 139 (v := 20076399492935430112331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 142 (v := 21256991113652841415755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 135 (v := 22437582734370252719179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 176 (v := 23618174355087664022603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 182 (v := 24798765975805075326027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 105 (v := 25979357596522486629451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 120 (v := 37785273803696599663691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 111 (v := 40146457045131422270539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 17 (v := 42507640286566244877387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 111 (v := 44868823528001067484235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 172 (v := 75564205666653761373259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 33 (v := 77925388908088583980107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 89 (v := 80286572149523406586955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 72 (v := 82647755390958229193803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 146 (v := 85008938632393051800651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 174 (v := 87370121873827874407499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 109 (v := 94453671598132342228043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 54 (v := 96814854839567164834891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 11 (v := 99176038081001987441739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 52 (v := 101537221322436810048587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 119 (v := 113343137529610923082827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 3 (v := 115704320771045745689675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 111 (v := 118065504012480568296523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 108 (v := 120426687253915390903371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 46 (v := 151122069392568084792395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 78 (v := 155844435875437730006091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 130 (v := 170011535324046665647179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 21 (v := 174733901806916310860875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 105 (v := 188901001255525246501963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 150 (v := 193623367738394891715659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 75 (v := 226679933118482408211531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 68 (v := 231402299601352053425227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 0 (v := 245569399049960989066315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 172 (v := 250291765532830634280011) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (9, 11), (10, 11), (11, 12)]), (176, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 9), (5, 10), (6, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (208, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (224, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (240, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (400, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (464, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (480, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (496, [(11, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1248, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 12), (4, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)]), (3648, [(0, 9), (1, 4), (2, 12), (4, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)])]
theorem walked : RowMask.check 6341940739437954123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6341940739437954123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6341940739437954123 keys moves eq walked)
end DeltaLeaf5x15
namespace DeltaLeaf5x16
def keys : List Nat := [6918401491741377611, 18896384332970322232395, 37785850264448903087179, 75564782127406064796747, 94454248058884645651531, 113343713990363226506315, 151122645853320388215883, 170012111784798969070667, 188901577716277549925451, 226680509579234711635019, 245569975510713292489803, 264459441442191873344587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 147 (v := 6918401491741377611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 34 (v := 18896384332970322232395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 138 (v := 37785850264448903087179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 189 (v := 75564782127406064796747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 122 (v := 94454248058884645651531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 131 (v := 113343713990363226506315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 68 (v := 151122645853320388215883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 152 (v := 170012111784798969070667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 122 (v := 188901577716277549925451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 92 (v := 226680509579234711635019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 11 (v := 245569975510713292489803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 124 (v := 264459441442191873344587) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1216, [(11, 12)]), (1344, [(7, 8), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6918401491741377611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6918401491741377611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6918401491741377611 keys moves eq walked)
end DeltaLeaf5x16
namespace DeltaLeaf5x17
def keys : List Nat := [7494862244044801099, 1188086482961456104523, 2368678103678867407947, 18896960793722625655883, 20077552414440036959307, 21258144035157448262731, 37786426725201206510667, 40147609966636029117515, 75565358588158368220235, 77926541829593190827083, 94454824519636949075019, 96816007761071771681867, 113344290451115529929803, 115705473692550352536651, 151123222314072691639371, 153484405555507514246219, 170012688245551272494155, 172373871486986095101003, 188902154177029853348939, 191263337418464675955787, 226681086039987015058507, 229042269281421837665355, 245570551971465595913291, 247931735212900418520139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 180 (v := 7494862244044801099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 40 (v := 1188086482961456104523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 188 (v := 2368678103678867407947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 66 (v := 18896960793722625655883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 154 (v := 20077552414440036959307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 156 (v := 21258144035157448262731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 168 (v := 37786426725201206510667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 122 (v := 40147609966636029117515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 23 (v := 75565358588158368220235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 37 (v := 77926541829593190827083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 140 (v := 94454824519636949075019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 58 (v := 96816007761071771681867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 152 (v := 113344290451115529929803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 4 (v := 115705473692550352536651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 101 (v := 151123222314072691639371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 148 (v := 153484405555507514246219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 184 (v := 170012688245551272494155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 10 (v := 172373871486986095101003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 152 (v := 188902154177029853348939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 92 (v := 191263337418464675955787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 118 (v := 226681086039987015058507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 97 (v := 229042269281421837665355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 29 (v := 245570551971465595913291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 46 (v := 247931735212900418520139) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (144, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (160, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (400, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1184, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3584, [(0, 9), (1, 4), (2, 12), (4, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)]), (3616, [(0, 9), (1, 4), (2, 12), (4, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)])]
theorem walked : RowMask.check 7494862244044801099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7494862244044801099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7494862244044801099 keys moves eq walked)
end DeltaLeaf5x17
