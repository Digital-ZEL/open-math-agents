import Batch000
import Batch013
import Batch026
import Batch028
import Batch036
import Batch044
import Batch046
import Batch054
import Batch061
import Batch063
import Batch066
import Batch069
import Batch094
import Batch099
import Batch104
import Batch105
import Batch107
import Batch109
import Batch110
import Batch126
import Batch135
import Batch144
import Batch155
import Batch159
import Batch171
import Batch183
import Batch190
import Batch194
import Batch208
import Batch210
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch229
import Batch240
import Batch244
import Batch245
import Batch250
import Batch252
import Batch253
import Batch258
import Batch260
import Batch261
import Batch263
import Batch264
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch289
import Batch293
import Batch296
import Batch300
import Batch301
import Batch308
import Batch312
import Batch315
import Batch316
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x2
def keys : List Nat := [433824823471277131, 1181025445540882580555, 3542208686975705187403, 4722800307693116490827, 5903391928410527794251, 8264575169845350401099, 9445166790562761704523, 10625758411280173007947, 12986941652714995614795, 14167533273432406918219, 15348124894149818221643, 17709308135584640828491, 28334632722041342559307, 29515224342758753862731, 31876407584193576469579, 33056999204910987773003, 34237590825628399076427, 36598774067063221683275, 37779365687780632986699, 42501732170650278200395, 47224098653519923414091, 51946465136389568627787, 66113564584998504268875, 70835931067868149482571, 76738889171455205999691, 81461255654324851213387, 86183622137194496427083, 90905988620064141640779, 105073088068673077281867, 109795454551542722495563, 113337229413694956405835, 118059595896564601619531, 122781962379434246833227, 127504328862303892046923, 141671428310912827688011, 146393794793782472901707, 151116161276652118115403, 152296752897369529418827, 154657936138804352025675, 155838527759521763329099, 157019119380239174632523, 159380302621673997239371, 160560894242391408542795, 161741485863108819846219, 164102669104543642453067, 165283260725261053756491, 166463852345978465059915, 168825035587413287666763, 179450360173869989397579, 180630951794587400701003, 182992135036022223307851, 184172726656739634611275, 185353318277457045914699, 187714501518891868521547, 188895093139609279824971, 193617459622478925038667, 198339826105348570252363, 203062192588218215466059, 217229292036827151107147, 221951658519696796320843, 227854616623283852837963, 232576983106153498051659, 237299349589023143265355, 242021716071892788479051, 256188815520501724120139, 264452956865523603244107, 269175323348393248457803, 273897689831262893671499, 278620056314132538885195, 292787155762741474526283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 110 (v := 433824823471277131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 74 (v := 1181025445540882580555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 27 (v := 3542208686975705187403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 190 (v := 4722800307693116490827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 172 (v := 5903391928410527794251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 185 (v := 8264575169845350401099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 121 (v := 9445166790562761704523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 118 (v := 10625758411280173007947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 133 (v := 12986941652714995614795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 17 (v := 14167533273432406918219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 119 (v := 15348124894149818221643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 182 (v := 17709308135584640828491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 8 (v := 28334632722041342559307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 189 (v := 29515224342758753862731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 92 (v := 31876407584193576469579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 70 (v := 33056999204910987773003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 102 (v := 34237590825628399076427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 101 (v := 36598774067063221683275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 16 (v := 37779365687780632986699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 46 (v := 42501732170650278200395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 131 (v := 47224098653519923414091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 135 (v := 51946465136389568627787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 152 (v := 66113564584998504268875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 178 (v := 70835931067868149482571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 136 (v := 76738889171455205999691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 68 (v := 81461255654324851213387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 126 (v := 86183622137194496427083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 79 (v := 90905988620064141640779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 51 (v := 105073088068673077281867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 117 (v := 109795454551542722495563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 188 (v := 113337229413694956405835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 103 (v := 118059595896564601619531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 145 (v := 122781962379434246833227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 95 (v := 127504328862303892046923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 62 (v := 141671428310912827688011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 146 (v := 146393794793782472901707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 47 (v := 151116161276652118115403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 40 (v := 152296752897369529418827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 189 (v := 154657936138804352025675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 165 (v := 155838527759521763329099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 15 (v := 157019119380239174632523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 163 (v := 159380302621673997239371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 91 (v := 160560894242391408542795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 106 (v := 161741485863108819846219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 187 (v := 164102669104543642453067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 69 (v := 165283260725261053756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 9 (v := 166463852345978465059915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 12 (v := 168825035587413287666763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 40 (v := 179450360173869989397579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 34 (v := 180630951794587400701003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 73 (v := 182992135036022223307851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 123 (v := 184172726656739634611275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 85 (v := 185353318277457045914699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 159 (v := 187714501518891868521547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 19 (v := 188895093139609279824971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 110 (v := 193617459622478925038667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 35 (v := 198339826105348570252363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 131 (v := 203062192588218215466059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 20 (v := 217229292036827151107147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 58 (v := 221951658519696796320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 127 (v := 227854616623283852837963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 153 (v := 232576983106153498051659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 92 (v := 237299349589023143265355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 88 (v := 242021716071892788479051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 83 (v := 256188815520501724120139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 17 (v := 264452956865523603244107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 39 (v := 269175323348393248457803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 43 (v := 273897689831262893671499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 7 (v := 278620056314132538885195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 159 (v := 292787155762741474526283) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (8, [(2, 3), (4, 5), (9, 10)]), (12, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (20, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (24, [(2, 3), (4, 5), (9, 10)]), (28, [(11, 12)]), (32, [(2, 3), (4, 5), (9, 10)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (40, [(2, 3), (4, 5), (9, 10)]), (44, [(11, 12)]), (52, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (56, [(2, 3), (4, 5), (9, 10)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (72, [(2, 3), (4, 5), (9, 10)]), (76, [(11, 12)]), (84, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (88, [(2, 3), (4, 5), (9, 10)]), (92, [(11, 12)]), (96, [(2, 3), (4, 5), (9, 10)]), (100, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (104, [(2, 3), (4, 5), (9, 10)]), (108, [(11, 12)]), (116, [(1, 2), (2, 4), (3, 5), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (120, [(2, 3), (4, 5), (9, 10)]), (124, [(11, 12)]), (160, [(2, 3), (4, 5), (9, 10)]), (224, [(2, 3), (4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(2, 3), (4, 5), (9, 10)]), (480, [(2, 3), (4, 5), (9, 10)]), (520, [(2, 3), (4, 5), (9, 10)]), (544, [(2, 3), (4, 5), (9, 10)]), (552, [(2, 3), (4, 5), (9, 10)]), (584, [(2, 3), (4, 5), (9, 10)]), (608, [(2, 3), (4, 5), (9, 10)]), (616, [(2, 3), (4, 5), (9, 10)]), (672, [(2, 3), (4, 5), (9, 10)]), (736, [(2, 3), (4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(2, 3), (4, 5), (9, 10)]), (992, [(2, 3), (4, 5), (9, 10)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1108, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(2, 3), (4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2080, [(2, 3), (4, 5), (9, 10)]), (2144, [(2, 3), (4, 5), (9, 10)]), (2208, [(2, 3), (4, 5), (9, 10)]), (2272, [(2, 3), (4, 5), (9, 10)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2464, [(2, 3), (4, 5), (9, 10)]), (2528, [(2, 3), (4, 5), (9, 10)]), (2592, [(2, 3), (4, 5), (9, 10)]), (2656, [(2, 3), (4, 5), (9, 10)]), (2720, [(2, 3), (4, 5), (9, 10)]), (2784, [(2, 3), (4, 5), (9, 10)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (2976, [(2, 3), (4, 5), (9, 10)]), (3040, [(2, 3), (4, 5), (9, 10)]), (3072, [(2, 3), (4, 5), (9, 10)]), (3136, [(2, 3), (4, 5), (9, 10)]), (3200, [(2, 3), (4, 5), (9, 10)]), (3264, [(2, 3), (4, 5), (9, 10)]), (3328, [(7, 8)]), (3344, [(7, 8)]), (3392, [(7, 8)]), (3408, [(7, 8)]), (3456, [(2, 3), (4, 5), (9, 10)]), (3520, [(2, 3), (4, 5), (9, 10)]), (3536, [(0, 12), (1, 7), (2, 8), (3, 10), (5, 6), (6, 11), (8, 10), (9, 12)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 433824823471277131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 433824823471277131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 433824823471277131 keys moves eq walked)
end FjordLeaf2x2
