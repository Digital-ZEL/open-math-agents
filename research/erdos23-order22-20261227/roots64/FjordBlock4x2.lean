import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch054
import Batch056
import Batch057
import Batch061
import Batch062
import Batch063
import Batch066
import Batch067
import Batch070
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch094
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch121
import Batch126
import Batch132
import Batch135
import Batch141
import Batch162
import Batch171
import Batch177
import Batch183
import Batch186
import Batch190
import Batch195
import Batch199
import Batch202
import Batch204
import Batch205
import Batch208
import Batch210
import Batch211
import Batch217
import Batch220
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch251
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch269
import Batch270
import Batch271
import Batch272
import Batch273
import Batch274
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch289
import Batch292
import Batch293
import Batch295
import Batch301
import Batch308
import Batch310
import Batch312
import Batch313
import Batch315
import Batch316
import Batch318
import Batch319
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x0
def keys : List Nat := [151115728737435315012683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch228.checked 135 (v := 151115728737435315012683) (by decide +kernel))
ExactSlot.empty)
def moves : PivotRows.Table := []
theorem walked : RowMask.check 1285606668174411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1285606668174411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1285606668174411 keys moves eq walked)
end FjordLeaf4x0
namespace FjordLeaf4x1
def keys : List Nat := [289515982819886155, 590585326341525537867, 1180881136700231189579, 2361472757417642493003, 3542064378135053796427, 4722655998852465099851, 5903247619569876403275, 7083839240287287706699, 8264430861004699010123, 9445022481722110313547, 10625614102439521616971, 11806205723156932920395, 12986797343874344223819, 14167388964591755527243, 15347980585309166830667, 16528572206026578134091, 18889755447461400740939, 20070347068178812044363, 21250938688896223347787, 22431530309613634651211, 23612121930331045954635, 24792713551048457258059, 25973305171765868561483, 27153896792483279864907, 28334488413200691168331, 29515080033918102471755, 30695671654635513775179, 31876263275352925078603, 33056854896070336382027, 34237446516787747685451, 35418038137505158988875, 37779221378939981595723, 40140404620374804202571, 42501587861809626809419, 44862771103244449416267, 47223954344679272023115, 49585137586114094629963, 75558153241897143305291, 76738744862614554608715, 80280519724766788518987, 81461111345484199822411, 85002886207636433732683, 86183477828353845036107, 94447619173375724160075, 95628210794093135463499, 99169985656245369373771, 100350577276962780677195, 103892352139115014587467, 105072943759832425890891, 113337085104854305014859, 118059451587723950228555, 122781818070593595442251, 151116016967811466724427, 152296608588528878027851, 153477200209246289331275, 154657791829963700634699, 155838383450681111938123, 157018975071398523241547, 158199566692115934544971, 159380158312833345848395, 160560749933550757151819, 161741341554268168455243, 162921933174985579758667, 164102524795702991062091, 165283116416420402365515, 166463708037137813668939, 167644299657855224972363, 170005482899290047579211, 171186074520007458882635, 172366666140724870186059, 173547257761442281489483, 174727849382159692792907, 175908441002877104096331, 177089032623594515399755, 178269624244311926703179, 179450215865029338006603, 180630807485746749310027, 181811399106464160613451, 182991990727181571916875, 184172582347898983220299, 188894948830768628433995, 191256132072203451040843, 193617315313638273647691, 195978498555073096254539, 198339681796507918861387, 200700865037942741468235, 226673880693725790143563, 227854472314443201446987, 231396247176595435357259, 232576838797312846660683, 236118613659465080570955, 237299205280182491874379, 245563346625204370998347, 246743938245921782301771, 250285713108074016212043, 251466304728791427515467, 255008079590943661425739, 256188671211661072729163, 264452812556682951853131, 269175179039552597066827, 273897545522422242280523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 73 (v := 289515982819886155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 154 (v := 590585326341525537867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 37 (v := 1180881136700231189579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 77 (v := 2361472757417642493003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 188 (v := 3542064378135053796427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 156 (v := 4722655998852465099851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 146 (v := 5903247619569876403275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 174 (v := 7083839240287287706699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 159 (v := 8264430861004699010123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 87 (v := 9445022481722110313547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 101 (v := 10625614102439521616971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 181 (v := 11806205723156932920395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 117 (v := 12986797343874344223819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 186 (v := 14167388964591755527243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 107 (v := 15347980585309166830667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 144 (v := 16528572206026578134091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 108 (v := 18889755447461400740939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 156 (v := 20070347068178812044363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 54 (v := 21250938688896223347787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 65 (v := 22431530309613634651211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 57 (v := 23612121930331045954635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 81 (v := 24792713551048457258059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 133 (v := 25973305171765868561483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 90 (v := 27153896792483279864907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 171 (v := 28334488413200691168331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 176 (v := 29515080033918102471755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 87 (v := 30695671654635513775179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 80 (v := 31876263275352925078603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 56 (v := 33056854896070336382027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 95 (v := 34237446516787747685451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 53 (v := 35418038137505158988875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 173 (v := 37779221378939981595723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 46 (v := 40140404620374804202571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 17 (v := 42501587861809626809419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 121 (v := 44862771103244449416267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 106 (v := 47223954344679272023115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 146 (v := 49585137586114094629963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 38 (v := 75558153241897143305291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 114 (v := 76738744862614554608715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 78 (v := 80280519724766788518987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 49 (v := 81461111345484199822411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 113 (v := 85002886207636433732683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 120 (v := 86183477828353845036107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 27 (v := 94447619173375724160075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 143 (v := 95628210794093135463499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 29 (v := 99169985656245369373771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 97 (v := 100350577276962780677195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 100 (v := 103892352139115014587467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 48 (v := 105072943759832425890891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 169 (v := 113337085104854305014859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 86 (v := 118059451587723950228555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 137 (v := 122781818070593595442251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 11 (v := 151116016967811466724427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 4 (v := 152296608588528878027851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 127 (v := 153477200209246289331275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 159 (v := 154657791829963700634699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 132 (v := 155838383450681111938123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 182 (v := 157018975071398523241547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 190 (v := 158199566692115934544971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 138 (v := 159380158312833345848395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 58 (v := 160560749933550757151819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 89 (v := 161741341554268168455243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 35 (v := 162921933174985579758667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 171 (v := 164102524795702991062091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 47 (v := 165283116416420402365515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 189 (v := 166463708037137813668939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 67 (v := 167644299657855224972363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 40 (v := 170005482899290047579211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 137 (v := 171186074520007458882635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 69 (v := 172366666140724870186059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 127 (v := 173547257761442281489483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 175 (v := 174727849382159692792907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 181 (v := 175908441002877104096331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 61 (v := 177089032623594515399755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 176 (v := 178269624244311926703179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 12 (v := 179450215865029338006603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 21 (v := 180630807485746749310027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 101 (v := 181811399106464160613451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 61 (v := 182991990727181571916875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 112 (v := 184172582347898983220299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 176 (v := 188894948830768628433995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 161 (v := 191256132072203451040843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 81 (v := 193617315313638273647691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 49 (v := 195978498555073096254539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 10 (v := 198339681796507918861387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 162 (v := 200700865037942741468235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 145 (v := 226673880693725790143563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 105 (v := 227854472314443201446987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 8 (v := 231396247176595435357259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 134 (v := 232576838797312846660683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 116 (v := 236118613659465080570955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 86 (v := 237299205280182491874379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 123 (v := 245563346625204370998347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 174 (v := 246743938245921782301771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 59 (v := 250285713108074016212043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 22 (v := 251466304728791427515467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 65 (v := 255008079590943661425739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 80 (v := 256188671211661072729163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 191 (v := 264452812556682951853131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 32 (v := 269175179039552597066827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 35 (v := 273897545522422242280523) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (520, [(11, 12)]), (552, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1032, [(11, 12)]), (1048, [(11, 12)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2288, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2512, [(0, 12), (1, 6), (2, 7), (3, 8), (5, 11), (9, 12), (10, 11), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 11), (9, 12), (10, 11), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3520, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 289515982819886155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 289515982819886155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 289515982819886155 keys moves eq walked)
end FjordLeaf4x1
namespace FjordLeaf4x2
def keys : List Nat := [577746358971597899, 1181169367076382901323, 2361760987793794204747, 4722944229228616811595, 7084127470663439418443, 9445310712098262025291, 11806493953533084632139, 14167677194967907238987, 16528860436402729845835, 18890043677837552452683, 21251226919272375059531, 23612410160707197666379, 25973593402142020273227, 28334776643576842880075, 30695959885011665486923, 33057143126446488093771, 35418326367881310700619, 37779509609316133307467, 40140692850750955914315, 42501876092185778521163, 44863059333620601128011, 47224242575055423734859, 49585425816490246341707, 75558441472273295017035, 80280807955142940230731, 85003174438012585444427, 94447907403751875871819, 99170273886621521085515, 103892640369491166299211, 113337373335230456726603, 118059739818100101940299, 122782106300969747153995, 151116305198187618436171, 153477488439622441043019, 155838671681057263649867, 158199854922492086256715, 160561038163926908863563, 162922221405361731470411, 165283404646796554077259, 167644587888231376684107, 170005771129666199290955, 172366954371101021897803, 174728137612535844504651, 177089320853970667111499, 179450504095405489718347, 181811687336840312325195, 184172870578275134932043, 186534053819709957538891, 188895237061144780145739, 191256420302579602752587, 193617603544014425359435, 195978786785449247966283, 198339970026884070573131, 200701153268318893179979, 226674168924101941855307, 231396535406971587069003, 236118901889841232282699, 245563634855580522710091, 250286001338450167923787, 255008367821319813137483, 264453100787059103564875, 269175467269928748778571, 273897833752798393992267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 117 (v := 577746358971597899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 81 (v := 1181169367076382901323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 114 (v := 2361760987793794204747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 4 (v := 4722944229228616811595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 16 (v := 7084127470663439418443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 127 (v := 9445310712098262025291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 20 (v := 11806493953533084632139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 21 (v := 14167677194967907238987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 165 (v := 16528860436402729845835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 141 (v := 18890043677837552452683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 79 (v := 21251226919272375059531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 83 (v := 23612410160707197666379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 152 (v := 25973593402142020273227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 14 (v := 28334776643576842880075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 110 (v := 30695959885011665486923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 74 (v := 33057143126446488093771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 66 (v := 35418326367881310700619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 20 (v := 37779509609316133307467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 69 (v := 40140692850750955914315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 49 (v := 42501876092185778521163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 141 (v := 44863059333620601128011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 134 (v := 47224242575055423734859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 163 (v := 49585425816490246341707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 73 (v := 75558441472273295017035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 109 (v := 80280807955142940230731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 130 (v := 85003174438012585444427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 48 (v := 94447907403751875871819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 44 (v := 99170273886621521085515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 113 (v := 103892640369491166299211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 0 (v := 113337373335230456726603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 105 (v := 118059739818100101940299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 148 (v := 122782106300969747153995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 54 (v := 151116305198187618436171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 163 (v := 153477488439622441043019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 171 (v := 155838671681057263649867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 31 (v := 158199854922492086256715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 97 (v := 160561038163926908863563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 65 (v := 162922221405361731470411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 73 (v := 165283404646796554077259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 87 (v := 167644587888231376684107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 72 (v := 170005771129666199290955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 94 (v := 172366954371101021897803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 8 (v := 174728137612535844504651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 80 (v := 177089320853970667111499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 46 (v := 179450504095405489718347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 123 (v := 181811687336840312325195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 127 (v := 184172870578275134932043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 113 (v := 186534053819709957538891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 23 (v := 188895237061144780145739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 184 (v := 191256420302579602752587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 112 (v := 193617603544014425359435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 69 (v := 195978786785449247966283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 38 (v := 198339970026884070573131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 179 (v := 200701153268318893179979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 180 (v := 226674168924101941855307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 38 (v := 231396535406971587069003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 133 (v := 236118901889841232282699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 144 (v := 245563634855580522710091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 74 (v := 250286001338450167923787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 78 (v := 255008367821319813137483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 21 (v := 264453100787059103564875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 41 (v := 269175467269928748778571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 46 (v := 273897833752798393992267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3520, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 577746358971597899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 577746358971597899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 577746358971597899 keys moves eq walked)
end FjordLeaf4x2
