import Batch000
import Batch011
import Batch013
import Batch025
import Batch028
import Batch036
import Batch044
import Batch046
import Batch054
import Batch061
import Batch062
import Batch066
import Batch069
import Batch093
import Batch099
import Batch104
import Batch105
import Batch107
import Batch109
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
import Batch228
import Batch229
import Batch240
import Batch244
import Batch245
import Batch249
import Batch252
import Batch253
import Batch258
import Batch260
import Batch261
import Batch262
import Batch264
import Batch275
import Batch278
import Batch279
import Batch280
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
namespace FjordLeaf1x0
def keys : List Nat := [1338521755354187, 151115728790350402192459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 9 (v := 1338521755354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 136 (v := 151115728790350402192459) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 1338521755354187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1338521755354187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1338521755354187 keys moves eq walked)
end FjordLeaf1x0
namespace FjordLeaf1x1
def keys : List Nat := [289568897907065931, 590585379256612717643, 1180881189615318369355, 3542064431050140976203, 4722656051767552279627, 5903247672484963583051, 8264430913919786189899, 9445022534637197493323, 10625614155354608796747, 12986797396789431403595, 14167389017506842707019, 15347980638224254010443, 17709163879659076617291, 28334488466115778348107, 29515080086833189651531, 31876263328268012258379, 33056854948985423561803, 34237446569702834865227, 36598629811137657472075, 37779221431855068775499, 42501587914724713989195, 47223954397594359202891, 51946320880464004416587, 66113420329072940057675, 70835786811942585271371, 76738744915529641788491, 81461111398399287002187, 86183477881268932215883, 90905844364138577429579, 105072943812747513070667, 109795310295617158284363, 113337085157769392194635, 118059451640639037408331, 122781818123508682622027, 127504184606378327835723, 141671284054987263476811, 146393650537856908690507, 151116017020726553904203, 152296608641443965207627, 154657791882878787814475, 155838383503596199117899, 157018975124313610421323, 159380158365748433028171, 160560749986465844331595, 161741341607183255635019, 164102524848618078241867, 165283116469335489545291, 166463708090052900848715, 168824891331487723455563, 179450215917944425186379, 180630807538661836489803, 182991990780096659096651, 184172582400814070400075, 185353174021531481703499, 187714357262966304310347, 188894948883683715613771, 193617315366553360827467, 198339681849423006041163, 203062048332292651254859, 217229147780901586895947, 221951514263771232109643, 227854472367358288626763, 232576838850227933840459, 237299205333097579054155, 242021571815967224267851, 256188671264576159908939, 260911037747445805122635, 264452812609598039032907, 269175179092467684246603, 273897545575337329460299, 278619912058206974673995, 292787011506815910315083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 74 (v := 289568897907065931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 155 (v := 590585379256612717643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 38 (v := 1180881189615318369355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 189 (v := 3542064431050140976203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 157 (v := 4722656051767552279627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 147 (v := 5903247672484963583051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 160 (v := 8264430913919786189899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 88 (v := 9445022534637197493323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 102 (v := 10625614155354608796747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 118 (v := 12986797396789431403595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 187 (v := 14167389017506842707019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 108 (v := 15347980638224254010443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 170 (v := 17709163879659076617291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 172 (v := 28334488466115778348107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 177 (v := 29515080086833189651531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 81 (v := 31876263328268012258379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 57 (v := 33056854948985423561803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 96 (v := 34237446569702834865227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 94 (v := 36598629811137657472075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 174 (v := 37779221431855068775499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 18 (v := 42501587914724713989195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 107 (v := 47223954397594359202891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 121 (v := 51946320880464004416587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 141 (v := 66113420329072940057675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 171 (v := 70835786811942585271371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 115 (v := 76738744915529641788491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 50 (v := 81461111398399287002187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 121 (v := 86183477881268932215883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 78 (v := 90905844364138577429579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 49 (v := 105072943812747513070667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 116 (v := 109795310295617158284363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 170 (v := 113337085157769392194635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 87 (v := 118059451640639037408331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 138 (v := 122781818123508682622027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 91 (v := 127504184606378327835723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 58 (v := 141671284054987263476811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 142 (v := 146393650537856908690507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 12 (v := 151116017020726553904203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 5 (v := 152296608641443965207627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 160 (v := 154657791882878787814475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 133 (v := 155838383503596199117899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 183 (v := 157018975124313610421323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 139 (v := 159380158365748433028171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 59 (v := 160560749986465844331595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 90 (v := 161741341607183255635019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 172 (v := 164102524848618078241867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 48 (v := 165283116469335489545291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 190 (v := 166463708090052900848715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 0 (v := 168824891331487723455563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 13 (v := 179450215917944425186379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 22 (v := 180630807538661836489803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 62 (v := 182991990780096659096651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 113 (v := 184172582400814070400075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 81 (v := 185353174021531481703499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 154 (v := 187714357262966304310347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 177 (v := 188894948883683715613771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 82 (v := 193617315366553360827467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 11 (v := 198339681849423006041163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 117 (v := 203062048332292651254859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 10 (v := 217229147780901586895947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 53 (v := 221951514263771232109643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 106 (v := 227854472367358288626763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 135 (v := 232576838850227933840459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 87 (v := 237299205333097579054155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 87 (v := 242021571815967224267851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 81 (v := 256188671264576159908939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 179 (v := 260911037747445805122635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 0 (v := 264452812609598039032907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 33 (v := 269175179092467684246603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 36 (v := 273897545575337329460299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 4 (v := 278619912058206974673995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 155 (v := 292787011506815910315083) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5), (9, 10)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (96, [(4, 5), (9, 10)]), (104, [(11, 12)]), (120, [(11, 12)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (520, [(11, 12)]), (544, [(4, 5), (9, 10)]), (552, [(11, 12)]), (584, [(11, 12)]), (608, [(4, 5), (9, 10)]), (616, [(11, 12)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(11, 12)]), (1048, [(11, 12)]), (1088, [(4, 5), (9, 10)]), (1096, [(11, 12)]), (1112, [(11, 12)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1544, [(11, 12)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2080, [(4, 5), (9, 10)]), (2144, [(4, 5), (9, 10)]), (2208, [(4, 5), (9, 10)]), (2272, [(4, 5), (9, 10)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2464, [(4, 5), (9, 10)]), (2528, [(4, 5), (9, 10)]), (2592, [(4, 5), (9, 10)]), (2656, [(4, 5), (9, 10)]), (2720, [(4, 5), (9, 10)]), (2784, [(4, 5), (9, 10)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (2976, [(4, 5), (9, 10)]), (3040, [(4, 5), (9, 10)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3264, [(4, 5), (9, 10)]), (3328, [(7, 8)]), (3344, [(7, 8)]), (3392, [(7, 8)]), (3408, [(7, 8)]), (3456, [(4, 5), (9, 10)]), (3520, [(4, 5), (9, 10)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 289568897907065931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 289568897907065931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 289568897907065931 keys moves eq walked)
end FjordLeaf1x1
