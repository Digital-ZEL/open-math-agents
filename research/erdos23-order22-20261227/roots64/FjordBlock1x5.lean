import Batch001
import Batch012
import Batch013
import Batch014
import Batch018
import Batch026
import Batch028
import Batch029
import Batch030
import Batch036
import Batch037
import Batch039
import Batch045
import Batch047
import Batch054
import Batch061
import Batch063
import Batch066
import Batch070
import Batch094
import Batch100
import Batch104
import Batch105
import Batch107
import Batch109
import Batch110
import Batch118
import Batch126
import Batch127
import Batch131
import Batch136
import Batch144
import Batch145
import Batch156
import Batch160
import Batch171
import Batch172
import Batch174
import Batch183
import Batch184
import Batch190
import Batch194
import Batch208
import Batch210
import Batch211
import Batch216
import Batch217
import Batch218
import Batch220
import Batch221
import Batch223
import Batch226
import Batch227
import Batch230
import Batch246
import Batch254
import Batch261
import Batch262
import Batch275
import Batch279
import Batch280
import Batch281
import Batch290
import Batch293
import Batch296
import Batch300
import Batch301
import Batch322
import Batch325
import Batch326
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x4
def keys : List Nat := [1730720778665624651, 1182322341496076928075, 3543505582930899534923, 4724097203648310838347, 5904688824365722141771, 9446463686517956052043, 10627055307235367355467, 14168830169387601265739, 15349421790105012569163, 28335929617996536906827, 29516521238713948210251, 33058296100866182120523, 34238887721583593423947, 37780662583735827334219, 42503029066605472547915, 47225395549475117761611, 51947762032344762975307, 66114861480953698616395, 70837227963823343830091, 76740186067410400347211, 81462552550280045560907, 86184919033149690774603, 90907285516019335988299, 105074384964628271629387, 109796751447497916843083, 113338526309650150753355, 118060892792519795967051, 122783259275389441180747, 127505625758259086394443, 141672725206868022035531, 146395091689737667249227, 151117458172607312462923, 155839824655476957676619, 160562191138346602890315, 165284557621216248104011, 179451657069825183745099, 184174023552694828958795, 188896390035564474172491, 193618756518434119386187, 198341123001303764599883, 203063489484173409813579, 217230588932782345454667, 221952955415651990668363, 264454253761478797591627, 269176620244348442805323, 273898986727218088019019, 278621353210087733232715, 292788452658696668873803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 88 (v := 1730720778665624651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 181 (v := 1182322341496076928075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 83 (v := 3543505582930899534923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 153 (v := 4724097203648310838347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 29 (v := 5904688824365722141771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 65 (v := 9446463686517956052043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 157 (v := 10627055307235367355467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 120 (v := 14168830169387601265739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 148 (v := 15349421790105012569163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 126 (v := 28335929617996536906827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 24 (v := 29516521238713948210251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 142 (v := 33058296100866182120523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 122 (v := 34238887721583593423947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 150 (v := 37780662583735827334219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 162 (v := 42503029066605472547915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 38 (v := 47225395549475117761611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 185 (v := 51947762032344762975307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 8 (v := 66114861480953698616395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 24 (v := 70837227963823343830091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 165 (v := 76740186067410400347211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 92 (v := 81462552550280045560907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 140 (v := 86184919033149690774603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 84 (v := 90907285516019335988299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 61 (v := 105074384964628271629387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 121 (v := 109796751447497916843083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 80 (v := 113338526309650150753355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 171 (v := 118060892792519795967051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 185 (v := 122783259275389441180747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 116 (v := 127505625758259086394443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 88 (v := 141672725206868022035531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 172 (v := 146395091689737667249227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 23 (v := 151117458172607312462923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 127 (v := 155839824655476957676619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 33 (v := 160562191138346602890315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 169 (v := 165284557621216248104011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 156 (v := 179451657069825183745099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 191 (v := 184174023552694828958795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 153 (v := 188896390035564474172491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 33 (v := 193618756518434119386187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 134 (v := 198341123001303764599883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 178 (v := 203063489484173409813579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 67 (v := 217230588932782345454667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 91 (v := 221952955415651990668363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 97 (v := 264454253761478797591627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 98 (v := 269176620244348442805323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 83 (v := 273898986727218088019019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 26 (v := 278621353210087733232715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 185 (v := 292788452658696668873803) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (112, [(11, 12)]), (160, [(4, 5), (9, 10)]), (176, [(11, 12)]), (224, [(4, 5), (9, 10)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(4, 5), (9, 10)]), (432, [(11, 12)]), (480, [(4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3264, [(4, 5), (9, 10)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3456, [(4, 5), (9, 10)]), (3520, [(4, 5), (9, 10)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 1730720778665624651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1730720778665624651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1730720778665624651 keys moves eq walked)
end FjordLeaf1x4
namespace FjordLeaf1x5
def keys : List Nat := [2018951154817336395, 592314761513522988107, 1182610571872228639819, 1772906382230934291531, 3543793813307051246667, 4134089623665756898379, 4724385434024462550091, 5314681244383168201803, 5904977054741873853515, 6495272865100579505227, 8266160296176696460363, 9446751916894107763787, 10627343537611519067211, 12988526779046341674059, 14169118399763752977483, 15349710020481164280907, 17710893261915986887755, 28336217848372688618571, 29516809469090099921995, 31877992710524922528843, 33058584331242333832267, 34239175951959745135691, 36600359193394567742539, 37780950814111979045963, 38371246624470684697675, 42503317296981624259659, 43093613107340329911371, 47225683779851269473355, 51948050262720914687051, 66115149711329850328139, 70837516194199495541835, 76740474297786552058955, 77330770108145257710667, 81462840780656197272651, 82053136591014902924363, 86185207263525842486347, 90907573746395487700043, 105074673195004423341131, 109797039677874068554827, 113338814540026302465099, 113929110350385008116811, 118061181022895947678795, 118651476833254653330507, 122783547505765592892491, 127505913988635238106187, 141673013437244173747275, 146395379920113818960971, 151117746402983464174667, 155840112885853109388363, 160562479368722754602059, 165284845851592399815755, 179451945300201335456843, 184174311783070980670539, 188896678265940625884235, 193619044748810271097931, 198341411231679916311627, 203063777714549561525323, 217230877163158497166411, 221953243646028142380107, 264454541991854949303371, 269176908474724594517067, 273899274957594239730763, 278621641440463884944459, 292788740889072820585547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 136 (v := 2018951154817336395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 24 (v := 592314761513522988107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 31 (v := 1182610571872228639819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 32 (v := 1772906382230934291531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 119 (v := 3543793813307051246667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 131 (v := 4134089623665756898379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 7 (v := 4724385434024462550091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 68 (v := 5314681244383168201803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 66 (v := 5904977054741873853515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 140 (v := 6495272865100579505227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 33 (v := 8266160296176696460363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 103 (v := 9446751916894107763787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 176 (v := 10627343537611519067211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 163 (v := 12988526779046341674059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 150 (v := 14169118399763752977483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 164 (v := 15349710020481164280907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 15 (v := 17710893261915986887755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 159 (v := 28336217848372688618571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 39 (v := 29516809469090099921995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 115 (v := 31877992710524922528843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 161 (v := 33058584331242333832267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 132 (v := 34239175951959745135691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 117 (v := 36600359193394567742539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 191 (v := 37780950814111979045963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 188 (v := 38371246624470684697675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 8 (v := 42503317296981624259659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 118 (v := 43093613107340329911371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 66 (v := 47225683779851269473355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 8 (v := 51948050262720914687051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 22 (v := 66115149711329850328139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 36 (v := 70837516194199495541835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 3 (v := 76740474297786552058955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 68 (v := 77330770108145257710667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 119 (v := 81462840780656197272651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 156 (v := 82053136591014902924363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 147 (v := 86185207263525842486347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 88 (v := 90907573746395487700043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 65 (v := 105074673195004423341131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 124 (v := 109797039677874068554827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 107 (v := 113338814540026302465099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 69 (v := 113929110350385008116811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 3 (v := 118061181022895947678795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 66 (v := 118651476833254653330507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 4 (v := 122783547505765592892491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 122 (v := 127505913988635238106187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 96 (v := 141673013437244173747275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 180 (v := 146395379920113818960971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 69 (v := 151117746402983464174667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 171 (v := 155840112885853109388363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 69 (v := 160562479368722754602059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 4 (v := 165284845851592399815755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 187 (v := 179451945300201335456843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 16 (v := 184174311783070980670539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 189 (v := 188896678265940625884235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 66 (v := 193619044748810271097931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 159 (v := 198341411231679916311627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 191 (v := 203063777714549561525323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 80 (v := 217230877163158497166411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 101 (v := 221953243646028142380107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 121 (v := 264454541991854949303371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 119 (v := 269176908474724594517067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 93 (v := 273899274957594239730763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 32 (v := 278621641440463884944459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 1 (v := 292788740889072820585547) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (40, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (104, [(4, 5), (9, 10)]), (120, [(11, 12)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (544, [(4, 5), (9, 10)]), (552, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (616, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1096, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3264, [(4, 5), (9, 10)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3456, [(4, 5), (9, 10)]), (3520, [(4, 5), (9, 10)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 2018951154817336395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2018951154817336395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2018951154817336395 keys moves eq walked)
end FjordLeaf1x5
