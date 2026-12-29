import Batch000
import Batch011
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch036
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
import Batch094
import Batch101
import Batch105
import Batch108
import Batch110
import Batch119
import Batch126
import Batch131
import Batch135
import Batch144
import Batch162
import Batch174
import Batch177
import Batch184
import Batch195
import Batch200
import Batch202
import Batch205
import Batch228
import Batch229
import Batch240
import Batch241
import Batch242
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
import Batch272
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
import Batch296
import Batch301
import Batch302
import Batch309
import Batch310
import Batch313
import Batch316
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x0
def keys : List Nat := [23382493999072331, 151115750834322645910603]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 51 (v := 23382493999072331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 180 (v := 151115750834322645910603) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23382493999072331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23382493999072331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23382493999072331 keys moves eq walked)
end EmberLeaf2x0
namespace EmberLeaf2x1
def keys : List Nat := [311612870150784075, 590607423228856435787, 1180903233587562087499, 2361494854304973390923, 3542086475022384694347, 4722678095739795997771, 5903269716457207301195, 7083861337174618604619, 8264452957892029908043, 9445044578609441211467, 10625636199326852514891, 11806227820044263818315, 12986819440761675121739, 14167411061479086425163, 15348002682196497728587, 16528594302913909032011, 17709185923631320335435, 18889777544348731638859, 21250960785783554245707, 23612144027218376852555, 25973327268653199459403, 28334510510088022066251, 30695693751522844673099, 33056876992957667279947, 35418060234392489886795, 37779243475827312493643, 38959835096544723797067, 42501609958696957707339, 43682201579414369010763, 47223976441566602921035, 51946342924436248134731, 75558175338784474203211, 77919358580219296810059, 80280541821654119416907, 82641725063088942023755, 94447641270263055057995, 96808824511697877664843, 99170007753132700271691, 101531190994567522878539, 151116039064698797622347, 152296630685416208925771, 153477222306133620229195, 154657813926851031532619, 155838405547568442836043, 157018997168285854139467, 158199588789003265442891, 159380180409720676746315, 160560772030438088049739, 161741363651155499353163, 162921955271872910656587, 164102546892590321960011, 165283138513307733263435, 166463730134025144566859, 167644321754742555870283, 168824913375459967173707, 170005504996177378477131, 172366688237612201083979, 174727871479047023690827, 177089054720481846297675, 179450237961916668904523, 181811421203351491511371, 184172604444786314118219, 186533787686221136725067, 188894970927655959331915, 190075562548373370635339, 193617337410525604545611, 194797929031243015849035, 198339703893395249759307, 203062070376264894973003, 226673902790613121041483, 229035086032047943648331, 231396269273482766255179, 233757452514917588862027, 245563368722091701896267, 247924551963526524503115, 250285735204961347109963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 101 (v := 311612870150784075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 168 (v := 590607423228856435787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 65 (v := 1180903233587562087499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 99 (v := 2361494854304973390923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 18 (v := 3542086475022384694347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 182 (v := 4722678095739795997771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 166 (v := 5903269716457207301195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 3 (v := 7083861337174618604619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 179 (v := 8264452957892029908043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 113 (v := 9445044578609441211467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 115 (v := 10625636199326852514891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 8 (v := 11806227820044263818315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 130 (v := 12986819440761675121739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 13 (v := 14167411061479086425163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 118 (v := 15348002682196497728587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 158 (v := 16528594302913909032011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 181 (v := 17709185923631320335435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 129 (v := 18889777544348731638859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 72 (v := 21250960785783554245707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 76 (v := 23612144027218376852555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 150 (v := 25973327268653199459403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 1 (v := 28334510510088022066251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 102 (v := 30695693751522844673099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 68 (v := 33056876992957667279947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 63 (v := 35418060234392489886795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 8 (v := 37779243475827312493643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 147 (v := 38959835096544723797067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 40 (v := 42501609958696957707339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 164 (v := 43682201579414369010763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 126 (v := 47223976441566602921035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 134 (v := 51946342924436248134731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 59 (v := 75558175338784474203211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 85 (v := 77919358580219296810059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 96 (v := 80280541821654119416907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 169 (v := 82641725063088942023755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 38 (v := 94447641270263055057995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 174 (v := 96808824511697877664843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 38 (v := 99170007753132700271691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 19 (v := 101531190994567522878539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 39 (v := 151116039064698797622347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 32 (v := 152296630685416208925771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 149 (v := 153477222306133620229195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 181 (v := 154657813926851031532619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 158 (v := 155838405547568442836043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 10 (v := 157018997168285854139467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 19 (v := 158199588789003265442891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 158 (v := 159380180409720676746315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 84 (v := 160560772030438088049739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 103 (v := 161741363651155499353163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 54 (v := 162921955271872910656587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 184 (v := 164102546892590321960011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 66 (v := 165283138513307733263435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 8 (v := 166463730134025144566859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 81 (v := 167644321754742555870283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 11 (v := 168824913375459967173707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 61 (v := 170005504996177378477131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 87 (v := 172366688237612201083979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 2 (v := 174727871479047023690827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 78 (v := 177089054720481846297675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 34 (v := 179450237961916668904523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 115 (v := 181811421203351491511371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 122 (v := 184172604444786314118219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 112 (v := 186533787686221136725067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 11 (v := 188894970927655959331915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 95 (v := 190075562548373370635339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 104 (v := 193617337410525604545611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 11 (v := 194797929031243015849035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 30 (v := 198339703893395249759307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 130 (v := 203062070376264894973003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 166 (v := 226673902790613121041483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 30 (v := 229035086032047943648331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 26 (v := 231396269273482766255179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 21 (v := 233757452514917588862027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 134 (v := 245563368722091701896267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 22 (v := 247924551963526524503115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 68 (v := 250285735204961347109963) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (520, [(11, 12)]), (536, [(11, 12)]), (648, [(11, 12)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (664, [(11, 12)]), (720, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 12), (11, 12)]), (2704, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2768, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 12), (11, 12)]), (3424, [(0, 10), (1, 9), (2, 12), (3, 4), (4, 7), (5, 7), (6, 8), (8, 12), (9, 12), (10, 11)])]
theorem walked : RowMask.check 311612870150784075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 311612870150784075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 311612870150784075 keys moves eq walked)
end EmberLeaf2x1
namespace EmberLeaf2x2
def keys : List Nat := [599843246302495819, 1181191463963713799243, 2361783084681125102667, 4722966326115947709515, 7084149567550770316363, 9445332808985592923211, 11806516050420415530059, 14167699291855238136907, 16528882533290060743755, 18890065774724883350603, 21251249016159705957451, 23612432257594528564299, 25973615499029351171147, 28334798740464173777995, 30695981981898996384843, 33057165223333818991691, 35418348464768641598539, 37779531706203464205387, 42501898189073109419083, 47224264671942754632779, 51946631154812399846475, 75558463569160625914955, 77919646810595448521803, 80280830052030271128651, 82642013293465093735499, 94447929500639206769739, 96809112742074029376587, 99170295983508851983435, 151116327295074949334091, 153477510536509771940939, 155838693777944594547787, 158199877019379417154635, 160561060260814239761483, 162922243502249062368331, 165283426743683884975179, 167644609985118707582027, 170005793226553530188875, 172366976467988352795723, 174728159709423175402571, 177089342950857998009419, 179450526192292820616267, 181811709433727643223115, 184172892675162465829963, 186534075916597288436811, 188895259158032111043659, 193617625640901756257355, 198339992123771401471051, 203062358606641046684747, 226674191020989272753227, 229035374262424095360075, 231396557503858917966923, 233757740745293740573771, 245563656952467853608011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 153 (v := 599843246302495819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 113 (v := 1181191463963713799243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 150 (v := 2361783084681125102667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 37 (v := 4722966326115947709515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 40 (v := 7084149567550770316363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 155 (v := 9445332808985592923211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 39 (v := 11806516050420415530059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 41 (v := 14167699291855238136907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 177 (v := 16528882533290060743755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 167 (v := 18890065774724883350603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 99 (v := 21251249016159705957451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 107 (v := 23612432257594528564299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 169 (v := 25973615499029351171147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 36 (v := 28334798740464173777995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 123 (v := 30695981981898996384843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 86 (v := 33057165223333818991691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 73 (v := 35418348464768641598539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 51 (v := 37779531706203464205387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 78 (v := 42501898189073109419083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 154 (v := 47224264671942754632779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 146 (v := 51946631154812399846475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 104 (v := 75558463569160625914955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 103 (v := 77919646810595448521803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 138 (v := 80280830052030271128651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 184 (v := 82642013293465093735499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 61 (v := 94447929500639206769739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 182 (v := 96809112742074029376587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 55 (v := 99170295983508851983435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 90 (v := 151116327295074949334091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 7 (v := 153477510536509771940939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 12 (v := 155838693777944594547787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 55 (v := 158199877019379417154635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 125 (v := 160561060260814239761483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 84 (v := 162922243502249062368331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 93 (v := 165283426743683884975179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 99 (v := 167644609985118707582027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 98 (v := 170005793226553530188875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 114 (v := 172366976467988352795723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 32 (v := 174728159709423175402571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 97 (v := 177089342950857998009419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 68 (v := 179450526192292820616267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 135 (v := 181811709433727643223115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 139 (v := 184172892675162465829963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 119 (v := 186534075916597288436811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 54 (v := 188895259158032111043659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 141 (v := 193617625640901756257355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 58 (v := 198339992123771401471051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 142 (v := 203062358606641046684747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 19 (v := 226674191020989272753227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 48 (v := 229035374262424095360075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 67 (v := 231396557503858917966923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 36 (v := 233757740745293740573771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 157 (v := 245563656952467853608011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (528, [(11, 12)]), (592, [(11, 12)]), (656, [(11, 12)]), (720, [(11, 12)]), (1376, [(0, 10), (1, 12), (2, 9), (3, 4), (5, 7), (6, 8)]), (3360, [(0, 10), (1, 4), (2, 12), (3, 9), (4, 9), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)]), (3392, [(0, 10), (1, 4), (2, 12), (3, 9), (4, 9), (5, 7), (6, 8), (7, 11), (8, 10), (9, 10), (11, 12)]), (3424, [(0, 10), (1, 4), (2, 12), (3, 9), (4, 9), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 599843246302495819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 599843246302495819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 599843246302495819 keys moves eq walked)
end EmberLeaf2x2
