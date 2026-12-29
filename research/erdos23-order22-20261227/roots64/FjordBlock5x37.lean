import Batch007
import Batch012
import Batch016
import Batch023
import Batch025
import Batch027
import Batch028
import Batch033
import Batch036
import Batch038
import Batch043
import Batch046
import Batch051
import Batch060
import Batch065
import Batch069
import Batch075
import Batch080
import Batch084
import Batch086
import Batch088
import Batch091
import Batch093
import Batch097
import Batch103
import Batch106
import Batch109
import Batch115
import Batch119
import Batch120
import Batch123
import Batch124
import Batch125
import Batch129
import Batch131
import Batch132
import Batch134
import Batch135
import Batch139
import Batch143
import Batch145
import Batch146
import Batch147
import Batch149
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch157
import Batch159
import Batch160
import Batch161
import Batch167
import Batch181
import Batch188
import Batch193
import Batch197
import Batch203
import Batch206
import Batch207
import Batch210
import Batch235
import Batch241
import Batch248
import Batch250
import Batch256
import Batch262
import Batch267
import Batch270
import Batch273
import Batch274
import Batch277
import Batch280
import Batch307
import Batch312
import Batch315
import Batch316
import Batch318
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x35
def keys : List Nat := [19619650717800760395, 2380802892152623367243, 4741986133587445974091, 9464352616457091187787, 14186719099326736401483, 18909085582196381615179, 23631452065066026828875, 28353818547935672042571, 33076185030805317256267, 37798551513674962469963, 40159734755109785076811, 42520917996544607683659, 47243284479414252897355, 51965650962283898111051, 56688017445153543324747, 61410383928023188538443, 66132750410892833752139, 70855116893762478965835, 75577483376632124179531, 80299849859501769393227, 85022216342371414606923, 89744582825241059820619, 94466949308110705034315, 99189315790980350248011, 103911682273849995461707, 108634048756719640675403, 151135347102546447598667, 155857713585416092812363, 160580080068285738026059, 165302446551155383239755, 170024813034025028453451, 174747179516894673667147, 179469545999764318880843, 184191912482633964094539, 226693210828460771017803, 231415577311330416231499, 236137943794200061445195, 240860310277069706658891, 245582676759939351872587, 250305043242808997086283, 255027409725678642299979, 259749776208548287513675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 26 (v := 19619650717800760395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 7 (v := 2380802892152623367243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 83 (v := 4741986133587445974091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 26 (v := 9464352616457091187787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 60 (v := 14186719099326736401483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 35 (v := 18909085582196381615179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 172 (v := 23631452065066026828875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 82 (v := 28353818547935672042571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 137 (v := 33076185030805317256267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 111 (v := 37798551513674962469963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 176 (v := 40159734755109785076811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 142 (v := 42520917996544607683659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 2 (v := 47243284479414252897355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 182 (v := 51965650962283898111051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 103 (v := 56688017445153543324747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 188 (v := 61410383928023188538443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 46 (v := 66132750410892833752139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 156 (v := 70855116893762478965835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 139 (v := 75577483376632124179531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 9 (v := 80299849859501769393227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 137 (v := 85022216342371414606923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 141 (v := 89744582825241059820619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 156 (v := 94466949308110705034315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 127 (v := 99189315790980350248011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 190 (v := 103911682273849995461707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 12 (v := 108634048756719640675403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 96 (v := 151135347102546447598667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 122 (v := 155857713585416092812363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 110 (v := 160580080068285738026059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 94 (v := 165302446551155383239755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 93 (v := 170024813034025028453451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 66 (v := 174747179516894673667147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 1 (v := 179469545999764318880843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 39 (v := 184191912482633964094539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 21 (v := 226693210828460771017803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 66 (v := 231415577311330416231499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 4 (v := 236137943794200061445195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 70 (v := 240860310277069706658891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 76 (v := 245582676759939351872587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 0 (v := 250305043242808997086283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 34 (v := 255027409725678642299979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 169 (v := 259749776208548287513675) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 19619650717800760395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19619650717800760395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19619650717800760395 keys moves eq walked)
end FjordLeaf5x35
namespace FjordLeaf5x36
def keys : List Nat := [19907881093952472139, 610203691452658123851, 1200499501811363775563, 2381091122528775078987, 2971386932887480730699, 3561682743246186382411, 4742274363963597685835, 5332570174322303337547, 5922865984681008989259, 7103457605398420292683, 8284049226115831596107, 9464640846833242899531, 11825824088268065506379, 14187007329702888113227, 16548190571137710720075, 18909373812572533326923, 20089965433289944630347, 21270557054007355933771, 22451148674724767237195, 23631740295442178540619, 24812331916159589844043, 25992923536877001147467, 27173515157594412450891, 28354106778311823754315, 30715290019746646361163, 33076473261181468968011, 35437656502616291574859, 37798839744051114181707, 38389135554409819833419, 38979431364768525485131, 40160022985485936788555, 40750318795844642440267, 41340614606203348091979, 42521206226920759395403, 43111502037279465047115, 43701797847638170698827, 44882389468355582002251, 46062981089072993305675, 47243572709790404609099, 49604755951225227215947, 51965939192660049822795, 54327122434094872429643, 56688305675529695036491, 57868897296247106339915, 59049488916964517643339, 60230080537681928946763, 61410672158399340250187, 62591263779116751553611, 63771855399834162857035, 64952447020551574160459, 66133038641268985463883, 68494221882703808070731, 70855405124138630677579, 73216588365573453284427, 75577771607008275891275, 80300138089877921104971, 85022504572747566318667, 89744871055617211532363, 94467237538486856746059, 99189604021356501959755, 103911970504226147173451, 108634336987095792387147, 151135635332922599310411, 152316226953640010613835, 155858001815792244524107, 157038593436509655827531, 160580368298661889737803, 165302734781531534951499, 170025101264401180165195, 171205692885118591468619, 174747467747270825378891, 175928059367988236682315, 179469834230140470592587, 184192200713010115806283, 226693499058836922729547, 231415865541706567943243, 236138232024576213156939, 240860598507445858370635, 245582964990315503584331, 250305331473185148798027, 255027697956054794011723, 259750064438924439225419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 41 (v := 19907881093952472139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 134 (v := 610203691452658123851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 113 (v := 1200499501811363775563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 22 (v := 2381091122528775078987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 150 (v := 2971386932887480730699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 187 (v := 3561682743246186382411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 97 (v := 4742274363963597685835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 110 (v := 5332570174322303337547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 160 (v := 5922865984681008989259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 4 (v := 7103457605398420292683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 1 (v := 8284049226115831596107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 39 (v := 9464640846833242899531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 6 (v := 11825824088268065506379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 70 (v := 14187007329702888113227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 51 (v := 16548190571137710720075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 46 (v := 18909373812572533326923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 80 (v := 20089965433289944630347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 0 (v := 21270557054007355933771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 9 (v := 22451148674724767237195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 180 (v := 23631740295442178540619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 55 (v := 24812331916159589844043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 3 (v := 25992923536877001147467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 143 (v := 27173515157594412450891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 95 (v := 28354106778311823754315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 88 (v := 30715290019746646361163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 145 (v := 33076473261181468968011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 38 (v := 35437656502616291574859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 124 (v := 37798839744051114181707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 91 (v := 38389135554409819833419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 135 (v := 38979431364768525485131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 188 (v := 40160022985485936788555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 75 (v := 40750318795844642440267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 166 (v := 41340614606203348091979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 154 (v := 42521206226920759395403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 144 (v := 43111502037279465047115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 66 (v := 43701797847638170698827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 65 (v := 44882389468355582002251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 81 (v := 46062981089072993305675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 13 (v := 47243572709790404609099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 100 (v := 49604755951225227215947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 189 (v := 51965939192660049822795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 106 (v := 54327122434094872429643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 108 (v := 56688305675529695036491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 74 (v := 57868897296247106339915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 90 (v := 59049488916964517643339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 0 (v := 60230080537681928946763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 191 (v := 61410672158399340250187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 173 (v := 62591263779116751553611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 93 (v := 63771855399834162857035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 134 (v := 64952447020551574160459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 54 (v := 66133038641268985463883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 76 (v := 68494221882703808070731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 161 (v := 70855405124138630677579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 187 (v := 73216588365573453284427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 153 (v := 75577771607008275891275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 21 (v := 80300138089877921104971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 144 (v := 85022504572747566318667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 146 (v := 89744871055617211532363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 165 (v := 94467237538486856746059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 134 (v := 99189604021356501959755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 5 (v := 103911970504226147173451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 17 (v := 108634336987095792387147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 111 (v := 151135635332922599310411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 26 (v := 152316226953640010613835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 136 (v := 155858001815792244524107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 134 (v := 157038593436509655827531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 123 (v := 160580368298661889737803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 104 (v := 165302734781531534951499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 104 (v := 170025101264401180165195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 32 (v := 171205692885118591468619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 74 (v := 174747467747270825378891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 43 (v := 175928059367988236682315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 14 (v := 179469834230140470592587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 47 (v := 184192200713010115806283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 35 (v := 226693499058836922729547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 78 (v := 231415865541706567943243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 11 (v := 236138232024576213156939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 75 (v := 240860598507445858370635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 84 (v := 245582964990315503584331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 5 (v := 250305331473185148798027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 41 (v := 255027697956054794011723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 174 (v := 259750064438924439225419) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (536, [(11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (632, [(11, 12)])]
theorem walked : RowMask.check 19907881093952472139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19907881093952472139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19907881093952472139 keys moves eq walked)
end FjordLeaf5x36
namespace FjordLeaf5x37
def keys : List Nat := [20196111470104183883, 1200787732187515487307, 2381379352904926790731, 3561970973622338094155, 4742562594339749397579, 5923154215057160701003, 7103745835774572004427, 9464929077209394611275, 11826112318644217218123, 14187295560079039824971, 16548478801513862431819, 18909662042948685038667, 20090253663666096342091, 21270845284383507645515, 23632028525818330252363, 24812620146535741555787, 25993211767253152859211, 28354395008687975466059, 30715578250122798072907, 33076761491557620679755, 35437944732992443286603, 37799127974427265893451, 38979719595144677196875, 40160311215862088500299, 41340902836579499803723, 42521494457296911107147, 43702086078014322410571, 44882677698731733713995, 47243860940166556320843, 49605044181601378927691, 51966227423036201534539, 54327410664471024141387, 56688593905905846748235, 57869185526623258051659, 59049777147340669355083, 61410960388775491961931, 62591552009492903265355, 63772143630210314568779, 66133326871645137175627, 68494510113079959782475, 70855693354514782389323, 73216876595949604996171, 75578059837384427603019, 80300426320254072816715, 85022792803123718030411, 89745159285993363244107, 94467525768863008457803, 99189892251732653671499, 103912258734602298885195, 108634625217471944098891, 151135923563298751022155, 155858290046168396235851, 160580656529038041449547, 165303023011907686663243, 170025389494777331876939, 174747755977646977090635, 179470122460516622304331, 184192488943386267518027, 226693787289213074441291, 231416153772082719654987, 236138520254952364868683, 240860886737822010082379, 245583253220691655296075, 250305619703561300509771, 255027986186430945723467, 259750352669300590937163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 50 (v := 20196111470104183883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 122 (v := 1200787732187515487307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 30 (v := 2381379352904926790731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 4 (v := 3561970973622338094155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 105 (v := 4742562594339749397579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 167 (v := 5923154215057160701003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 11 (v := 7103745835774572004427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 47 (v := 9464929077209394611275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 13 (v := 11826112318644217218123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 75 (v := 14187295560079039824971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 55 (v := 16548478801513862431819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 54 (v := 18909662042948685038667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 86 (v := 20090253663666096342091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 6 (v := 21270845284383507645515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 185 (v := 23632028525818330252363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 59 (v := 24812620146535741555787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 6 (v := 25993211767253152859211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 103 (v := 28354395008687975466059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 93 (v := 30715578250122798072907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 148 (v := 33076761491557620679755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 40 (v := 35437944732992443286603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 131 (v := 37799127974427265893451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 142 (v := 38979719595144677196875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 1 (v := 40160311215862088500299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 172 (v := 41340902836579499803723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 160 (v := 42521494457296911107147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 72 (v := 43702086078014322410571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 69 (v := 44882677698731733713995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 19 (v := 47243860940166556320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 103 (v := 49605044181601378927691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 0 (v := 51966227423036201534539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 108 (v := 54327410664471024141387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 112 (v := 56688593905905846748235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 77 (v := 57869185526623258051659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 93 (v := 59049777147340669355083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 1 (v := 61410960388775491961931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 175 (v := 62591552009492903265355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 94 (v := 63772143630210314568779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 58 (v := 66133326871645137175627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 78 (v := 68494510113079959782475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 163 (v := 70855693354514782389323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 188 (v := 73216876595949604996171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 161 (v := 75578059837384427603019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 29 (v := 80300426320254072816715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 146 (v := 85022792803123718030411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 148 (v := 89745159285993363244107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 169 (v := 94467525768863008457803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 137 (v := 99189892251732653671499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 7 (v := 103912258734602298885195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 19 (v := 108634625217471944098891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 120 (v := 151135923563298751022155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 144 (v := 155858290046168396235851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 131 (v := 160580656529038041449547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 109 (v := 165303023011907686663243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 112 (v := 170025389494777331876939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 78 (v := 174747755977646977090635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 22 (v := 179470122460516622304331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 50 (v := 184192488943386267518027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 39 (v := 226693787289213074441291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 82 (v := 231416153772082719654987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 13 (v := 236138520254952364868683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 77 (v := 240860886737822010082379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 85 (v := 245583253220691655296075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 6 (v := 250305619703561300509771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 43 (v := 255027986186430945723467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 176 (v := 259750352669300590937163) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (624, [(11, 12)]), (816, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 20196111470104183883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20196111470104183883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20196111470104183883 keys moves eq walked)
end FjordLeaf5x37
