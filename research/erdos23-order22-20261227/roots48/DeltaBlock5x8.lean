import Batch001
import Batch002
import Batch014
import Batch019
import Batch030
import Batch037
import Batch040
import Batch041
import Batch047
import Batch048
import Batch054
import Batch057
import Batch094
import Batch095
import Batch100
import Batch102
import Batch111
import Batch121
import Batch127
import Batch133
import Batch163
import Batch174
import Batch178
import Batch185
import Batch187
import Batch191
import Batch205
import Batch206
import Batch208
import Batch211
import Batch216
import Batch218
import Batch220
import Batch230
import Batch242
import Batch254
import Batch259
import Batch276
import Batch278
import Batch282
import Batch288
import Batch302
import Batch303
import Batch309
import Batch314
import Batch315
import Batch320
import Batch321
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x6
def keys : List Nat := [2306715473313989707, 4724673198342959203403, 9447039681212604417099, 28336505612691185271883, 37781238578430475699275, 75560170441387637408843, 85004903407126927836235, 103894369338605508691019, 113339102304344799118411, 151118034167301960827979, 160562767133041251255371, 179452233064519832110155, 188896966030259122537547, 226675897893216284247115, 236120630858955574674507, 255010096790434155529291, 264454829756173445956683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 146 (v := 2306715473313989707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 15 (v := 4724673198342959203403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 112 (v := 9447039681212604417099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 167 (v := 28336505612691185271883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 7 (v := 37781238578430475699275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 61 (v := 75560170441387637408843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 20 (v := 85004903407126927836235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 178 (v := 103894369338605508691019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 112 (v := 113339102304344799118411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 78 (v := 151118034167301960827979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 77 (v := 160562767133041251255371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 2 (v := 179452233064519832110155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 4 (v := 188896966030259122537547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 166 (v := 226675897893216284247115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 23 (v := 236120630858955574674507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 143 (v := 255010096790434155529291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 126 (v := 264454829756173445956683) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (1088, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 2306715473313989707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2306715473313989707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2306715473313989707 keys moves eq walked)
end DeltaLeaf5x6
namespace DeltaLeaf5x7
def keys : List Nat := [2883176225617413195, 1183474796943028716619, 2364066417660440020043, 4725249659095262626891, 5905841279812673930315, 7086432900530085233739, 9447616141964907840587, 10628207762682319144011, 11808799383399730447435, 28337082073443488695371, 29517673694160899998795, 30698265314878311302219, 37781815039182779122763, 40142998280617601729611, 42504181522052424336459, 44865364763487246943307, 75560746902139940832331, 77921930143574763439179, 80283113385009586046027, 82644296626444408652875, 85005479867879231259723, 87366663109314053866571, 103894945799357812114507, 106256129040792634721355, 113339678765097102541899, 115700862006531925148747, 118062045247966747755595, 120423228489401570362443, 151118610628054264251467, 153479793869489086858315, 160563343593793554678859, 162924526835228377285707, 179452809525272135533643, 181813992766706958140491, 188897542491011425961035, 191258725732446248567883, 226676474353968587670603, 229037657595403410277451, 236121207319707878097995, 238482390561142700704843, 255010673251186458952779, 257371856492621281559627, 264455406216925749380171, 266816589458360571987019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 16 (v := 2883176225617413195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 51 (v := 1183474796943028716619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 128 (v := 2364066417660440020043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 68 (v := 4725249659095262626891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 83 (v := 5905841279812673930315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 152 (v := 7086432900530085233739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 169 (v := 9447616141964907840587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 190 (v := 10628207762682319144011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 141 (v := 11808799383399730447435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 19 (v := 28337082073443488695371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 51 (v := 29517673694160899998795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 9 (v := 30698265314878311302219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 56 (v := 37781815039182779122763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 160 (v := 40142998280617601729611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 20 (v := 42504181522052424336459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 30 (v := 44865364763487246943307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 107 (v := 75560746902139940832331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 141 (v := 77921930143574763439179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 85 (v := 80283113385009586046027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 26 (v := 82644296626444408652875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 41 (v := 85005479867879231259723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 145 (v := 87366663109314053866571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 3 (v := 103894945799357812114507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 161 (v := 106256129040792634721355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 147 (v := 113339678765097102541899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 177 (v := 115700862006531925148747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 11 (v := 118062045247966747755595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 102 (v := 120423228489401570362443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 139 (v := 151118610628054264251467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 47 (v := 153479793869489086858315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 132 (v := 160563343593793554678859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 117 (v := 162924526835228377285707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 45 (v := 179452809525272135533643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 161 (v := 181813992766706958140491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 52 (v := 188897542491011425961035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 30 (v := 191258725732446248567883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 19 (v := 226676474353968587670603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 62 (v := 229037657595403410277451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 44 (v := 236121207319707878097995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 133 (v := 238482390561142700704843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 160 (v := 255010673251186458952779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 106 (v := 257371856492621281559627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 160 (v := 264455406216925749380171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 20 (v := 266816589458360571987019) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (3328, [(7, 8)]), (3360, [(7, 8)])]
theorem walked : RowMask.check 2883176225617413195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2883176225617413195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2883176225617413195 keys moves eq walked)
end DeltaLeaf5x7
namespace DeltaLeaf5x8
def keys : List Nat := [3459636977920836683, 2364642878412743443531, 4725826119847566050379, 7087009361282388657227, 9448192602717211264075, 11809375844152033870923, 28337658534195792118859, 30698841775630614725707, 37782391499935082546251, 40143574741369905153099, 42504757982804727759947, 75561323362892244255819, 77922506604327066862667, 80283689845761889469515, 85006056328631534683211, 87367239570066357290059, 103895522260110115537995, 106256705501544938144843, 113340255225849405965387, 115701438467284228572235, 118062621708719051179083, 151119187088806567674955, 160563920054545858102347, 179453385986024438957131, 188898118951763729384523, 226677050814720891094091, 236121783780460181521483, 255011249711938762376267, 264455982677678052803659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 70 (v := 3459636977920836683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 182 (v := 2364642878412743443531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 115 (v := 4725826119847566050379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 10 (v := 7087009361282388657227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 24 (v := 9448192602717211264075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 189 (v := 11809375844152033870923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 58 (v := 28337658534195792118859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 40 (v := 30698841775630614725707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 98 (v := 37782391499935082546251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 190 (v := 40143574741369905153099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 59 (v := 42504757982804727759947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 156 (v := 75561323362892244255819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 160 (v := 77922506604327066862667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 130 (v := 80283689845761889469515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 67 (v := 85006056328631534683211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 152 (v := 87367239570066357290059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 23 (v := 103895522260110115537995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 164 (v := 106256705501544938144843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 177 (v := 113340255225849405965387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 179 (v := 115701438467284228572235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 32 (v := 118062621708719051179083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 189 (v := 151119187088806567674955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 177 (v := 160563920054545858102347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 82 (v := 179453385986024438957131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 92 (v := 188898118951763729384523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 68 (v := 226677050814720891094091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 70 (v := 236121783780460181521483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 180 (v := 255011249711938762376267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 190 (v := 264455982677678052803659) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)]), (1632, [(11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 3459636977920836683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3459636977920836683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3459636977920836683 keys moves eq walked)
end DeltaLeaf5x8
