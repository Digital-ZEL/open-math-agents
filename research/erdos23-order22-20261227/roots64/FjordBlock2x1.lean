import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch028
import Batch036
import Batch039
import Batch044
import Batch046
import Batch054
import Batch056
import Batch061
import Batch062
import Batch066
import Batch067
import Batch069
import Batch093
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch121
import Batch126
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
import Batch155
import Batch158
import Batch159
import Batch161
import Batch162
import Batch171
import Batch177
import Batch183
import Batch186
import Batch190
import Batch192
import Batch194
import Batch205
import Batch208
import Batch209
import Batch210
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch228
import Batch229
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch287
import Batch289
import Batch292
import Batch293
import Batch295
import Batch296
import Batch297
import Batch300
import Batch301
import Batch308
import Batch310
import Batch312
import Batch313
import Batch315
import Batch316
import Batch320
import Batch321
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x0
def keys : List Nat := [1479259243709515, 151115728931087890547787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 11 (v := 1479259243709515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 138 (v := 151115728931087890547787) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 1479259243709515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1479259243709515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1479259243709515 keys moves eq walked)
end FjordLeaf2x0
namespace FjordLeaf2x1
def keys : List Nat := [145594447319565387, 590441404806025217099, 1180737215164730868811, 2361328835882142172235, 3541920456599553475659, 4722512077316964779083, 5903103698034376082507, 7083695318751787385931, 8264286939469198689355, 9444878560186609992779, 10625470180904021296203, 11806061801621432599627, 12986653422338843903051, 14167245043056255206475, 15347836663773666509899, 16528428284491077813323, 17709019905208489116747, 28334344491665190847563, 29514936112382602150987, 30695527733100013454411, 31876119353817424757835, 33056710974534836061259, 34237302595252247364683, 35417894215969658668107, 36598485836687069971531, 37779077457404481274955, 40140260698839303881803, 42501443940274126488651, 44862627181708949095499, 47223810423143771702347, 49584993664578594309195, 51946176906013416916043, 54307360147448239522891, 66113276354622352557131, 68474459596057175163979, 70835642837491997770827, 73196826078926820377675, 75558009320361642984523, 76738600941079054287947, 80280375803231288198219, 81460967423948699501643, 85002742286100933411915, 86183333906818344715339, 89725108768970578625611, 90905700389687989929035, 103892208217579514266699, 105072799838296925570123, 108614574700449159480395, 109795166321166570783819, 113336941183318804694091, 118059307666188449907787, 122781674149058095121483, 127504040631927740335179, 141671140080536675976267, 146393506563406321189963, 151115873046275966403659, 151706168856634672055371, 152296464666993377707083, 153477056287710789010507, 154657647908428200313931, 155838239529145611617355, 157018831149863022920779, 158199422770580434224203, 159380014391297845527627, 160560606012015256831051, 161741197632732668134475, 162921789253450079437899, 164102380874167490741323, 165282972494884902044747, 166463564115602313348171, 167644155736319724651595, 168824747357037135955019, 179450071943493837685835, 180630663564211248989259, 181811255184928660292683, 182991846805646071596107, 184172438426363482899531, 185353030047080894202955, 186533621667798305506379, 187714213288515716809803, 188894804909233128113227, 191255988150667950720075, 193617171392102773326923, 195978354633537595933771, 198339537874972418540619, 200700721116407241147467, 203061904357842063754315, 205423087599276886361163, 217229003806450999395403, 219590187047885822002251, 221951370289320644609099, 226673736772190289822795, 227854328392907701126219, 231396103255059935036491, 232576694875777346339915, 236118469737929580250187, 237299061358646991553611, 240840836220799225463883, 242021427841516636767307, 255007935669408161104971, 256188527290125572408395, 259730302152277806318667, 260910893772995217622091, 264452668635147451532363, 269175035118017096746059, 273897401600886741959755, 278619768083756387173451, 292786867532365322814539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 62 (v := 145594447319565387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 146 (v := 590441404806025217099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 27 (v := 1180737215164730868811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 67 (v := 2361328835882142172235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 180 (v := 3541920456599553475659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 147 (v := 4722512077316964779083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 139 (v := 5903103698034376082507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 164 (v := 7083695318751787385931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 152 (v := 8264286939469198689355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 78 (v := 9444878560186609992779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 95 (v := 10625470180904021296203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 174 (v := 11806061801621432599627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 113 (v := 12986653422338843903051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 178 (v := 14167245043056255206475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 102 (v := 15347836663773666509899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 136 (v := 16528428284491077813323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 166 (v := 17709019905208489116747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 164 (v := 28334344491665190847563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 172 (v := 29514936112382602150987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 81 (v := 30695527733100013454411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 77 (v := 31876119353817424757835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 50 (v := 33056710974534836061259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 91 (v := 34237302595252247364683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 46 (v := 35417894215969658668107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 92 (v := 36598485836687069971531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 166 (v := 37779077457404481274955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 41 (v := 40140260698839303881803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 11 (v := 42501443940274126488651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 116 (v := 44862627181708949095499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 101 (v := 47223810423143771702347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 143 (v := 49584993664578594309195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 118 (v := 51946176906013416916043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 147 (v := 54307360147448239522891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 137 (v := 66113276354622352557131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 107 (v := 68474459596057175163979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 168 (v := 70835642837491997770827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 80 (v := 73196826078926820377675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 29 (v := 75558009320361642984523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 110 (v := 76738600941079054287947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 70 (v := 80280375803231288198219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 46 (v := 81460967423948699501643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 105 (v := 85002742286100933411915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 118 (v := 86183333906818344715339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 124 (v := 89725108768970578625611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 76 (v := 90905700389687989929035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 94 (v := 103892208217579514266699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 47 (v := 105072799838296925570123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 42 (v := 108614574700449159480395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 115 (v := 109795166321166570783819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 164 (v := 113336941183318804694091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 83 (v := 118059307666188449907787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 133 (v := 122781674149058095121483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 88 (v := 127504040631927740335179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 54 (v := 141671140080536675976267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 139 (v := 146393506563406321189963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 0 (v := 151115873046275966403659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 145 (v := 151706168856634672055371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 186 (v := 152296464666993377707083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 117 (v := 153477056287710789010507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 151 (v := 154657647908428200313931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 123 (v := 155838239529145611617355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 175 (v := 157018831149863022920779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 180 (v := 158199422770580434224203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 131 (v := 159380014391297845527627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 49 (v := 160560606012015256831051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 83 (v := 161741197632732668134475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 28 (v := 162921789253450079437899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 167 (v := 164102380874167490741323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 39 (v := 165282972494884902044747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 184 (v := 166463564115602313348171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 59 (v := 167644155736319724651595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 188 (v := 168824747357037135955019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 5 (v := 179450071943493837685835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 17 (v := 180630663564211248989259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 95 (v := 181811255184928660292683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 58 (v := 182991846805646071596107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 106 (v := 184172438426363482899531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 79 (v := 185353030047080894202955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 102 (v := 186533621667798305506379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 152 (v := 187714213288515716809803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 169 (v := 188894804909233128113227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 156 (v := 191255988150667950720075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 75 (v := 193617171392102773326923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 44 (v := 195978354633537595933771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 5 (v := 198339537874972418540619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 159 (v := 200700721116407241147467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 114 (v := 203061904357842063754315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 46 (v := 205423087599276886361163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 6 (v := 217229003806450999395403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 187 (v := 219590187047885822002251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 50 (v := 221951370289320644609099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 136 (v := 226673736772190289822795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 101 (v := 227854328392907701126219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 1 (v := 231396103255059935036491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 132 (v := 232576694875777346339915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 108 (v := 236118469737929580250187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 84 (v := 237299061358646991553611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 163 (v := 240840836220799225463883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 86 (v := 242021427841516636767307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 59 (v := 255007935669408161104971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 79 (v := 256188527290125572408395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 112 (v := 259730302152277806318667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 178 (v := 260910893772995217622091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 187 (v := 264452668635147451532363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 30 (v := 269175035118017096746059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 31 (v := 273897401600886741959755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 2 (v := 278619768083756387173451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 151 (v := 292786867532365322814539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (24, [(2, 3), (4, 5), (9, 10), (11, 12)]), (28, [(11, 12)]), (36, [(11, 12)]), (40, [(2, 3), (4, 5), (9, 10), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(11, 12)]), (72, [(2, 3), (4, 5), (9, 10), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (88, [(2, 3), (4, 5), (9, 10), (11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (520, [(2, 3), (4, 5), (9, 10), (11, 12)]), (552, [(2, 3), (4, 5), (9, 10), (11, 12)]), (584, [(2, 3), (4, 5), (9, 10), (11, 12)]), (616, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(11, 12)]), (1044, [(11, 12)]), (1092, [(11, 12)]), (1108, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2072, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2088, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2136, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2152, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2168, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2568, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2600, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2632, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2664, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (9, 12), (10, 12)]), (3328, [(7, 8)]), (3344, [(7, 8)]), (3392, [(7, 8)]), (3408, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 145594447319565387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 145594447319565387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 145594447319565387 keys moves eq walked)
end FjordLeaf2x1
