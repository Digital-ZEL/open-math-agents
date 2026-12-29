import Batch000
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch067
import Batch069
import Batch070
import Batch081
import Batch086
import Batch091
import Batch093
import Batch094
import Batch101
import Batch105
import Batch108
import Batch109
import Batch110
import Batch121
import Batch126
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
import Batch147
import Batch151
import Batch153
import Batch155
import Batch158
import Batch159
import Batch162
import Batch171
import Batch177
import Batch183
import Batch210
import Batch211
import Batch217
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch246
import Batch250
import Batch251
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch263
import Batch264
import Batch270
import Batch271
import Batch272
import Batch274
import Batch275
import Batch278
import Batch279
import Batch281
import Batch287
import Batch289
import Batch292
import Batch293
import Batch295
import Batch296
import Batch297
import Batch299
import Batch300
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x0
def keys : List Nat := [14919827877987403, 151115742371656524825675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 41 (v := 14919827877987403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 169 (v := 151115742371656524825675) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 14919827877987403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14919827877987403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14919827877987403 keys moves eq walked)
end EmberLeaf3x0
namespace EmberLeaf3x1
def keys : List Nat := [303150204029699147, 1180894770921441002571, 2361486391638852305995, 3542078012356263609419, 4722669633073674912843, 5903261253791086216267, 7083852874508497519691, 8264444495225908823115, 9445036115943320126539, 10625627736660731429963, 11806219357378142733387, 12986810978095554036811, 14167402598812965340235, 15347994219530376643659, 16528585840247787947083, 17709177460965199250507, 18889769081682610553931, 21250952323117433160779, 23612135564552255767627, 25973318805987078374475, 28334502047421900981323, 30695685288856723588171, 33056868530291546195019, 35418051771726368801867, 37779235013161191408715, 40140418254596014015563, 42501601496030836622411, 44862784737465659229259, 47223967978900481836107, 49585151220335304442955, 51946334461770127049803, 54307517703204949656651, 56668700944639772263499, 59029884186074594870347, 61391067427509417477195, 63752250668944240084043, 66113433910379062690891, 68474617151813885297739, 70835800393248707904587, 75558166876118353118283, 76738758496835764421707, 80280533358987998331979, 81461124979705409635403, 113337098739075514827851, 118059465221945160041547, 151116030602032676537419, 152296622222750087840843, 153477213843467499144267, 154657805464184910447691, 155838397084902321751115, 157018988705619733054539, 158199580326337144357963, 159380171947054555661387, 160560763567771966964811, 161741355188489378268235, 162921946809206789571659, 164102538429924200875083, 165283130050641612178507, 166463721671359023481931, 167644313292076434785355, 168824904912793846088779, 170005496533511257392203, 172366679774946079999051, 174727863016380902605899, 177089046257815725212747, 179450229499250547819595, 181811412740685370426443, 184172595982120193033291, 188894962464989838246987, 191256145706424660853835, 193617328947859483460683, 195978512189294306067531, 198339695430729128674379, 200700878672163951281227, 203062061913598773888075, 205423245155033596494923, 207784428396468419101771, 210145611637903241708619, 212506794879338064315467, 214867978120772886922315, 217229161362207709529163, 226673894327946999956555, 227854485948664411259979, 231396260810816645170251, 232576852431534056473675, 264452826190904161666123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 92 (v := 303150204029699147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 56 (v := 1180894770921441002571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 91 (v := 2361486391638852305995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 11 (v := 3542078012356263609419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 175 (v := 4722669633073674912843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 159 (v := 5903261253791086216267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 188 (v := 7083852874508497519691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 172 (v := 8264444495225908823115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 104 (v := 9445036115943320126539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 110 (v := 10625627736660731429963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 0 (v := 11806219357378142733387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 125 (v := 12986810978095554036811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 8 (v := 14167402598812965340235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 114 (v := 15347994219530376643659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 152 (v := 16528585840247787947083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 176 (v := 17709177460965199250507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 123 (v := 18889769081682610553931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 66 (v := 21250952323117433160779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 71 (v := 23612135564552255767627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 144 (v := 25973318805987078374475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 185 (v := 28334502047421900981323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 95 (v := 30695685288856723588171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 64 (v := 33056868530291546195019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 58 (v := 35418051771726368801867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 191 (v := 37779235013161191408715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 54 (v := 40140418254596014015563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 34 (v := 42501601496030836622411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 129 (v := 44862784737465659229259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 119 (v := 47223967978900481836107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 152 (v := 49585151220335304442955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 130 (v := 51946334461770127049803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 155 (v := 54307517703204949656651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 174 (v := 56668700944639772263499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 144 (v := 59029884186074594870347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 14 (v := 61391067427509417477195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 22 (v := 63752250668944240084043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 144 (v := 66113433910379062690891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 112 (v := 68474617151813885297739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 174 (v := 70835800393248707904587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 51 (v := 75558166876118353118283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 126 (v := 76738758496835764421707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 90 (v := 80280533358987998331979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 60 (v := 81461124979705409635403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 185 (v := 113337098739075514827851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 101 (v := 118059465221945160041547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 30 (v := 151116030602032676537419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 23 (v := 152296622222750087840843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 141 (v := 153477213843467499144267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 174 (v := 154657805464184910447691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 151 (v := 155838397084902321751115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 3 (v := 157018988705619733054539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 12 (v := 158199580326337144357963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 151 (v := 159380171947054555661387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 75 (v := 160560763567771966964811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 98 (v := 161741355188489378268235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 46 (v := 162921946809206789571659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 179 (v := 164102538429924200875083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 61 (v := 165283130050641612178507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 4 (v := 166463721671359023481931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 75 (v := 167644313292076434785355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 6 (v := 168824904912793846088779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 55 (v := 170005496533511257392203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 81 (v := 172366679774946079999051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 189 (v := 174727863016380902605899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 72 (v := 177089046257815725212747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 26 (v := 179450229499250547819595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 109 (v := 181811412740685370426443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 118 (v := 184172595982120193033291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 2 (v := 188894962464989838246987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 169 (v := 191256145706424660853835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 98 (v := 193617328947859483460683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 57 (v := 195978512189294306067531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 23 (v := 198339695430729128674379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 168 (v := 200700878672163951281227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 126 (v := 203062061913598773888075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 52 (v := 205423245155033596494923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 88 (v := 207784428396468419101771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 16 (v := 210145611637903241708619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 68 (v := 212506794879338064315467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 179 (v := 214867978120772886922315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 13 (v := 217229161362207709529163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 158 (v := 226673894327946999956555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 117 (v := 227854485948664411259979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 20 (v := 231396260810816645170251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 145 (v := 232576852431534056473675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 15 (v := 264452826190904161666123) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(992, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 9), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 11), (9, 10), (10, 12)]), (2976, [(0, 12), (1, 8), (2, 7), (3, 5), (4, 9), (5, 11), (6, 10), (7, 8), (8, 9), (10, 12)]), (3008, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 9), (5, 11), (9, 12), (10, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 303150204029699147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 303150204029699147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 303150204029699147 keys moves eq walked)
end EmberLeaf3x1
namespace EmberLeaf3x2
def keys : List Nat := [591380580181410891, 1181183001297592714315, 2361774622015004017739, 4722957863449826624587, 7084141104884649231435, 9445324346319471838283, 11806507587754294445131, 14167690829189117051979, 16528874070623939658827, 18890057312058762265675, 21251240553493584872523, 23612423794928407479371, 25973607036363230086219, 28334790277798052693067, 30695973519232875299915, 33057156760667697906763, 35418340002102520513611, 37779523243537343120459, 40140706484972165727307, 42501889726406988334155, 44863072967841810941003, 47224256209276633547851, 49585439450711456154699, 51946622692146278761547, 54307805933581101368395, 56668989175015923975243, 59030172416450746582091, 61391355657885569188939, 63752538899320391795787, 66113722140755214402635, 68474905382190037009483, 70836088623624859616331, 75558455106494504830027, 80280821589364150043723, 113337386969451666539595, 118059753452321311753291, 151116318832408828249163, 153477502073843650856011, 155838685315278473462859, 158199868556713296069707, 160561051798148118676555, 162922235039582941283403, 165283418281017763890251, 167644601522452586497099, 170005784763887409103947, 172366968005322231710795, 174728151246757054317643, 177089334488191876924491, 179450517729626699531339, 181811700971061522138187, 184172884212496344745035, 188895250695365989958731, 191256433936800812565579, 193617617178235635172427, 195978800419670457779275, 198339983661105280386123, 200701166902540102992971, 203062350143974925599819, 205423533385409748206667, 207784716626844570813515, 210145899868279393420363, 212507083109714216027211, 214868266351149038634059, 217229449592583861240907, 226674182558323151668299, 231396549041192796881995, 264453114421280313377867, 269175480904149958591563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 143 (v := 591380580181410891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 104 (v := 1181183001297592714315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 140 (v := 2361774622015004017739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 28 (v := 4722957863449826624587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 32 (v := 7084141104884649231435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 145 (v := 9445324346319471838283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 31 (v := 11806507587754294445131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 36 (v := 14167690829189117051979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 172 (v := 16528874070623939658827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 160 (v := 18890057312058762265675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 92 (v := 21251240553493584872523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 100 (v := 23612423794928407479371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 162 (v := 25973607036363230086219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 29 (v := 28334790277798052693067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 117 (v := 30695973519232875299915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 82 (v := 33057156760667697906763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 69 (v := 35418340002102520513611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 42 (v := 37779523243537343120459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 76 (v := 40140706484972165727307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 70 (v := 42501889726406988334155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 148 (v := 44863072967841810941003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 146 (v := 47224256209276633547851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 168 (v := 49585439450711456154699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 142 (v := 51946622692146278761547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 162 (v := 54307805933581101368395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 189 (v := 56668989175015923975243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 151 (v := 59030172416450746582091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 24 (v := 61391355657885569188939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 27 (v := 63752538899320391795787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 158 (v := 66113722140755214402635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 119 (v := 68474905382190037009483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 184 (v := 70836088623624859616331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 95 (v := 75558455106494504830027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 130 (v := 80280821589364150043723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 22 (v := 113337386969451666539595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 124 (v := 118059753452321311753291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 80 (v := 151116318832408828249163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 189 (v := 153477502073843650856011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 3 (v := 155838685315278473462859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 47 (v := 158199868556713296069707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 115 (v := 160561051798148118676555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 76 (v := 162922235039582941283403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 88 (v := 165283418281017763890251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 94 (v := 167644601522452586497099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 91 (v := 170005784763887409103947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 107 (v := 172366968005322231710795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 25 (v := 174728151246757054317643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 90 (v := 177089334488191876924491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 61 (v := 179450517729626699531339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 130 (v := 181811700971061522138187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 135 (v := 184172884212496344745035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 45 (v := 188895250695365989958731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 191 (v := 191256433936800812565579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 133 (v := 193617617178235635172427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 76 (v := 195978800419670457779275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 50 (v := 198339983661105280386123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 184 (v := 200701166902540102992971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 138 (v := 203062350143974925599819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 58 (v := 205423533385409748206667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 102 (v := 207784716626844570813515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 23 (v := 210145899868279393420363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 77 (v := 212507083109714216027211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 184 (v := 214868266351149038634059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 26 (v := 217229449592583861240907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 10 (v := 226674182558323151668299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 59 (v := 231396549041192796881995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 43 (v := 264453114421280313377867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 59 (v := 269175480904149958591563) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (992, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 9), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (2528, [(0, 12), (1, 7), (2, 6), (3, 8), (4, 5), (5, 11), (6, 7), (8, 10), (9, 12)]), (2976, [(0, 12), (1, 8), (2, 7), (3, 5), (4, 9), (5, 11), (6, 10), (7, 8), (8, 9), (9, 12), (10, 12)]), (3008, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 9), (5, 11), (10, 12)])]
theorem walked : RowMask.check 591380580181410891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 591380580181410891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 591380580181410891 keys moves eq walked)
end EmberLeaf3x2
