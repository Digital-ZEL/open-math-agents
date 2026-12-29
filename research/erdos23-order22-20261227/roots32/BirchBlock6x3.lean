import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch029
import Batch040
import Batch046
import Batch047
import Batch057
import Batch070
import Batch071
import Batch081
import Batch086
import Batch091
import Batch110
import Batch121
import Batch126
import Batch132
import Batch135
import Batch141
import Batch162
import Batch177
import Batch211
import Batch217
import Batch228
import Batch229
import Batch242
import Batch246
import Batch251
import Batch253
import Batch259
import Batch264
import Batch270
import Batch272
import Batch274
import Batch281
import Batch288
import Batch289
import Batch292
import Batch293
import Batch295
import Batch302
import Batch310
import Batch322
import Batch325
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group08
import Group09
import Group10
import Group12
import Group13
import Group14
import Group15
import Group17
import Group18
import Group19
import Group21
import Group22
import Group23
import Group24
import Group25
import Group26
import Group27
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf6x0
def keys : List Nat := [14937416876360779, 151115742389245523199051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 44 (v := 14937416876360779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 172 (v := 151115742389245523199051) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 14937416876360779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14937416876360779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14937416876360779 keys moves eq walked)
end BirchLeaf6x0
namespace BirchLeaf6x1
def keys : List Nat := [303167793028072523, 1180894788510439375947, 2361486409227850679371, 3542078029945261982795, 4722669650662673286219, 5903261271380084589643, 7083852892097495893067, 8264444512814907196491, 9445036133532318499915, 11806219374967141106763, 18889769099271608927307, 20070360719989020230731, 21250952340706431534155, 22431543961423842837579, 23612135582141254141003, 24792727202858665444427, 25973318823576076747851, 27153910444293488051275, 37779235030750189782091, 40140418272185012388939, 42501601513619834995787, 44862784755054657602635, 47223967996489480209483, 49585151237924302816331, 75558166893707351491659, 76738758514424762795083, 80280533376576996705355, 81461124997294408008779, 113337098756664513201227, 118059465239534158414923, 151116030619621674910795, 152296622240339086214219, 153477213861056497517643, 154657805481773908821067, 155838397102491320124491, 157018988723208731427915, 158199580343926142731339, 159380171964643554034763, 160560763585360965338187, 162921946826795787945035, 170005496551100255765579, 171186088171817667069003, 172366679792535078372427, 173547271413252489675851, 174727863033969900979275, 175908454654687312282699, 177089046275404723586123, 178269637896122134889547, 188894962482578836620363, 191256145724013659227211, 193617328965448481834059, 195978512206883304440907, 198339695448318127047755, 200700878689752949654603, 226673894345535998329931, 227854485966253409633355, 231396260828405643543627, 232576852449123054847051, 264452826208493160039499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 3 (v := 303167793028072523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 15 (v := 1180894788510439375947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 91 (v := 2361486409227850679371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 83 (v := 3542078029945261982795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 45 (v := 4722669650662673286219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 16 (v := 5903261271380084589643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 66 (v := 7083852892097495893067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 33 (v := 8264444512814907196491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 75 (v := 9445036133532318499915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 71 (v := 11806219374967141106763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 42 (v := 18889769099271608927307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 95 (v := 20070360719989020230731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 32 (v := 21250952340706431534155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 73 (v := 22431543961423842837579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 95 (v := 23612135582141254141003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 33 (v := 24792727202858665444427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 57 (v := 25973318823576076747851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 84 (v := 27153910444293488051275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 63 (v := 37779235030750189782091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 58 (v := 40140418272185012388939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 14 (v := 42501601513619834995787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 79 (v := 44862784755054657602635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 18 (v := 47223967996489480209483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 67 (v := 49585151237924302816331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 41 (v := 75558166893707351491659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 8 (v := 76738758514424762795083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 83 (v := 80280533376576996705355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 35 (v := 81461124997294408008779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 50 (v := 113337098756664513201227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 9 (v := 118059465239534158414923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 0 (v := 151116030619621674910795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 62 (v := 152296622240339086214219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 3 (v := 153477213861056497517643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 41 (v := 154657805481773908821067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 62 (v := 155838397102491320124491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 9 (v := 157018988723208731427915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 37 (v := 158199580343926142731339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 64 (v := 159380171964643554034763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 81 (v := 160560763585360965338187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 30 (v := 162921946826795787945035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 92 (v := 170005496551100255765579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 22 (v := 171186088171817667069003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 36 (v := 172366679792535078372427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 52 (v := 173547271413252489675851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 60 (v := 174727863033969900979275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 75 (v := 175908454654687312282699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 87 (v := 177089046275404723586123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 1 (v := 178269637896122134889547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 51 (v := 188894962482578836620363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 95 (v := 191256145724013659227211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 17 (v := 193617328965448481834059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 49 (v := 195978512206883304440907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 61 (v := 198339695448318127047755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 72 (v := 200700878689752949654603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 1 (v := 226673894345535998329931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 40 (v := 227854485966253409633355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 66 (v := 231396260828405643543627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 93 (v := 232576852449123054847051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 46 (v := 264452826208493160039499) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 303167793028072523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 303167793028072523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 303167793028072523 keys moves eq walked)
end BirchLeaf6x1
namespace BirchLeaf6x2
def keys : List Nat := [591398169179784267, 1181183018886591087691, 2361774639604002391115, 4722957881038824997963, 7084141122473647604811, 9445324363908470211659, 11806507605343292818507, 18890057329647760639051, 21251240571082583245899, 23612423812517405852747, 25973607053952228459595, 37779523261126341493835, 40140706502561164100683, 42501889743995986707531, 44863072985430809314379, 47224256226865631921227, 49585439468300454528075, 75558455124083503203403, 80280821606953148417099, 113337386987040664912971, 118059753469910310126667, 151116318849997826622539, 153477502091432649229387, 155838685332867471836235, 158199868574302294443083, 160561051815737117049931, 162922235057171939656779, 170005784781476407477323, 172366968022911230084171, 174728151264346052691019, 177089334505780875297867, 188895250712954988332107, 191256433954389810938955, 193617617195824633545803, 195978800437259456152651, 198339983678694278759499, 200701166920129101366347, 226674182575912150041675, 231396549058781795255371, 264453114438869311751243, 269175480921738956964939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 146 (v := 591398169179784267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 107 (v := 1181183018886591087691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 143 (v := 2361774639604002391115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 31 (v := 4722957881038824997963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 35 (v := 7084141122473647604811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 148 (v := 9445324363908470211659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 34 (v := 11806507605343292818507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 163 (v := 18890057329647760639051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 95 (v := 21251240571082583245899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 103 (v := 23612423812517405852747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 165 (v := 25973607053952228459595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 45 (v := 37779523261126341493835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 79 (v := 40140706502561164100683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 73 (v := 42501889743995986707531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 151 (v := 44863072985430809314379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 148 (v := 47224256226865631921227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 170 (v := 49585439468300454528075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 98 (v := 75558455124083503203403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 133 (v := 80280821606953148417099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 25 (v := 113337386987040664912971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 127 (v := 118059753469910310126667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 83 (v := 151116318849997826622539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 0 (v := 153477502091432649229387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 6 (v := 155838685332867471836235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 50 (v := 158199868574302294443083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 118 (v := 160561051815737117049931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 79 (v := 162922235057171939656779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 94 (v := 170005784781476407477323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 110 (v := 172366968022911230084171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 28 (v := 174728151264346052691019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 93 (v := 177089334505780875297867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 48 (v := 188895250712954988332107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 2 (v := 191256433954389810938955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 136 (v := 193617617195824633545803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 79 (v := 195978800437259456152651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 52 (v := 198339983678694278759499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 186 (v := 200701166920129101366347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 13 (v := 226674182575912150041675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 62 (v := 231396549058781795255371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 46 (v := 264453114438869311751243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 61 (v := 269175480921738956964939) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 591398169179784267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 591398169179784267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 591398169179784267 keys moves eq walked)
end BirchLeaf6x2
namespace BirchLeaf6x3
def keys : List Nat := [1167858921483207755, 2362351100356305814603, 4723534341791128421451, 9445900824660773635147, 18890633790400064062539, 23613000273269709276235, 37780099721878644917323, 42502466204748290131019, 47224832687617935344715, 75559031584835806626891, 80281398067705451840587, 113337963447792968336459, 118060329930662613550155, 151116895310750130046027, 155839261793619775259723, 160561628276489420473419, 170006361242228710900811, 174728727725098356114507, 188895827173707291755595, 193618193656576936969291, 198340560139446582182987, 226674759036664453465163, 231397125519534098678859, 264453690899621615174731, 269176057382491260388427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 29 (v := 1167858921483207755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 25 (v := 2362351100356305814603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 97 (v := 4723534341791128421451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 14 (v := 9445900824660773635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 23 (v := 18890633790400064062539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 144 (v := 23613000273269709276235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 101 (v := 37780099721878644917323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 120 (v := 42502466204748290131019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 191 (v := 47224832687617935344715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 160 (v := 75559031584835806626891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 185 (v := 80281398067705451840587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 58 (v := 113337963447792968336459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 154 (v := 118060329930662613550155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 156 (v := 151116895310750130046027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 71 (v := 155839261793619775259723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 174 (v := 160561628276489420473419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 145 (v := 170006361242228710900811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 68 (v := 174728727725098356114507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 104 (v := 188895827173707291755595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 183 (v := 193618193656576936969291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 95 (v := 198340560139446582182987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 74 (v := 226674759036664453465163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 110 (v := 231397125519534098678859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 79 (v := 264453690899621615174731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 87 (v := 269176057382491260388427) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1167858921483207755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1167858921483207755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1167858921483207755 keys moves eq walked)
end BirchLeaf6x3
