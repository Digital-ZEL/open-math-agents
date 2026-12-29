import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch026
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch047
import Batch057
import Batch070
import Batch071
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch094
import Batch101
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
import Batch259
import Batch264
import Batch269
import Batch270
import Batch271
import Batch272
import Batch273
import Batch274
import Batch275
import Batch278
import Batch281
import Batch287
import Batch288
import Batch289
import Batch292
import Batch293
import Batch295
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
namespace CedarLeaf7x0
def keys : List Nat := [14937415802618955, 151115742389244449457227]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 43 (v := 14937415802618955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 171 (v := 151115742389244449457227) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 14937415802618955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14937415802618955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14937415802618955 keys moves eq walked)
end CedarLeaf7x0
namespace CedarLeaf7x1
def keys : List Nat := [303167791954330699, 1180894788509365634123, 2361486409226776937547, 3542078029944188240971, 4722669650661599544395, 5903261271379010847819, 7083852892096422151243, 8264444512813833454667, 9445036133531244758091, 11806219374966067364939, 18889769099270535185483, 20070360719987946488907, 21250952340705357792331, 22431543961422769095755, 23612135582140180399179, 24792727202857591702603, 25973318823575003006027, 27153910444292414309451, 28334502065009825612875, 30695685306444648219723, 37779235030749116040267, 40140418272183938647115, 42501601513618761253963, 44862784755053583860811, 47223967996488406467659, 49585151237923229074507, 75558166893706277749835, 76738758514423689053259, 80280533376575922963531, 81461124997293334266955, 113337098756663439459403, 118059465239533084673099, 151116030619620601168971, 152296622240338012472395, 153477213861055423775819, 154657805481772835079243, 155838397102490246382667, 157018988723207657686091, 158199580343925068989515, 159380171964642480292939, 160560763585359891596363, 162921946826794714203211, 170005496551099182023755, 171186088171816593327179, 172366679792534004630603, 173547271413251415934027, 174727863033968827237451, 175908454654686238540875, 177089046275403649844299, 178269637896121061147723, 179450229516838472451147, 181811412758273295057995, 188894962482577762878539, 191256145724012585485387, 193617328965447408092235, 195978512206882230699083, 198339695448317053305931, 200700878689751875912779, 226673894345534924588107, 227854485966252335891531, 231396260828404569801803, 232576852449121981105227, 264452826208492086297675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 94 (v := 303167791954330699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 58 (v := 1180894788509365634123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 93 (v := 2361486409226776937547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 13 (v := 3542078029944188240971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 177 (v := 4722669650661599544395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 161 (v := 5903261271379010847819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 190 (v := 7083852892096422151243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 174 (v := 8264444512813833454667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 106 (v := 9445036133531244758091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 2 (v := 11806219374966067364939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 125 (v := 18889769099270535185483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 168 (v := 20070360719987946488907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 68 (v := 21250952340705357792331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 76 (v := 22431543961422769095755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 73 (v := 23612135582140180399179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 91 (v := 24792727202857591702603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 146 (v := 25973318823575003006027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 98 (v := 27153910444292414309451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 187 (v := 28334502065009825612875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 97 (v := 30695685306444648219723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 1 (v := 37779235030749116040267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 56 (v := 40140418272183938647115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 36 (v := 42501601513618761253963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 131 (v := 44862784755053583860811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 120 (v := 47223967996488406467659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 153 (v := 49585151237923229074507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 53 (v := 75558166893706277749835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 128 (v := 76738758514423689053259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 92 (v := 80280533376575922963531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 62 (v := 81461124997293334266955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 187 (v := 113337098756663439459403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 102 (v := 118059465239533084673099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 32 (v := 151116030619620601168971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 25 (v := 152296622240338012472395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 143 (v := 153477213861055423775819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 176 (v := 154657805481772835079243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 153 (v := 155838397102490246382667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 5 (v := 157018988723207657686091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 14 (v := 158199580343925068989515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 153 (v := 159380171964642480292939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 77 (v := 160560763585359891596363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 48 (v := 162921946826794714203211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 57 (v := 170005496551099182023755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 149 (v := 171186088171816593327179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 83 (v := 172366679792534004630603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 138 (v := 173547271413251415934027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 191 (v := 174727863033968827237451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 191 (v := 175908454654686238540875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 74 (v := 177089046275403649844299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 184 (v := 178269637896121061147723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 28 (v := 179450229516838472451147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 110 (v := 181811412758273295057995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 4 (v := 188894962482577762878539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 171 (v := 191256145724012585485387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 100 (v := 193617328965447408092235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 59 (v := 195978512206882230699083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 24 (v := 198339695448317053305931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 169 (v := 200700878689751875912779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 160 (v := 226673894345534924588107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 119 (v := 227854485966252335891531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 22 (v := 231396260828404569801803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 147 (v := 232576852449121981105227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 16 (v := 264452826208492086297675) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 303167791954330699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 303167791954330699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 303167791954330699 keys moves eq walked)
end CedarLeaf7x1
namespace CedarLeaf7x2
def keys : List Nat := [591398168106042443, 1181183018885517345867, 2361774639602928649291, 4722957881037751256139, 7084141122472573862987, 9445324363907396469835, 11806507605342219076683, 18890057329646686897227, 21251240571081509504075, 23612423812516332110923, 25973607053951154717771, 28334790295385977324619, 30695973536820799931467, 37779523261125267752011, 40140706502560090358859, 42501889743994912965707, 44863072985429735572555, 47224256226864558179403, 49585439468299380786251, 75558455124082429461579, 80280821606952074675275, 113337386987039591171147, 118059753469909236384843, 151116318849996752880715, 153477502091431575487563, 155838685332866398094411, 158199868574301220701259, 160561051815736043308107, 162922235057170865914955, 170005784781475333735499, 172366968022910156342347, 174728151264344978949195, 177089334505779801556043, 179450517747214624162891, 181811700988649446769739, 188895250712953914590283, 191256433954388737197131, 193617617195823559803979, 195978800437258382410827, 198339983678693205017675, 200701166920128027624523, 226674182575911076299851, 231396549058780721513547, 264453114438868238009419, 269175480921737883223115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 145 (v := 591398168106042443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 106 (v := 1181183018885517345867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 142 (v := 2361774639602928649291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 30 (v := 4722957881037751256139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 34 (v := 7084141122472573862987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 147 (v := 9445324363907396469835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 33 (v := 11806507605342219076683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 162 (v := 18890057329646686897227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 94 (v := 21251240571081509504075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 102 (v := 23612423812516332110923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 164 (v := 25973607053951154717771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 31 (v := 28334790295385977324619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 119 (v := 30695973536820799931467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 44 (v := 37779523261125267752011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 78 (v := 40140706502560090358859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 72 (v := 42501889743994912965707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 150 (v := 44863072985429735572555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 147 (v := 47224256226864558179403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 169 (v := 49585439468299380786251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 97 (v := 75558455124082429461579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 132 (v := 80280821606952074675275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 24 (v := 113337386987039591171147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 126 (v := 118059753469909236384843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 82 (v := 151116318849996752880715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 191 (v := 153477502091431575487563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 5 (v := 155838685332866398094411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 49 (v := 158199868574301220701259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 117 (v := 160561051815736043308107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 78 (v := 162922235057170865914955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 93 (v := 170005784781475333735499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 109 (v := 172366968022910156342347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 27 (v := 174728151264344978949195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 92 (v := 177089334505779801556043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 63 (v := 179450517747214624162891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 131 (v := 181811700988649446769739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 47 (v := 188895250712953914590283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 1 (v := 191256433954388737197131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 135 (v := 193617617195823559803979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 78 (v := 195978800437258382410827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 51 (v := 198339983678693205017675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 185 (v := 200701166920128027624523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 12 (v := 226674182575911076299851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 61 (v := 231396549058780721513547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 45 (v := 264453114438868238009419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 60 (v := 269175480921737883223115) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 591398168106042443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 591398168106042443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 591398168106042443 keys moves eq walked)
end CedarLeaf7x2
namespace CedarLeaf7x3
def keys : List Nat := [1167858920409465931, 2362351100355232072779, 4723534341790054679627, 9445900824659699893323, 18890633790398990320715, 23613000273268635534411, 28335366756138280748107, 37780099721877571175499, 42502466204747216389195, 47224832687616861602891, 75559031584834732885067, 80281398067704378098763, 113337963447791894594635, 118060329930661539808331, 151116895310749056304203, 155839261793618701517899, 160561628276488346731595, 170006361242227637158987, 174728727725097282372683, 179451094207966927586379, 188895827173706218013771, 193618193656575863227467, 198340560139445508441163, 226674759036663379723339, 231397125519533024937035, 264453690899620541432907, 269176057382490186646603]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 28 (v := 1167858920409465931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 24 (v := 2362351100355232072779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 96 (v := 4723534341790054679627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 13 (v := 9445900824659699893323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 22 (v := 18890633790398990320715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 143 (v := 23613000273268635534411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 81 (v := 28335366756138280748107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 100 (v := 37780099721877571175499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 119 (v := 42502466204747216389195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 190 (v := 47224832687616861602891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 159 (v := 75559031584834732885067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 184 (v := 80281398067704378098763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 57 (v := 113337963447791894594635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 153 (v := 118060329930661539808331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 155 (v := 151116895310749056304203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 70 (v := 155839261793618701517899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 173 (v := 160561628276488346731595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 144 (v := 170006361242227637158987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 67 (v := 174728727725097282372683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 111 (v := 179451094207966927586379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 103 (v := 188895827173706218013771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 182 (v := 193618193656575863227467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 94 (v := 198340560139445508441163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 73 (v := 226674759036663379723339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 109 (v := 231397125519533024937035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 78 (v := 264453690899620541432907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 86 (v := 269176057382490186646603) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1167858920409465931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1167858920409465931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1167858920409465931 keys moves eq walked)
end CedarLeaf7x3
