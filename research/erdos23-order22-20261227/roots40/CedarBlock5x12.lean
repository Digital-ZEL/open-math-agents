import Batch004
import Batch005
import Batch006
import Batch021
import Batch022
import Batch032
import Batch041
import Batch049
import Batch050
import Batch058
import Batch059
import Batch064
import Batch068
import Batch073
import Batch082
import Batch092
import Batch096
import Batch102
import Batch103
import Batch106
import Batch112
import Batch114
import Batch122
import Batch123
import Batch129
import Batch133
import Batch137
import Batch138
import Batch142
import Batch143
import Batch145
import Batch148
import Batch152
import Batch156
import Batch159
import Batch212
import Batch213
import Batch214
import Batch217
import Batch219
import Batch221
import Batch222
import Batch223
import Batch224
import Batch225
import Batch226
import Batch227
import Batch232
import Batch234
import Batch248
import Batch267
import Batch283
import Batch285
import Batch291
import Batch298
import Batch323
import Batch324
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x10
def keys : List Nat := [8071226104049861707, 2369254467538872468555, 7091620950408517682251, 9452804191843340289099, 11813987433278162895947, 16536353916147808109643, 18897537157582630716491, 21258720399017453323339, 25981086881887098537035, 28342270123321921143883, 30703453364756743750731, 37787003089061211571275, 40148186330496034178123, 44870552813365679391819, 47231736054800501998667, 49592919296235324605515, 56676469020539792426059, 59037652261974615032907, 66121201986279082853451, 68482385227713905460299, 113344866814975534990411, 115706050056410357597259, 122789599780714825417803, 125150783022149648024651, 132234332746454115845195, 134595515987888938452043, 141679065712193406272587, 144040248953628228879435, 151123798677932696699979, 170013264609411277554763, 188902730540889858409547, 207792196472368439264331, 264460594266804181828683, 283350060198282762683467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 9 (v := 8071226104049861707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 17 (v := 2369254467538872468555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 161 (v := 7091620950408517682251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 56 (v := 9452804191843340289099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 159 (v := 11813987433278162895947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 135 (v := 16536353916147808109643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 86 (v := 18897537157582630716491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 175 (v := 21258720399017453323339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 120 (v := 25981086881887098537035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 31 (v := 28342270123321921143883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 137 (v := 30703453364756743750731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 184 (v := 37787003089061211571275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 133 (v := 40148186330496034178123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 124 (v := 44870552813365679391819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 101 (v := 47231736054800501998667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 151 (v := 49592919296235324605515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 178 (v := 56676469020539792426059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 33 (v := 59037652261974615032907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 134 (v := 66121201986279082853451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 19 (v := 68482385227713905460299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 165 (v := 113344866814975534990411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 5 (v := 115706050056410357597259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 113 (v := 122789599780714825417803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 61 (v := 125150783022149648024651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 151 (v := 132234332746454115845195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 102 (v := 134595515987888938452043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 161 (v := 141679065712193406272587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 131 (v := 144040248953628228879435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 120 (v := 151123798677932696699979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 11 (v := 170013264609411277554763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 168 (v := 188902730540889858409547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 81 (v := 207792196472368439264331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 152 (v := 264460594266804181828683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 98 (v := 283350060198282762683467) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (320, [(5, 6)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (736, [(11, 12)]), (832, [(5, 6)]), (864, [(7, 8), (11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1600, [(5, 6)]), (1632, [(3, 4), (7, 9), (8, 10), (11, 12)]), (1728, [(5, 6)]), (1760, [(11, 12)]), (1856, [(5, 6)]), (1888, [(7, 8), (11, 12)]), (1984, [(5, 6)]), (2016, [(11, 12)]), (3072, [(9, 10)]), (3328, [(9, 10)])]
theorem walked : RowMask.check 8071226104049861707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8071226104049861707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8071226104049861707 keys moves eq walked)
end CedarLeaf5x10
namespace CedarLeaf5x11
def keys : List Nat := [13835833627084096587, 9458568799366374523979, 28348034730844955378763, 37792767696584245806155, 47237500662323536233547, 113350631422498569225291, 151129563285455730934859, 188908495148412892644427, 264466358874327216063563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 139 (v := 13835833627084096587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 76 (v := 9458568799366374523979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 163 (v := 28348034730844955378763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 78 (v := 37792767696584245806155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 64 (v := 47237500662323536233547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 162 (v := 113350631422498569225291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 34 (v := 151129563285455730934859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 44 (v := 188908495148412892644427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 121 (v := 264466358874327216063563) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1024, [(9, 10)]), (1152, [(9, 10)]), (1280, [(9, 10)]), (1408, [(11, 12)]), (1664, [(3, 4), (7, 9), (8, 10), (11, 12)]), (1792, [(7, 8)]), (1920, [(11, 12)]), (3072, [(9, 10)])]
theorem walked : RowMask.check 13835833627084096587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13835833627084096587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13835833627084096587 keys moves eq walked)
end CedarLeaf5x11
namespace CedarLeaf5x12
def keys : List Nat := [14988755131690943563, 2376171996566513550411, 4737355238001336157259, 9459721720870981370955, 11820904962305803977803, 14182088203740626584651, 28349187652349562225739, 30710370893784384832587, 33071554135219207439435, 37793920618088852653131, 40155103859523675259979, 42516287100958497866827, 47238653583828143080523, 49599836825262965687371, 51961020066697788294219, 66128119515306723935307, 113351784344003176072267, 115712967585437998679115, 118074150826872821285963, 122796517309742466499659, 141685983241221047354443, 151130716206960337781835, 155853082689829982995531, 188909648069917499491403, 193632014552787144705099, 264467511795831822910539, 269189878278701468124235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 14 (v := 14988755131690943563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 76 (v := 2376171996566513550411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 165 (v := 4737355238001336157259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 117 (v := 9459721720870981370955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 129 (v := 11820904962305803977803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 184 (v := 14182088203740626584651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 191 (v := 28349187652349562225739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 30 (v := 30710370893784384832587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 88 (v := 33071554135219207439435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 141 (v := 37793920618088852653131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 88 (v := 40155103859523675259979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 49 (v := 42516287100958497866827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 105 (v := 47238653583828143080523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 44 (v := 49599836825262965687371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 138 (v := 51961020066697788294219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 184 (v := 66128119515306723935307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 12 (v := 113351784344003176072267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 33 (v := 115712967585437998679115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 51 (v := 118074150826872821285963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 4 (v := 122796517309742466499659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 180 (v := 141685983241221047354443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 100 (v := 151130716206960337781835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 36 (v := 155853082689829982995531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 104 (v := 188909648069917499491403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 77 (v := 193632014552787144705099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 153 (v := 264467511795831822910539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 11 (v := 269189878278701468124235) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(11, 12)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(11, 12)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1632, [(11, 12)]), (1696, [(3, 4), (7, 9), (8, 10), (11, 12)]), (1728, [(3, 4), (5, 6), (7, 9), (8, 10), (11, 12)]), (1760, [(11, 12)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(11, 12)]), (1952, [(11, 12)]), (1984, [(5, 6), (11, 12)]), (2016, [(11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)])]
theorem walked : RowMask.check 14988755131690943563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14988755131690943563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14988755131690943563 keys moves eq walked)
end CedarLeaf5x12
