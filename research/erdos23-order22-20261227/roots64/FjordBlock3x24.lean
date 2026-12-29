import Batch004
import Batch005
import Batch006
import Batch015
import Batch016
import Batch021
import Batch022
import Batch027
import Batch031
import Batch032
import Batch038
import Batch041
import Batch042
import Batch049
import Batch050
import Batch055
import Batch058
import Batch059
import Batch062
import Batch064
import Batch067
import Batch068
import Batch069
import Batch073
import Batch079
import Batch082
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch096
import Batch100
import Batch102
import Batch103
import Batch104
import Batch106
import Batch107
import Batch108
import Batch112
import Batch113
import Batch114
import Batch122
import Batch123
import Batch128
import Batch129
import Batch133
import Batch134
import Batch137
import Batch138
import Batch142
import Batch143
import Batch145
import Batch147
import Batch148
import Batch149
import Batch152
import Batch153
import Batch155
import Batch156
import Batch159
import Batch160
import Batch161
import Batch165
import Batch166
import Batch179
import Batch180
import Batch187
import Batch188
import Batch193
import Batch196
import Batch203
import Batch206
import Batch209
import Batch212
import Batch213
import Batch214
import Batch218
import Batch219
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch232
import Batch234
import Batch243
import Batch248
import Batch251
import Batch267
import Batch283
import Batch285
import Batch288
import Batch291
import Batch292
import Batch298
import Batch304
import Batch306
import Batch311
import Batch318
import Batch323
import Batch324
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x21
def keys : List Nat := [8072422372700881995, 2369255663807523488843, 4730438905242346095691, 7091622146677168702539, 9452805388111991309387, 11813988629546813916235, 14175171870981636523083, 16536355112416459129931, 18897538353851281736779, 21258721595286104343627, 23619904836720926950475, 25981088078155749557323, 28342271319590572164171, 30703454561025394771019, 33064637802460217377867, 37787004285329862591563, 40148187526764685198411, 42509370768199507805259, 44870554009634330412107, 47231737251069153018955, 49592920492503975625803, 51954103733938798232651, 56676470216808443446347, 59037653458243266053195, 61398836699678088660043, 66121203182547733873739, 68482386423982556480587, 70843569665417379087435, 75565936148287024301131, 80288302631156669514827, 85010669114026314728523, 89733035596895959942219, 94455402079765605155915, 99177768562635250369611, 103900135045504895583307, 108622501528374540797003, 113344868011244186010699, 118067234494113831224395, 122789600976983476438091, 127511967459853121651787, 132234333942722766865483, 136956700425592412079179, 141679066908462057292875, 146401433391331702506571, 151123799874201347720267, 170013265805679928575051, 188902731737158509429835, 207792197668637090284619, 226681663600115671139403, 245571129531594251994187, 264460595463072832848971, 283350061394551413703755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 16 (v := 8072422372700881995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 24 (v := 2369255663807523488843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 143 (v := 4730438905242346095691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 165 (v := 7091622146677168702539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 58 (v := 9452805388111991309387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 161 (v := 11813988629546813916235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 96 (v := 14175171870981636523083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 138 (v := 16536355112416459129931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 93 (v := 18897538353851281736779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 182 (v := 21258721595286104343627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 21 (v := 23619904836720926950475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 123 (v := 25981088078155749557323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 33 (v := 28342271319590572164171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 139 (v := 30703454561025394771019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 52 (v := 33064637802460217377867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 188 (v := 37787004285329862591563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 137 (v := 40148187526764685198411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 55 (v := 42509370768199507805259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 126 (v := 44870554009634330412107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 103 (v := 47231737251069153018955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 153 (v := 49592920492503975625803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 86 (v := 51954103733938798232651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 181 (v := 56676470216808443446347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 36 (v := 59037653458243266053195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 134 (v := 61398836699678088660043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 136 (v := 66121203182547733873739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 21 (v := 68482386423982556480587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 102 (v := 70843569665417379087435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 46 (v := 75565936148287024301131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 124 (v := 80288302631156669514827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 169 (v := 85010669114026314728523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 72 (v := 89733035596895959942219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 156 (v := 94455402079765605155915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 31 (v := 99177768562635250369611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 92 (v := 103900135045504895583307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 157 (v := 108622501528374540797003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 169 (v := 113344868011244186010699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 136 (v := 118067234494113831224395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 115 (v := 122789600976983476438091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 167 (v := 127511967459853121651787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 154 (v := 132234333942722766865483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 153 (v := 136956700425592412079179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 163 (v := 141679066908462057292875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 36 (v := 146401433391331702506571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 126 (v := 151123799874201347720267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 18 (v := 170013265805679928575051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 172 (v := 188902731737158509429835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 84 (v := 207792197668637090284619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 141 (v := 226681663600115671139403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 43 (v := 245571129531594251994187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 156 (v := 264460595463072832848971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 101 (v := 283350061394551413703755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(480, [(11, 12)]), (736, [(11, 12)]), (864, [(7, 8), (11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 8072422372700881995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8072422372700881995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8072422372700881995 keys moves eq walked)
end FjordLeaf3x21
namespace FjordLeaf3x22
def keys : List Nat := [8648883125004305483, 1189240503842415608907, 2369832124559826912331, 3550423745277238215755, 4731015365994649519179, 5911606986712060822603, 7092198607429472126027, 9453381848864294732875, 10633973469581706036299, 11814565090299117339723, 12995156711016528643147, 14175748331733939946571, 15356339952451351249995, 16536931573168762553419, 18898114814603585160267, 20078706435320996463691, 21259298056038407767115, 22439889676755819070539, 23620481297473230373963, 24801072918190641677387, 25981664538908052980811, 28342847780342875587659, 29523439401060286891083, 30704031021777698194507, 31884622642495109497931, 33065214263212520801355, 34245805883929932104779, 35426397504647343408203, 37787580746082166015051, 40148763987516988621899, 42509947228951811228747, 44871130470386633835595, 47232313711821456442443, 49593496953256279049291, 51954680194691101656139, 54315863436125924262987, 56677046677560746869835, 59038229918995569476683, 61399413160430392083531, 63760596401865214690379, 66121779643300037297227, 68482962884734859904075, 70844146126169682510923, 73205329367604505117771, 75566512609039327724619, 80288879091908972938315, 85011245574778618152011, 89733612057648263365707, 94455978540517908579403, 99178345023387553793099, 103900711506257199006795, 108623077989126844220491, 113345444471996489434187, 118067810954866134647883, 122790177437735779861579, 127512543920605425075275, 132234910403475070288971, 136957276886344715502667, 141679643369214360716363, 146402009852084005930059, 151124376334953651143755, 170013842266432231998539, 188903308197910812853323, 207792774129389393708107, 226682240060867974562891, 245571705992346555417675, 264461171923825136272459, 283350637855303717127243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 41 (v := 8648883125004305483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 63 (v := 1189240503842415608907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 47 (v := 2369832124559826912331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 57 (v := 3550423745277238215755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 154 (v := 4731015365994649519179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 38 (v := 5911606986712060822603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 178 (v := 7092198607429472126027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 69 (v := 9453381848864294732875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 120 (v := 10633973469581706036299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 170 (v := 11814565090299117339723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 50 (v := 12995156711016528643147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 101 (v := 14175748331733939946571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 29 (v := 15356339952451351249995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 145 (v := 16536931573168762553419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 117 (v := 18898114814603585160267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 171 (v := 20078706435320996463691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 10 (v := 21259298056038407767115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 153 (v := 22439889676755819070539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 29 (v := 23620481297473230373963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 9 (v := 24801072918190641677387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 131 (v := 25981664538908052980811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 41 (v := 28342847780342875587659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 119 (v := 29523439401060286891083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 145 (v := 30704031021777698194507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 159 (v := 31884622642495109497931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 56 (v := 33065214263212520801355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 171 (v := 34245805883929932104779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 172 (v := 35426397504647343408203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 16 (v := 37787580746082166015051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 151 (v := 40148763987516988621899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 64 (v := 42509947228951811228747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 133 (v := 44871130470386633835595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 111 (v := 47232313711821456442443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 158 (v := 49593496953256279049291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 90 (v := 51954680194691101656139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 51 (v := 54315863436125924262987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 1 (v := 56677046677560746869835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 44 (v := 59038229918995569476683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 139 (v := 61399413160430392083531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 77 (v := 63760596401865214690379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 142 (v := 66121779643300037297227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 25 (v := 68482962884734859904075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 106 (v := 70844146126169682510923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 159 (v := 73205329367604505117771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 62 (v := 75566512609039327724619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 130 (v := 80288879091908972938315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 174 (v := 85011245574778618152011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 75 (v := 89733612057648263365707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 167 (v := 94455978540517908579403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 35 (v := 99178345023387553793099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 96 (v := 103900711506257199006795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 159 (v := 108623077989126844220491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 182 (v := 113345444471996489434187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 143 (v := 118067810954866134647883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 120 (v := 122790177437735779861579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 171 (v := 127512543920605425075275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 159 (v := 132234910403475070288971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 157 (v := 136957276886344715502667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 167 (v := 141679643369214360716363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 40 (v := 146402009852084005930059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 148 (v := 151124376334953651143755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 39 (v := 170013842266432231998539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 191 (v := 188903308197910812853323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 95 (v := 207792774129389393708107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 156 (v := 226682240060867974562891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 54 (v := 245571705992346555417675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 166 (v := 264461171923825136272459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 106 (v := 283350637855303717127243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(1, 4), (2, 5), (3, 6), (4, 6), (5, 6), (7, 11), (8, 12), (9, 10)]), (240, [(1, 4), (2, 5), (3, 6), (4, 6), (5, 6), (7, 11), (8, 12), (9, 10)]), (368, [(1, 4), (2, 5), (3, 6), (4, 6), (5, 6), (7, 11), (8, 12), (9, 10)]), (496, [(11, 12)])]
theorem walked : RowMask.check 8648883125004305483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8648883125004305483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8648883125004305483 keys moves eq walked)
end FjordLeaf3x22
namespace FjordLeaf3x23
def keys : List Nat := [13837029895735116875, 9458569995635025544267, 28348035927113606399051, 37792768892852896826443, 47237501858592187253835, 75571700755810058536011, 85016433721549348963403, 113350632618767220245579, 122795365584506510672971, 151129564481724381955147, 188908496344681543664715, 226687428207638705374283, 264466360070595867083851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 147 (v := 13837029895735116875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 82 (v := 9458569995635025544267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 168 (v := 28348035927113606399051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 85 (v := 37792768892852896826443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 70 (v := 47237501858592187253835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 113 (v := 75571700755810058536011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 53 (v := 85016433721549348963403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 169 (v := 113350632618767220245579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 178 (v := 122795365584506510672971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 42 (v := 151129564481724381955147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 51 (v := 188908496344681543664715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 12 (v := 226687428207638705374283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 127 (v := 264466360070595867083851) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1280, [(7, 8)]), (1408, [(11, 12)]), (1792, [(7, 8)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 13837029895735116875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13837029895735116875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13837029895735116875 keys moves eq walked)
end FjordLeaf3x23
namespace FjordLeaf3x24
def keys : List Nat := [14413490648038540363, 1195005111365449843787, 2375596732082861147211, 4736779973517683754059, 7097963214952506360907, 9459146456387328967755, 10639738077104740271179, 11820329697822151574603, 14181512939256974181451, 16542696180691796788299, 28348612387865909822539, 29529204008583321125963, 30709795629300732429387, 33070978870735555036235, 35432162112170377643083, 37793345353605200249931, 40154528595040022856779, 42515711836474845463627, 44876895077909668070475, 47238078319344490677323, 49599261560779313284171, 51960444802214135891019, 54321628043648958497867, 66127544250823071532107, 68488727492257894138955, 70849910733692716745803, 73211093975127539352651, 75572277216562361959499, 80294643699432007173195, 85017010182301652386891, 89739376665171297600587, 103906476113780233241675, 108628842596649878455371, 113351209079519523669067, 118073575562389168882763, 122795942045258814096459, 127518308528128459310155, 141685407976737394951243, 146407774459607040164939, 151130140942476685378635, 153491324183911507985483, 155852507425346330592331, 158213690666781153199179, 188909072805433847088203, 191270256046868669695051, 193631439288303492301899, 195992622529738314908747, 226688004668391008797771, 231410371151260654011467, 264466936531348170507339, 269189303014217815721035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 1 (v := 14413490648038540363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 21 (v := 1195005111365449843787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 63 (v := 2375596732082861147211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 155 (v := 4736779973517683754059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 120 (v := 7097963214952506360907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 107 (v := 9459146456387328967755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 173 (v := 10639738077104740271179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 119 (v := 11820329697822151574603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 180 (v := 14181512939256974181451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 4 (v := 16542696180691796788299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 184 (v := 28348612387865909822539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 142 (v := 29529204008583321125963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 23 (v := 30709795629300732429387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 86 (v := 33070978870735555036235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 188 (v := 35432162112170377643083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 129 (v := 37793345353605200249931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 80 (v := 40154528595040022856779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 41 (v := 42515711836474845463627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 12 (v := 44876895077909668070475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 95 (v := 47238078319344490677323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 37 (v := 49599261560779313284171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 136 (v := 51960444802214135891019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 70 (v := 54321628043648958497867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 180 (v := 66127544250823071532107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 41 (v := 68488727492257894138955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 124 (v := 70849910733692716745803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 167 (v := 73211093975127539352651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 150 (v := 75572277216562361959499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 104 (v := 80294643699432007173195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 66 (v := 85017010182301652386891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 103 (v := 89739376665171297600587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 138 (v := 103906476113780233241675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 177 (v := 108628842596649878455371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 4 (v := 113351209079519523669067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 45 (v := 118073575562389168882763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 190 (v := 122795942045258814096459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 185 (v := 127518308528128459310155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 179 (v := 141685407976737394951243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 50 (v := 146407774459607040164939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 87 (v := 151130140942476685378635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 70 (v := 153491324183911507985483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 26 (v := 155852507425346330592331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 181 (v := 158213690666781153199179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 93 (v := 188909072805433847088203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 155 (v := 191270256046868669695051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 70 (v := 193631439288303492301899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 147 (v := 195992622529738314908747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 45 (v := 226688004668391008797771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 185 (v := 231410371151260654011467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 148 (v := 264466936531348170507339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 9 (v := 269189303014217815721035) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 14413490648038540363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14413490648038540363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14413490648038540363 keys moves eq walked)
end FjordLeaf3x24
