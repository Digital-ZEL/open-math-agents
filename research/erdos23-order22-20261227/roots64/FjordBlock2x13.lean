import Batch002
import Batch012
import Batch014
import Batch018
import Batch019
import Batch020
import Batch025
import Batch026
import Batch030
import Batch036
import Batch037
import Batch039
import Batch040
import Batch041
import Batch044
import Batch045
import Batch048
import Batch055
import Batch057
import Batch058
import Batch061
import Batch063
import Batch064
import Batch066
import Batch068
import Batch070
import Batch095
import Batch100
import Batch102
import Batch104
import Batch105
import Batch106
import Batch107
import Batch108
import Batch109
import Batch111
import Batch119
import Batch121
import Batch122
import Batch125
import Batch127
import Batch131
import Batch133
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch164
import Batch172
import Batch178
import Batch183
import Batch187
import Batch190
import Batch193
import Batch194
import Batch206
import Batch208
import Batch209
import Batch210
import Batch211
import Batch212
import Batch218
import Batch221
import Batch223
import Batch226
import Batch228
import Batch230
import Batch231
import Batch239
import Batch240
import Batch241
import Batch242
import Batch244
import Batch254
import Batch255
import Batch258
import Batch259
import Batch276
import Batch278
import Batch282
import Batch287
import Batch288
import Batch289
import Batch294
import Batch296
import Batch300
import Batch301
import Batch303
import Batch308
import Batch314
import Batch315
import Batch320
import Batch321
import Batch322
import Batch323
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x12
def keys : List Nat := [3027898208836682827, 593323708567542334539, 1183619518926247986251, 1773915329284953637963, 2364211139643659289675, 2954506950002364941387, 3544802760361070593099, 4725394381078481896523, 5315690191437187548235, 5905986001795893199947, 6496281812154598851659, 7086577622513304503371, 7676873432872010155083, 8267169243230715806795, 9447760863948127110219, 10628352484665538413643, 11808944105382949717067, 12989535726100361020491, 14170127346817772323915, 15350718967535183627339, 16531310588252594930763, 17711902208970006234187, 28337226795426707965003, 29517818416144119268427, 30698410036861530571851, 31879001657578941875275, 33059593278296353178699, 34240184899013764482123, 35420776519731175785547, 36601368140448587088971, 37781959761165998392395, 38372255571524704044107, 40143143002600820999243, 40733438812959526650955, 42504326244035643606091, 43094622054394349257803, 44865509485470466212939, 47226692726905288819787, 49587875968340111426635, 51949059209774934033483, 54310242451209756640331, 66116158658383869674571, 68477341899818692281419, 70838525141253514888267, 73199708382688337495115, 75560891624123160101963, 76741483244840571405387, 80283258106992805315659, 81463849727710216619083, 85005624589862450529355, 86186216210579861832779, 89727991072732095743051, 90908582693449507046475, 103895090521341031384139, 105075682142058442687563, 108617457004210676597835, 109798048624928087901259, 113339823487080321811531, 118062189969949967025227, 122784556452819612238923, 127506922935689257452619, 141674022384298193093707, 146396388867167838307403, 151118755350037483521099, 151709051160396189172811, 153479938591472306127947, 154070234401831011779659, 160563488315776773948491, 162924671557211596555339, 179452954247255354803275, 181814137488690177410123, 188897687212994645230667, 189487983023353350882379, 191258870454429467837515, 191849166264788173489227, 198342420178733935658059, 200703603420168758264907, 217231886110212516512843, 219593069351647339119691, 226676619075951806940235, 236121352041691097367627, 255010817973169678222411, 264455550938908968649803, 273900283904648259077195, 292789749836126839931979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 55 (v := 3027898208836682827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 40 (v := 593323708567542334539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 89 (v := 1183619518926247986251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 36 (v := 1773915329284953637963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 167 (v := 2364211139643659289675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 109 (v := 2954506950002364941387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 134 (v := 3544802760361070593099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 105 (v := 4725394381078481896523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 83 (v := 5315690191437187548235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 121 (v := 5905986001795893199947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 144 (v := 6496281812154598851659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 189 (v := 7086577622513304503371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 115 (v := 7676873432872010155083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 46 (v := 8267169243230715806795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 11 (v := 9447760863948127110219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 18 (v := 10628352484665538413643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 176 (v := 11808944105382949717067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 174 (v := 12989535726100361020491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 177 (v := 14170127346817772323915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 174 (v := 15350718967535183627339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 73 (v := 16531310588252594930763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 24 (v := 17711902208970006234187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 45 (v := 28337226795426707965003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 61 (v := 29517818416144119268427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 30 (v := 30698410036861530571851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 125 (v := 31879001657578941875275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 183 (v := 33059593278296353178699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 142 (v := 34240184899013764482123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 135 (v := 35420776519731175785547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 126 (v := 36601368140448587088971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 89 (v := 37781959761165998392395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 9 (v := 38372255571524704044107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 183 (v := 40143143002600820999243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 52 (v := 40733438812959526650955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 53 (v := 42504326244035643606091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 124 (v := 43094622054394349257803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 46 (v := 44865509485470466212939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 131 (v := 47226692726905288819787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 66 (v := 49587875968340111426635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 29 (v := 51949059209774934033483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 19 (v := 54310242451209756640331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 56 (v := 66116158658383869674571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 168 (v := 68477341899818692281419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 57 (v := 70838525141253514888267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 130 (v := 73199708382688337495115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 144 (v := 75560891624123160101963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 38 (v := 76741483244840571405387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 121 (v := 80283258106992805315659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 124 (v := 81463849727710216619083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 56 (v := 85005624589862450529355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 156 (v := 86186216210579861832779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 23 (v := 89727991072732095743051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 91 (v := 90908582693449507046475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 12 (v := 103895090521341031384139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 72 (v := 105075682142058442687563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 117 (v := 108617457004210676597835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 127 (v := 109798048624928087901259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 170 (v := 113339823487080321811531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 28 (v := 118062189969949967025227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 32 (v := 122784556452819612238923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 134 (v := 127506922935689257452619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 117 (v := 141674022384298193093707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 3 (v := 146396388867167838307403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 178 (v := 151118755350037483521099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 164 (v := 151709051160396189172811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 86 (v := 153479938591472306127947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 139 (v := 154070234401831011779659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 166 (v := 160563488315776773948491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 152 (v := 162924671557211596555339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 71 (v := 179452954247255354803275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 181 (v := 181814137488690177410123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 85 (v := 188897687212994645230667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 77 (v := 189487983023353350882379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 53 (v := 191258870454429467837515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 49 (v := 191849166264788173489227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 30 (v := 198342420178733935658059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 39 (v := 200703603420168758264907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 112 (v := 217231886110212516512843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 30 (v := 219593069351647339119691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 56 (v := 226676619075951806940235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 59 (v := 236121352041691097367627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 169 (v := 255010817973169678222411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 183 (v := 264455550938908968649803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 121 (v := 273900283904648259077195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 22 (v := 292789749836126839931979) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (92, [(11, 12)]), (100, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (616, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1108, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3027898208836682827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3027898208836682827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3027898208836682827 keys moves eq walked)
end FjordLeaf2x12
namespace FjordLeaf2x13
def keys : List Nat := [3604358961140106315, 593900169319845758027, 1184195979678551409739, 1774491790037257061451, 2364787600395962713163, 3545379221113374016587, 4725970841830785320011, 5316266652189490971723, 5906562462548196623435, 6496858272906902275147, 7087154083265607926859, 8267745703983019230283, 9448337324700430533707, 10628928945417841837131, 11809520566135253140555, 12990112186852664443979, 14170703807570075747403, 15351295428287487050827, 16531887049004898354251, 17712478669722309657675, 28337803256179011388491, 29518394876896422691915, 30698986497613833995339, 31879578118331245298763, 33060169739048656602187, 34240761359766067905611, 35421352980483479209035, 36601944601200890512459, 37782536221918301815883, 38372832032277007467595, 40143719463353124422731, 42504902704787947029579, 43095198515146652681291, 44866085946222769636427, 47227269187657592243275, 49588452429092414850123, 51949635670527237456971, 54310818911962060063819, 66116735119136173098059, 68477918360570995704907, 70839101602005818311755, 73200284843440640918603, 75561468084875463525451, 76742059705592874828875, 80283834567745108739147, 81464426188462520042571, 85006201050614753952843, 86186792671332165256267, 89728567533484399166539, 90909159154201810469963, 103895666982093334807627, 105076258602810746111051, 108618033464962980021323, 109798625085680391324747, 113340399947832625235019, 118062766430702270448715, 122785132913571915662411, 127507499396441560876107, 141674598845050496517195, 146396965327920141730891, 151119331810789786944587, 151709627621148492596299, 152299923431507198248011, 152890219241865903899723, 160564064776529077371979, 161744656397246488675403, 179453530708007658226763, 180634122328725069530187, 188898263673746948654155, 189488559484105654305867, 198342996639486239081547, 217232462570964819936331, 226677195536704110363723, 227857787157421521667147, 236121928502443400791115, 237302520123160812094539, 255011394433921981645899, 256191986054639392949323, 264456127399661272073291, 273900860365400562500683, 292790326296879143355467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 114 (v := 3604358961140106315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 49 (v := 593900169319845758027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 98 (v := 1184195979678551409739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 42 (v := 1774491790037257061451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 33 (v := 2364787600395962713163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 143 (v := 3545379221113374016587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 147 (v := 4725970841830785320011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 90 (v := 5316266652189490971723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 128 (v := 5906562462548196623435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 149 (v := 6496858272906902275147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 47 (v := 7087154083265607926859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 55 (v := 8267745703983019230283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 64 (v := 9448337324700430533707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 24 (v := 10628928945417841837131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 34 (v := 11809520566135253140555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 180 (v := 12990112186852664443979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 5 (v := 14170703807570075747403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 178 (v := 15351295428287487050827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 84 (v := 16531887049004898354251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 30 (v := 17712478669722309657675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 90 (v := 28337803256179011388491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 67 (v := 29518394876896422691915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 62 (v := 30698986497613833995339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 131 (v := 31879578118331245298763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 4 (v := 33060169739048656602187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 146 (v := 34240761359766067905611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 144 (v := 35421352980483479209035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 132 (v := 36601944601200890512459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 132 (v := 37782536221918301815883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 16 (v := 38372832032277007467595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 21 (v := 40143719463353124422731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 86 (v := 42504902704787947029579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 129 (v := 43095198515146652681291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 53 (v := 44866085946222769636427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 167 (v := 47227269187657592243275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 90 (v := 49588452429092414850123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 43 (v := 51949635670527237456971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 27 (v := 54310818911962060063819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 76 (v := 66116735119136173098059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 183 (v := 68477918360570995704907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 68 (v := 70839101602005818311755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 138 (v := 73200284843440640918603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 0 (v := 75561468084875463525451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 42 (v := 76742059705592874828875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 158 (v := 80283834567745108739147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 128 (v := 81464426188462520042571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 83 (v := 85006201050614753952843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 158 (v := 86186792671332165256267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 36 (v := 89728567533484399166539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 93 (v := 90909159154201810469963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 33 (v := 103895666982093334807627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 74 (v := 105076258602810746111051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 128 (v := 108618033464962980021323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 129 (v := 109798625085680391324747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 7 (v := 113340399947832625235019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 45 (v := 118062766430702270448715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 47 (v := 122785132913571915662411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 141 (v := 127507499396441560876107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 130 (v := 141674598845050496517195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 11 (v := 146396965327920141730891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 40 (v := 151119331810789786944587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 166 (v := 151709627621148492596299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 89 (v := 152299923431507198248011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 105 (v := 152890219241865903899723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 24 (v := 160564064776529077371979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 135 (v := 161744656397246488675403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 114 (v := 179453530708007658226763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 53 (v := 180634122328725069530187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 125 (v := 188898263673746948654155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 78 (v := 189488559484105654305867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 64 (v := 198342996639486239081547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 130 (v := 217232462570964819936331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 104 (v := 226677195536704110363723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 149 (v := 227857787157421521667147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 86 (v := 236121928502443400791115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 100 (v := 237302520123160812094539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 190 (v := 255011394433921981645899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 90 (v := 256191986054639392949323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 20 (v := 264456127399661272073291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 136 (v := 273900860365400562500683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 35 (v := 292790326296879143355467) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (40, [(2, 3), (4, 5), (9, 10), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(2, 3), (4, 5), (9, 10), (11, 12)]), (616, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1108, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3344, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3604358961140106315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3604358961140106315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3604358961140106315 keys moves eq walked)
end FjordLeaf2x13
