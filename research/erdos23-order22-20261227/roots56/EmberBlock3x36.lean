import Batch006
import Batch007
import Batch008
import Batch023
import Batch033
import Batch034
import Batch043
import Batch051
import Batch060
import Batch065
import Batch075
import Batch084
import Batch088
import Batch089
import Batch097
import Batch098
import Batch103
import Batch106
import Batch115
import Batch116
import Batch123
import Batch124
import Batch129
import Batch130
import Batch134
import Batch138
import Batch139
import Batch143
import Batch145
import Batch146
import Batch149
import Batch152
import Batch153
import Batch154
import Batch157
import Batch159
import Batch160
import Batch167
import Batch168
import Batch181
import Batch214
import Batch219
import Batch235
import Batch236
import Batch248
import Batch256
import Batch257
import Batch262
import Batch267
import Batch268
import Batch273
import Batch276
import Batch277
import Batch280
import Batch306
import Batch307
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x31
def keys : List Nat := [18461663901587539019, 37797393526858749248587, 75576325389815910958155, 151134189115730234377291, 226692052841644557796427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 140 (v := 18461663901587539019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 49 (v := 37797393526858749248587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 67 (v := 75576325389815910958155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 19 (v := 151134189115730234377291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 144 (v := 226692052841644557796427) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18461663901587539019 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18461663901587539019) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18461663901587539019 keys moves eq walked)
end EmberLeaf3x31
namespace EmberLeaf3x32
def keys : List Nat := [19614585406194385995, 2380797826841016992843, 4741981068275839599691, 9464347551145484813387, 14186714034015130027083, 18909080516884775240779, 23631446999754420454475, 28353813482624065668171, 33076179965493710881867, 37798546448363356095563, 40159729689798178702411, 42520912931233001309259, 47243279414102646522955, 51965645896972291736651, 56688012379841936950347, 61410378862711582164043, 66132745345581227377739, 70855111828450872591435, 75577478311320517805131, 80299844794190163018827, 113356410174277679514699, 118078776657147324728395, 151135342037234841224267, 155857708520104486437963, 160580075002974131651659, 165302441485843776865355, 170024807968713422079051, 174747174451583067292747, 179469540934452712506443, 184191907417322357720139, 226693205763149164643403, 231415572246018809857099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 21 (v := 19614585406194385995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 2 (v := 2380797826841016992843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 78 (v := 4741981068275839599691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 21 (v := 9464347551145484813387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 58 (v := 14186714034015130027083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 31 (v := 18909080516884775240779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 168 (v := 23631446999754420454475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 78 (v := 28353813482624065668171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 136 (v := 33076179965493710881867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 106 (v := 37798546448363356095563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 171 (v := 40159729689798178702411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 137 (v := 42520912931233001309259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 190 (v := 47243279414102646522955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 181 (v := 51965645896972291736651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 101 (v := 56688012379841936950347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 186 (v := 61410378862711582164043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 44 (v := 66132745345581227377739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 155 (v := 70855111828450872591435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 134 (v := 75577478311320517805131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 4 (v := 80299844794190163018827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 83 (v := 113356410174277679514699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 97 (v := 118078776657147324728395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 91 (v := 151135342037234841224267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 117 (v := 155857708520104486437963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 105 (v := 160580075002974131651659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 92 (v := 165302441485843776865355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 89 (v := 170024807968713422079051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 62 (v := 174747174451583067292747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 189 (v := 179469540934452712506443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 38 (v := 184191907417322357720139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 16 (v := 226693205763149164643403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 61 (v := 231415572246018809857099) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 19614585406194385995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19614585406194385995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19614585406194385995 keys moves eq walked)
end EmberLeaf3x32
namespace EmberLeaf3x33
def keys : List Nat := [20767506910801232971, 4743133989780446446667, 9465500472650091660363, 18910233438389382087755, 28354966404128672515147, 37799699369867962942539, 42522065852737608156235, 47244432335607253369931, 56689165301346543797323, 66133898267085834224715, 75578631232825124652107, 80300997715694769865803, 113357563095782286361675, 151136494958739448071243, 160581227924478738498635, 170025960890218028926027, 179470693855957319353419, 226694358684653771490379]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 86 (v := 20767506910801232971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 135 (v := 4743133989780446446667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 78 (v := 9465500472650091660363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 82 (v := 18910233438389382087755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 126 (v := 28354966404128672515147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 155 (v := 37799699369867962942539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 178 (v := 42522065852737608156235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 39 (v := 47244432335607253369931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 121 (v := 56689165301346543797323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 67 (v := 66133898267085834224715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 3 (v := 75578631232825124652107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 57 (v := 80300997715694769865803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 106 (v := 113357563095782286361675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 152 (v := 151136494958739448071243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 159 (v := 160581227924478738498635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 137 (v := 170025960890218028926027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 42 (v := 179470693855957319353419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 71 (v := 226694358684653771490379) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 20767506910801232971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20767506910801232971) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20767506910801232971 keys moves eq walked)
end EmberLeaf3x33
namespace EmberLeaf3x34
def keys : List Nat := [21920428415408079947, 2383103669850230686795, 4744286911285053293643, 7105470152719875900491, 9466653394154698507339, 11827836635589521114187, 18911386359893988934731, 21272569601328811541579, 23633752842763634148427, 28356119325633279362123, 30717302567068101968971, 37800852291372569789515, 40162035532807392396363, 42523218774242215003211, 44884402015677037610059, 47245585257111860216907, 49606768498546682823755, 56690318222851150644299, 59051501464285973251147, 66135051188590441071691, 68496234430025263678539, 75579784154329731499083, 80302150637199376712779, 113358716017286893208651, 151137647880244054918219, 160582380845983345345611, 170027113811722635773003, 179471846777461926200395, 226695511606158378337355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 127 (v := 21920428415408079947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 64 (v := 2383103669850230686795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 171 (v := 4744286911285053293643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 40 (v := 7105470152719875900491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 115 (v := 9466653394154698507339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 41 (v := 11827836635589521114187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 112 (v := 18911386359893988934731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 25 (v := 21272569601328811541579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 8 (v := 23633752842763634148427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 157 (v := 28356119325633279362123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 112 (v := 30717302567068101968971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 187 (v := 37800852291372569789515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 26 (v := 40162035532807392396363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 10 (v := 42523218774242215003211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 88 (v := 44884402015677037610059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 68 (v := 47245585257111860216907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 126 (v := 49606768498546682823755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 134 (v := 56690318222851150644299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 103 (v := 59051501464285973251147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 83 (v := 66135051188590441071691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 91 (v := 68496234430025263678539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 44 (v := 75579784154329731499083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 92 (v := 80302150637199376712779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 120 (v := 113358716017286893208651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 191 (v := 151137647880244054918219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 2 (v := 160582380845983345345611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 166 (v := 170027113811722635773003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 70 (v := 179471846777461926200395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 110 (v := 226695511606158378337355) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (832, [(0, 6), (4, 12), (5, 11), (10, 12)]), (864, [(11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)]), (1600, [(0, 6), (1, 3), (2, 12), (3, 11), (4, 11), (5, 12), (6, 9), (7, 10), (8, 9), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 21920428415408079947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21920428415408079947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21920428415408079947 keys moves eq walked)
end EmberLeaf3x34
namespace EmberLeaf3x35
def keys : List Nat := [23073349920014926923, 9467806315659305354315, 18912539281398595781707, 37802005212877176636491, 47246738178616467063883, 56691471144355757491275, 75580937075834338346059, 113359868938791500055627, 151138800801748661765195, 170028266733227242619979, 226696664527662985184331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 168 (v := 23073349920014926923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 150 (v := 9467806315659305354315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 147 (v := 18912539281398595781707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 28 (v := 37802005212877176636491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 97 (v := 47246738178616467063883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 148 (v := 56691471144355757491275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 82 (v := 75580937075834338346059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 138 (v := 113359868938791500055627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 37 (v := 151138800801748661765195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 5 (v := 170028266733227242619979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 146 (v := 226696664527662985184331) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)])]
theorem walked : RowMask.check 23073349920014926923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23073349920014926923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23073349920014926923 keys moves eq walked)
end EmberLeaf3x35
namespace EmberLeaf3x36
def keys : List Nat := [24226271424621773899, 2385409512859444380747, 4746592754294266987595, 9468959237163912201291, 11830142478598734808139, 14191325720033557414987, 18913692202903202628683, 21274875444338025235531, 23636058685772847842379, 28358425168642493056075, 37803158134381783483467, 40164341375816606090315, 42525524617251428697163, 47247891100121073910859, 49609074341555896517707, 51970257582990719124555, 56692624065860364338251, 59053807307295186945099, 61414990548730009551947, 66137357031599654765643, 75582089997338945193035, 80304456480208590406731, 113361021860296106902603, 118083388343165752116299, 151139953723253268612171, 155862320206122913825867, 170029419654731849466955, 174751786137601494680651, 226697817449167592031307, 231420183932037237245003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 13 (v := 24226271424621773899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 108 (v := 2385409512859444380747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 16 (v := 4746592754294266987595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 176 (v := 9468959237163912201291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 78 (v := 11830142478598734808139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 111 (v := 14191325720033557414987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 183 (v := 18913692202903202628683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 56 (v := 21274875444338025235531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 37 (v := 23636058685772847842379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 2 (v := 28358425168642493056075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 54 (v := 37803158134381783483467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 58 (v := 40164341375816606090315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 36 (v := 42525524617251428697163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 113 (v := 47247891100121073910859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 153 (v := 49609074341555896517707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 22 (v := 51970257582990719124555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 161 (v := 56692624065860364338251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 115 (v := 59053807307295186945099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 18 (v := 61414990548730009551947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 100 (v := 66137357031599654765643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 112 (v := 75582089997338945193035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 122 (v := 80304456480208590406731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 151 (v := 113361021860296106902603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 121 (v := 118083388343165752116299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 72 (v := 151139953723253268612171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 168 (v := 155862320206122913825867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 39 (v := 170029419654731849466955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 95 (v := 174751786137601494680651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 171 (v := 226697817449167592031307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 99 (v := 231420183932037237245003) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 24226271424621773899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24226271424621773899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24226271424621773899 keys moves eq walked)
end EmberLeaf3x36
