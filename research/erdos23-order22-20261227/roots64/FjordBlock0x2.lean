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
import Batch121
import Batch125
import Batch126
import Batch131
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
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
import Batch288
import Batch289
import Batch292
import Batch293
import Batch295
import Batch296
import Batch301
import Batch302
import Batch309
import Batch310
import Batch313
import Batch316
import Batch319
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x0
def keys : List Nat := [23380294975816779, 151115750832123622655051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 50 (v := 23380294975816779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 179 (v := 151115750832123622655051) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23380294975816779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23380294975816779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23380294975816779 keys moves eq walked)
end FjordLeaf0x0
namespace FjordLeaf0x1
def keys : List Nat := [311610671127528523, 590607421029833180235, 1180903231388538831947, 2361494852105950135371, 3542086472823361438795, 4722678093540772742219, 5903269714258184045643, 7083861334975595349067, 8264452955693006652491, 9445044576410417955915, 10625636197127829259339, 11806227817845240562763, 12986819438562651866187, 14167411059280063169611, 15348002679997474473035, 16528594300714885776459, 17709185921432297079883, 18889777542149708383307, 21250960783584530990155, 23612144025019353597003, 25973327266454176203851, 28334510507888998810699, 30695693749323821417547, 33056876990758644024395, 35418060232193466631243, 37779243473628289238091, 38959835094345700541515, 40140426715063111844939, 41321018335780523148363, 42501609956497934451787, 43682201577215345755211, 44862793197932757058635, 46043384818650168362059, 47223976439367579665483, 48404568060084990968907, 49585159680802402272331, 50765751301519813575755, 51946342922237224879179, 53126934542954636182603, 54307526163672047486027, 75558175336585450947659, 77919358578020273554507, 80280541819455096161355, 82641725060889918768203, 94447641268064031802443, 96808824509498854409291, 99170007750933677016139, 101531190992368499622987, 151116039062499774366795, 152296630683217185670219, 153477222303934596973643, 154657813924652008277067, 155838405545369419580491, 157018997166086830883915, 158199588786804242187339, 159380180407521653490763, 160560772028239064794187, 161741363648956476097611, 162921955269673887401035, 164102546890391298704459, 165283138511108710007883, 166463730131826121311307, 167644321752543532614731, 168824913373260943918155, 170005504993978355221579, 172366688235413177828427, 174727871476848000435275, 177089054718282823042123, 179450237959717645648971, 181811421201152468255819, 184172604442587290862667, 186533787684022113469515, 188894970925456936076363, 190075562546174347379787, 191256154166891758683211, 192436745787609169986635, 193617337408326581290059, 194797929029043992593483, 195978520649761403896907, 197159112270478815200331, 198339703891196226503755, 199520295511913637807179, 200700887132631049110603, 203062070374065871717451, 226673902788414097785931, 229035086029848920392779, 231396269271283742999627, 233757452512718565606475, 245563368719892678640715, 247924551961327501247563, 250285735202762323854411, 252646918444197146461259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 100 (v := 311610671127528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 167 (v := 590607421029833180235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 64 (v := 1180903231388538831947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 98 (v := 2361494852105950135371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 17 (v := 3542086472823361438795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 181 (v := 4722678093540772742219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 165 (v := 5903269714258184045643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 2 (v := 7083861334975595349067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 178 (v := 8264452955693006652491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 112 (v := 9445044576410417955915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 114 (v := 10625636197127829259339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 7 (v := 11806227817845240562763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 129 (v := 12986819438562651866187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 12 (v := 14167411059280063169611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 117 (v := 15348002679997474473035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 157 (v := 16528594300714885776459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 180 (v := 17709185921432297079883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 128 (v := 18889777542149708383307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 71 (v := 21250960783584530990155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 75 (v := 23612144025019353597003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 149 (v := 25973327266454176203851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 0 (v := 28334510507888998810699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 101 (v := 30695693749323821417547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 67 (v := 33056876990758644024395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 62 (v := 35418060232193466631243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 7 (v := 37779243473628289238091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 146 (v := 38959835094345700541515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 60 (v := 40140426715063111844939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 95 (v := 41321018335780523148363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 39 (v := 42501609956497934451787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 163 (v := 43682201577215345755211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 135 (v := 44862793197932757058635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 39 (v := 46043384818650168362059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 125 (v := 47223976439367579665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 42 (v := 48404568060084990968907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 157 (v := 49585159680802402272331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 80 (v := 50765751301519813575755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 133 (v := 51946342922237224879179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 115 (v := 53126934542954636182603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 159 (v := 54307526163672047486027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 58 (v := 75558175336585450947659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 84 (v := 77919358578020273554507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 95 (v := 80280541819455096161355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 168 (v := 82641725060889918768203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 37 (v := 94447641268064031802443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 173 (v := 96808824509498854409291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 37 (v := 99170007750933677016139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 18 (v := 101531190992368499622987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 38 (v := 151116039062499774366795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 31 (v := 152296630683217185670219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 148 (v := 153477222303934596973643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 180 (v := 154657813924652008277067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 157 (v := 155838405545369419580491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 9 (v := 157018997166086830883915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 18 (v := 158199588786804242187339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 157 (v := 159380180407521653490763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 83 (v := 160560772028239064794187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 102 (v := 161741363648956476097611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 53 (v := 162921955269673887401035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 183 (v := 164102546890391298704459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 65 (v := 165283138511108710007883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 7 (v := 166463730131826121311307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 80 (v := 167644321752543532614731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 10 (v := 168824913373260943918155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 60 (v := 170005504993978355221579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 86 (v := 172366688235413177828427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 1 (v := 174727871476848000435275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 77 (v := 177089054718282823042123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 33 (v := 179450237959717645648971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 114 (v := 181811421201152468255819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 121 (v := 184172604442587290862667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 111 (v := 186533787684022113469515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 10 (v := 188894970925456936076363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 94 (v := 190075562546174347379787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 175 (v := 191256154166891758683211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 57 (v := 192436745787609169986635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 103 (v := 193617337408326581290059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 10 (v := 194797929029043992593483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 63 (v := 195978520649761403896907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 185 (v := 197159112270478815200331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 29 (v := 198339703891196226503755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 137 (v := 199520295511913637807179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 173 (v := 200700887132631049110603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 129 (v := 203062070374065871717451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 165 (v := 226673902788414097785931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 29 (v := 229035086029848920392779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 25 (v := 231396269271283742999627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 20 (v := 233757452512718565606475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 133 (v := 245563368719892678640715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 21 (v := 247924551961327501247563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 67 (v := 250285735202762323854411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 47 (v := 252646918444197146461259) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (520, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (664, [(11, 12)]), (680, [(11, 12)]), (696, [(11, 12)]), (752, [(0, 12), (1, 4), (2, 9), (3, 7), (4, 5), (5, 6), (6, 10), (7, 8), (8, 12), (11, 12)]), (2736, [(0, 12), (1, 4), (2, 9), (3, 7), (4, 5), (5, 11), (6, 10), (7, 8), (8, 12), (10, 11), (11, 12)]), (2768, [(0, 12), (1, 6), (2, 7), (3, 9), (4, 11), (5, 11), (6, 7), (8, 9), (9, 10), (10, 12)]), (2784, [(0, 12), (1, 6), (2, 7), (3, 9), (4, 11), (6, 7), (8, 9), (9, 10), (10, 12)])]
theorem walked : RowMask.check 311610671127528523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 311610671127528523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 311610671127528523 keys moves eq walked)
end FjordLeaf0x1
namespace FjordLeaf0x2
def keys : List Nat := [599841047279240267, 1181191461764690543691, 2361783082482101847115, 4722966323916924453963, 7084149565351747060811, 9445332806786569667659, 11806516048221392274507, 14167699289656214881355, 16528882531091037488203, 18890065772525860095051, 21251249013960682701899, 23612432255395505308747, 25973615496830327915595, 28334798738265150522443, 30695981979699973129291, 33057165221134795736139, 35418348462569618342987, 37779531704004440949835, 40140714945439263556683, 42501898186874086163531, 44863081428308908770379, 47224264669743731377227, 49585447911178553984075, 51946631152613376590923, 54307814394048199197771, 75558463566961602659403, 77919646808396425266251, 80280830049831247873099, 82642013291266070479947, 94447929498440183514187, 96809112739875006121035, 99170295981309828727883, 101531479222744651334731, 151116327292875926078539, 153477510534310748685387, 155838693775745571292235, 158199877017180393899083, 160561060258615216505931, 162922243500050039112779, 165283426741484861719627, 167644609982919684326475, 170005793224354506933323, 172366976465789329540171, 174728159707224152147019, 177089342948658974753867, 179450526190093797360715, 181811709431528619967563, 184172892672963442574411, 186534075914398265181259, 188895259155833087788107, 191256442397267910394955, 193617625638702733001803, 195978808880137555608651, 198339992121572378215499, 200701175363007200822347, 203062358604442023429195, 226674191018790249497675, 229035374260225072104523, 231396557501659894711371, 233757740743094717318219, 245563656950268830352459, 247924840191703652959307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 152 (v := 599841047279240267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 112 (v := 1181191461764690543691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 149 (v := 2361783082482101847115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 36 (v := 4722966323916924453963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 39 (v := 7084149565351747060811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 154 (v := 9445332806786569667659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 38 (v := 11806516048221392274507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 40 (v := 14167699289656214881355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 176 (v := 16528882531091037488203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 166 (v := 18890065772525860095051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 98 (v := 21251249013960682701899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 106 (v := 23612432255395505308747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 168 (v := 25973615496830327915595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 35 (v := 28334798738265150522443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 122 (v := 30695981979699973129291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 85 (v := 33057165221134795736139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 72 (v := 35418348462569618342987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 50 (v := 37779531704004440949835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 82 (v := 40140714945439263556683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 77 (v := 42501898186874086163531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 154 (v := 44863081428308908770379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 153 (v := 47224264669743731377227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 173 (v := 49585447911178553984075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 145 (v := 51946631152613376590923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 165 (v := 54307814394048199197771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 103 (v := 75558463566961602659403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 102 (v := 77919646808396425266251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 137 (v := 80280830049831247873099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 183 (v := 82642013291266070479947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 60 (v := 94447929498440183514187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 181 (v := 96809112739875006121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 54 (v := 99170295981309828727883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 23 (v := 101531479222744651334731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 89 (v := 151116327292875926078539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 6 (v := 153477510534310748685387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 11 (v := 155838693775745571292235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 54 (v := 158199877017180393899083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 124 (v := 160561060258615216505931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 83 (v := 162922243500050039112779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 92 (v := 165283426741484861719627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 98 (v := 167644609982919684326475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 97 (v := 170005793224354506933323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 113 (v := 172366976465789329540171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 31 (v := 174728159707224152147019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 96 (v := 177089342948658974753867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 67 (v := 179450526190093797360715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 134 (v := 181811709431528619967563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 138 (v := 184172892672963442574411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 118 (v := 186534075914398265181259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 53 (v := 188895259155833087788107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 5 (v := 191256442397267910394955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 140 (v := 193617625638702733001803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 82 (v := 195978808880137555608651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 57 (v := 198339992121572378215499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 189 (v := 200701175363007200822347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 141 (v := 203062358604442023429195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 18 (v := 226674191018790249497675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 47 (v := 229035374260225072104523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 66 (v := 231396557501659894711371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 35 (v := 233757740743094717318219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 156 (v := 245563656950268830352459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 29 (v := 247924840191703652959307) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (528, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (656, [(11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (752, [(11, 12)]), (2784, [(0, 12), (1, 7), (2, 6), (3, 9), (4, 5), (5, 11), (8, 10), (9, 12), (10, 12)]), (3392, [(0, 10), (1, 4), (2, 12), (3, 9), (4, 9), (5, 7), (6, 8), (7, 11), (8, 10), (9, 10), (11, 12)]), (3424, [(0, 10), (1, 4), (2, 12), (3, 9), (4, 9), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11)])]
theorem walked : RowMask.check 599841047279240267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 599841047279240267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 599841047279240267 keys moves eq walked)
end FjordLeaf0x2
