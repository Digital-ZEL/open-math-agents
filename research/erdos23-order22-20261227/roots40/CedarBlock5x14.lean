import Batch006
import Batch012
import Batch016
import Batch022
import Batch042
import Batch050
import Batch056
import Batch059
import Batch069
import Batch097
import Batch103
import Batch109
import Batch115
import Batch119
import Batch123
import Batch134
import Batch138
import Batch143
import Batch147
import Batch157
import Batch159
import Batch161
import Batch167
import Batch171
import Batch175
import Batch185
import Batch188
import Batch192
import Batch194
import Batch206
import Batch208
import Batch210
import Batch214
import Batch217
import Batch220
import Batch222
import Batch223
import Batch224
import Batch227
import Batch234
import Batch235
import Batch240
import Batch243
import Batch251
import Batch256
import Batch258
import Batch260
import Batch263
import Batch276
import Batch278
import Batch280
import Batch285
import Batch306
import Batch309
import Batch313
import Batch314
import Batch315
import Batch316
import Batch321
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x13
def keys : List Nat := [17294598140904637515, 2378477839575727244363, 7100844322445372458059, 9462027563880195064907, 11823210805315017671755, 16545577288184662885451, 28351493495358775919691, 30712676736793598526539, 35435043219663243740235, 37796226461098066347083, 40157409702532888953931, 44879776185402534167627, 47240959426837356774475, 49602142668272179381323, 54324509151141824595019, 66130425358315937629259, 68491608599750760236107, 113354090187012389766219, 115715273428447212373067, 120437639911316857586763, 122798823152751680193611, 125160006394186502800459, 141688289084230261048395, 144049472325665083655243, 151133022049969551475787, 188911953912926713185355, 264469817638841036604491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 85 (v := 17294598140904637515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 121 (v := 2378477839575727244363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 140 (v := 7100844322445372458059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 159 (v := 9462027563880195064907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 156 (v := 11823210805315017671755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 14 (v := 16545577288184662885451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 29 (v := 28351493495358775919691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 51 (v := 30712676736793598526539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 6 (v := 35435043219663243740235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 12 (v := 37796226461098066347083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 120 (v := 40157409702532888953931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 25 (v := 44879776185402534167627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 146 (v := 47240959426837356774475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 66 (v := 49602142668272179381323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 80 (v := 54324509151141824595019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 15 (v := 66130425358315937629259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 52 (v := 68491608599750760236107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 53 (v := 113354090187012389766219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 37 (v := 115715273428447212373067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 118 (v := 120437639911316857586763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 29 (v := 122798823152751680193611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 71 (v := 125160006394186502800459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 3 (v := 141688289084230261048395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 132 (v := 144049472325665083655243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 166 (v := 151133022049969551475787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 160 (v := 188911953912926713185355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 182 (v := 264469817638841036604491) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(7, 8)]), (448, [(5, 6)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1600, [(5, 6)]), (1728, [(5, 6)]), (1760, [(3, 4), (7, 9), (8, 10), (11, 12)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (1984, [(5, 6)]), (3072, [(9, 10)])]
theorem walked : RowMask.check 17294598140904637515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17294598140904637515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17294598140904637515 keys moves eq walked)
end CedarLeaf5x13
namespace CedarLeaf5x14
def keys : List Nat := [18735750021663196235, 609031560380368847947, 1199327370739074499659, 2379918991456485803083, 7102285474326131016779, 9463468715760953623627, 10644060336478364927051, 11824651957195776230475, 16547018440065421444171, 28352934647239534478411, 30714117888674357085259, 35436484371544002298955, 37797667612978824905803, 38387963423337530557515, 40158850854413647512651, 44881217337283292726347, 47242400578718115333195, 49603583820152937940043, 54325950303022583153739, 66131866510196696187979, 68493049751631518794827, 73215416234501164008523, 75576599475935986615371, 76166895286294692267083, 77937782717370809222219, 82660149200240454435915, 85021332441675277042763, 87382515683110099649611, 92104882165979744863307, 103910798373153857897547, 106271981614588680504395, 110994348097458325718091, 113355531338893148324939, 115716714580327970931787, 120439081063197616145483, 122800264304632438752331, 125161447546067261359179, 129883814028936906572875, 141689730236111019607115, 144050913477545842213963, 151134463201850310034507, 152315054822567721337931, 153495646443285132641355, 158218012926154777855051, 160579196167589600461899, 161759787788307011765323, 162940379409024423068747, 167662745891894068282443, 179468662099068181316683, 181829845340503003923531, 186552211823372649137227, 226692326927764633453643, 229053510169199456060491, 233775876652069101274187, 236137059893503923881035, 238498243134938746487883, 243220609617808391701579, 255026525824982504735819, 257387709066417327342667, 262110075549286972556363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 160 (v := 18735750021663196235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 105 (v := 609031560380368847947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 67 (v := 1199327370739074499659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 143 (v := 2379918991456485803083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 154 (v := 7102285474326131016779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 171 (v := 9463468715760953623627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 15 (v := 10644060336478364927051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 164 (v := 11824651957195776230475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 23 (v := 16547018440065421444171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 40 (v := 28352934647239534478411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 59 (v := 30714117888674357085259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 14 (v := 35436484371544002298955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 64 (v := 37797667612978824905803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 67 (v := 38387963423337530557515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 137 (v := 40158850854413647512651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 37 (v := 44881217337283292726347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 158 (v := 47242400578718115333195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 74 (v := 49603583820152937940043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 88 (v := 54325950303022583153739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 26 (v := 66131866510196696187979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 59 (v := 68493049751631518794827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 173 (v := 73215416234501164008523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 86 (v := 75576599475935986615371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 68 (v := 76166895286294692267083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 170 (v := 77937782717370809222219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 138 (v := 82660149200240454435915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 109 (v := 85021332441675277042763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 20 (v := 87382515683110099649611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 174 (v := 92104882165979744863307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 171 (v := 103910798373153857897547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 190 (v := 106271981614588680504395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 153 (v := 110994348097458325718091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 65 (v := 113355531338893148324939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 41 (v := 115716714580327970931787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 121 (v := 120439081063197616145483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 36 (v := 122800264304632438752331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 72 (v := 125161447546067261359179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 84 (v := 129883814028936906572875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 10 (v := 141689730236111019607115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 133 (v := 144050913477545842213963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 39 (v := 151134463201850310034507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 190 (v := 152315054822567721337931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 92 (v := 153495646443285132641355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 189 (v := 158218012926154777855051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 65 (v := 160579196167589600461899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 163 (v := 161759787788307011765323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 37 (v := 162940379409024423068747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 137 (v := 167662745891894068282443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 153 (v := 179468662099068181316683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 189 (v := 181829845340503003923531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 131 (v := 186552211823372649137227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 163 (v := 226692326927764633453643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 150 (v := 229053510169199456060491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 82 (v := 233775876652069101274187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 170 (v := 236137059893503923881035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 150 (v := 238498243134938746487883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 112 (v := 243220609617808391701579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 15 (v := 255026525824982504735819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 108 (v := 257387709066417327342667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 184 (v := 262110075549286972556363) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 9), (8, 10), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(11, 12)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 9), (8, 10), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 9), (8, 10), (11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 9), (8, 10), (11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (400, [(3, 4), (7, 9), (8, 10), (11, 12)]), (432, [(3, 4), (7, 9), (8, 10), (11, 12)]), (448, [(5, 6)]), (464, [(5, 6)]), (496, [(3, 4), (7, 9), (8, 10), (11, 12)]), (552, [(11, 12)]), (576, [(5, 6)]), (584, [(11, 12)]), (616, [(11, 12)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1064, [(11, 12)]), (1088, [(5, 6)]), (1096, [(11, 12)]), (1128, [(11, 12)]), (1216, [(5, 6)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1472, [(5, 6)]), (1544, [(11, 12)]), (1576, [(11, 12)]), (1600, [(5, 6)]), (1608, [(11, 12)]), (1640, [(11, 12)]), (1728, [(5, 6)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (1984, [(5, 6)]), (2016, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 10), (8, 12), (9, 12), (10, 12), (11, 12)]), (2096, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2160, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2224, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2288, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2448, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2480, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2496, [(5, 6)]), (2512, [(5, 6)]), (2544, [(3, 4), (7, 9), (8, 10), (11, 12)]), (3136, [(5, 6)]), (3264, [(5, 6)]), (3328, [(7, 8)]), (3360, [(7, 8)]), (3392, [(7, 8)]), (3424, [(7, 8)]), (3520, [(5, 6)])]
theorem walked : RowMask.check 18735750021663196235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18735750021663196235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18735750021663196235 keys moves eq walked)
end CedarLeaf5x14
