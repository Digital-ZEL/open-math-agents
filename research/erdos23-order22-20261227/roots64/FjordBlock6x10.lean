import Batch001
import Batch012
import Batch013
import Batch014
import Batch018
import Batch019
import Batch025
import Batch026
import Batch028
import Batch029
import Batch030
import Batch036
import Batch037
import Batch039
import Batch040
import Batch044
import Batch045
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch118
import Batch121
import Batch125
import Batch126
import Batch127
import Batch131
import Batch133
import Batch135
import Batch136
import Batch142
import Batch144
import Batch145
import Batch146
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch171
import Batch178
import Batch183
import Batch187
import Batch192
import Batch193
import Batch205
import Batch209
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
import Batch275
import Batch280
import Batch281
import Batch290
import Batch293
import Batch296
import Batch300
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch314
import Batch316
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x9
def keys : List Nat := [1731142991130690635, 1182322763708541994059, 2362914384425953297483, 3543506005143364600907, 4724097625860775904331, 5904689246578187207755, 7085280867295598511179, 9446464108730421118027, 10627055729447832421451, 11807647350165243724875, 14168830591600066331723, 15349422212317477635147, 16530013833034888938571, 28335930040209001972811, 29516521660926413276235, 30697113281643824579659, 33058296523078647186507, 34238888143796058489931, 35419479764513469793355, 37780663005948292400203, 40141846247383115007051, 42503029488817937613899, 44864212730252760220747, 47225395971687582827595, 49586579213122405434443, 51947762454557228041291, 54308945695992050648139, 66114861903166163682379, 68476045144600986289227, 70837228386035808896075, 73198411627470631502923, 75559594868905454109771, 80281961351775099323467, 85004327834644744537163, 89726694317514389750859, 103893793766123325391947, 108616160248992970605643, 113338526731862615819339, 118060893214732261033035, 122783259697601906246731, 127505626180471551460427, 141672725629080487101515, 146395092111950132315211, 151117458594819777528907, 155839825077689422742603, 160562191560559067956299, 165284558043428713169995, 179451657492037648811083, 184174023974907294024779, 188896390457776939238475, 193618756940646584452171, 198341123423516229665867, 203063489906385874879563, 217230589354994810520651, 221952955837864455734347, 226675322320734100948043, 231397688803603746161739, 236120055286473391375435, 240842421769343036589131, 255009521217951972230219, 259731887700821617443915, 264454254183691262657611, 269176620666560907871307, 273898987149430553085003, 278621353632300198298699, 292788453080909133939787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 92 (v := 1731142991130690635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 184 (v := 1182322763708541994059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 82 (v := 2362914384425953297483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 86 (v := 3543506005143364600907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 157 (v := 4724097625860775904331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 32 (v := 5904689246578187207755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 109 (v := 7085280867295598511179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 69 (v := 9446464108730421118027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 159 (v := 10627055729447832421451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 101 (v := 11807647350165243724875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 122 (v := 14168830591600066331723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 150 (v := 15349422212317477635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 37 (v := 16530013833034888938571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 129 (v := 28335930040209001972811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 26 (v := 29516521660926413276235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 171 (v := 30697113281643824579659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 144 (v := 33058296523078647186507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 124 (v := 34238888143796058489931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 112 (v := 35419479764513469793355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 154 (v := 37780663005948292400203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 130 (v := 40141846247383115007051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 166 (v := 42503029488817937613899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 4 (v := 44864212730252760220747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 41 (v := 47225395971687582827595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 22 (v := 49586579213122405434443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 187 (v := 51947762454557228041291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 190 (v := 54308945695992050648139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 10 (v := 66114861903166163682379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 143 (v := 68476045144600986289227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 26 (v := 70837228386035808896075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 112 (v := 73198411627470631502923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 19 (v := 75559594868905454109771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 38 (v := 80281961351775099323467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 4 (v := 85004327834644744537163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 187 (v := 89726694317514389750859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 164 (v := 103893793766123325391947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 91 (v := 108616160248992970605643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 84 (v := 113338526731862615819339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 175 (v := 118060893214732261033035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 188 (v := 122783259697601906246731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 118 (v := 127505626180471551460427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 90 (v := 141672725629080487101515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 174 (v := 146395092111950132315211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 26 (v := 151117458594819777528907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 130 (v := 155839825077689422742603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 36 (v := 160562191560559067956299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 171 (v := 165284558043428713169995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 158 (v := 179451657492037648811083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 1 (v := 184174023974907294024779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 156 (v := 188896390457776939238475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 36 (v := 193618756940646584452171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 136 (v := 198341123423516229665867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 180 (v := 203063489906385874879563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 69 (v := 217230589354994810520651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 93 (v := 221952955837864455734347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 124 (v := 226675322320734100948043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 152 (v := 231397688803603746161739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 7 (v := 236120055286473391375435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 29 (v := 240842421769343036589131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 129 (v := 255009521217951972230219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 149 (v := 259731887700821617443915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 101 (v := 264454254183691262657611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 102 (v := 269176620666560907871307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 86 (v := 273898987149430553085003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 28 (v := 278621353632300198298699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 187 (v := 292788453080909133939787) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 1731142991130690635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1731142991130690635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1731142991130690635 keys moves eq walked)
end FjordLeaf6x9
namespace FjordLeaf6x10
def keys : List Nat := [1875258179206546507, 592171068537912198219, 1182466878896617849931, 1772762689255323501643, 2363058499614029153355, 2953354309972734805067, 3543650120331440456779, 4133945930690146108491, 4724241741048851760203, 5314537551407557411915, 5904833361766263063627, 6495129172124968715339, 7085424982483674367051, 7675720792842380018763, 8266016603201085670475, 9446608223918496973899, 10627199844635908277323, 11807791465353319580747, 12988383086070730884171, 14168974706788142187595, 15349566327505553491019, 16530157948222964794443, 17710749568940376097867, 28336074155397077828683, 29516665776114489132107, 30697257396831900435531, 31877849017549311738955, 33058440638266723042379, 34239032258984134345803, 35419623879701545649227, 36600215500418956952651, 37780807121136368256075, 38371102931495073907787, 40141990362571190862923, 40732286172929896514635, 42503173604006013469771, 43093469414364719121483, 44864356845440836076619, 45454652655799541728331, 47225540086875658683467, 49586723328310481290315, 51947906569745303897163, 54309089811180126504011, 66115006018354239538251, 68476189259789062145099, 70837372501223884751947, 73198555742658707358795, 75559738984093529965643, 76150034794452235617355, 80282105466963175179339, 80872401277321880831051, 85004471949832820393035, 89726838432702465606731, 103893937881311401247819, 108616304364181046461515, 113338670847050691675211, 113928966657409397326923, 118061037329920336888907, 118651333140279042540619, 122783403812789982102603, 127505770295659627316299, 141672869744268562957387, 146395236227138208171083, 226675466435922176803915, 227265762246280882455627, 231397832918791822017611, 231988128729150527669323, 236120199401661467231307, 240842565884531112445003, 255009665333140048086091, 259732031816009693299787, 264454398298879338513483, 265044694109238044165195, 269176764781748983727179, 269767060592107689378891, 273899131264618628940875, 278621497747488274154571, 292788597196097209795659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 133 (v := 1875258179206546507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 21 (v := 592171068537912198219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 29 (v := 1182466878896617849931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 29 (v := 1772762689255323501643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 110 (v := 2363058499614029153355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 103 (v := 2953354309972734805067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 117 (v := 3543650120331440456779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 128 (v := 4133945930690146108491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 4 (v := 4724241741048851760203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 65 (v := 5314537551407557411915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 64 (v := 5904833361766263063627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 137 (v := 6495129172124968715339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 136 (v := 7085424982483674367051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 109 (v := 7675720792842380018763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 31 (v := 8266016603201085670475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 100 (v := 9446608223918496973899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 175 (v := 10627199844635908277323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 124 (v := 11807791465353319580747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 162 (v := 12988383086070730884171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 147 (v := 14168974706788142187595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 163 (v := 15349566327505553491019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 52 (v := 16530157948222964794443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 14 (v := 17710749568940376097867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 156 (v := 28336074155397077828683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 38 (v := 29516665776114489132107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 188 (v := 30697257396831900435531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 114 (v := 31877849017549311738955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 158 (v := 33058440638266723042379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 131 (v := 34239032258984134345803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 121 (v := 35419623879701545649227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 116 (v := 36600215500418956952651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 190 (v := 37780807121136368256075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 186 (v := 38371102931495073907787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 149 (v := 40141990362571190862923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 48 (v := 40732286172929896514635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 7 (v := 42503173604006013469771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 116 (v := 43093469414364719121483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 21 (v := 44864356845440836076619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 17 (v := 45454652655799541728331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 64 (v := 47225540086875658683467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 36 (v := 49586723328310481290315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 6 (v := 51947906569745303897163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 5 (v := 54309089811180126504011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 19 (v := 66115006018354239538251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 150 (v := 68476189259789062145099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 33 (v := 70837372501223884751947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 117 (v := 73198555742658707358795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 51 (v := 75559738984093529965643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 47 (v := 76150034794452235617355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 69 (v := 80282105466963175179339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 27 (v := 80872401277321880831051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 12 (v := 85004471949832820393035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 2 (v := 89726838432702465606731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 170 (v := 103893937881311401247819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 96 (v := 108616304364181046461515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 106 (v := 113338670847050691675211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 67 (v := 113928966657409397326923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 2 (v := 118061037329920336888907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 64 (v := 118651333140279042540619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 3 (v := 122783403812789982102603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 121 (v := 127505770295659627316299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 93 (v := 141672869744268562957387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 177 (v := 146395236227138208171083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 156 (v := 226675466435922176803915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 94 (v := 227265762246280882455627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 183 (v := 231397832918791822017611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 130 (v := 231988128729150527669323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 15 (v := 236120199401661467231307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 36 (v := 240842565884531112445003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 135 (v := 255009665333140048086091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 154 (v := 259732031816009693299787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 120 (v := 264454398298879338513483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 1 (v := 265044694109238044165195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 118 (v := 269176764781748983727179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 26 (v := 269767060592107689378891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 92 (v := 273899131264618628940875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 31 (v := 278621497747488274154571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 190 (v := 292788597196097209795659) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2), (10, 11)]), (12, [(11, 12)]), (20, [(1, 2), (10, 11)]), (28, [(11, 12)]), (36, [(1, 2), (10, 11)]), (44, [(11, 12)]), (52, [(1, 2), (10, 11)]), (60, [(11, 12)]), (68, [(1, 2), (10, 11)]), (76, [(11, 12)]), (84, [(1, 2), (10, 11)]), (92, [(11, 12)]), (100, [(1, 2), (10, 11)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(1, 2), (10, 11)]), (1036, [(11, 12)]), (1092, [(1, 2), (10, 11)]), (1100, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2048, [(1, 2), (10, 11)]), (2056, [(1, 2), (10, 11)]), (2112, [(1, 2), (10, 11)]), (2120, [(1, 2), (10, 11)]), (2176, [(1, 2), (10, 11)]), (2240, [(1, 2), (10, 11)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2432, [(1, 2), (10, 11)]), (2496, [(1, 2), (10, 11)]), (2560, [(1, 2), (10, 11)]), (2568, [(1, 2), (10, 11)]), (2624, [(1, 2), (10, 11)]), (2632, [(1, 2), (10, 11)]), (2688, [(1, 2), (10, 11)]), (2752, [(1, 2), (10, 11)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (2944, [(1, 2), (10, 11)]), (3008, [(1, 2), (10, 11)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 1875258179206546507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1875258179206546507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1875258179206546507 keys moves eq walked)
end FjordLeaf6x10
