import Batch005
import Batch006
import Batch012
import Batch016
import Batch022
import Batch027
import Batch032
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch059
import Batch065
import Batch069
import Batch074
import Batch075
import Batch080
import Batch083
import Batch086
import Batch088
import Batch091
import Batch092
import Batch093
import Batch097
import Batch103
import Batch106
import Batch109
import Batch114
import Batch115
import Batch119
import Batch120
import Batch123
import Batch125
import Batch129
import Batch132
import Batch134
import Batch135
import Batch138
import Batch143
import Batch145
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
import Batch166
import Batch167
import Batch180
import Batch188
import Batch193
import Batch197
import Batch203
import Batch206
import Batch210
import Batch234
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch256
import Batch260
import Batch262
import Batch263
import Batch267
import Batch270
import Batch271
import Batch273
import Batch274
import Batch275
import Batch276
import Batch279
import Batch280
import Batch285
import Batch291
import Batch306
import Batch312
import Batch314
import Batch316
import Batch318
import Batch319
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x27
def keys : List Nat := [13855043194766525515, 18903320974673347380299, 37792786906151928235083, 56682252837630509089867, 75571718769109089944651, 94461184700587670799435, 151129582495023413363787, 188908514357980575073355, 226687446220937736782923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 165 (v := 13855043194766525515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 128 (v := 18903320974673347380299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 102 (v := 37792786906151928235083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 69 (v := 56682252837630509089867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 126 (v := 75571718769109089944651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 95 (v := 94461184700587670799435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 60 (v := 151129582495023413363787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 68 (v := 188908514357980575073355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 24 (v := 226687446220937736782923) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 13855043194766525515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13855043194766525515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13855043194766525515 keys moves eq walked)
end FjordLeaf5x27
namespace FjordLeaf5x28
def keys : List Nat := [15007964699373372491, 2376191206134195979339, 4737374447569018586187, 18904473896177954227275, 21265657137612776834123, 23626840379047599440971, 37793939827656535082059, 40155123069091357688907, 42516306310526180295755, 56683405759135115936843, 59044589000569938543691, 61405772242004761150539, 75572871690613696791627, 80295238173483342005323, 94462337622092277646411, 99184704104961922860107, 151130735416528020210763, 155853101899397665424459, 188909667279485181920331, 193632033762354827134027, 226688599142442343629899, 231410965625311988843595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 30 (v := 15007964699373372491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 92 (v := 2376191206134195979339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 181 (v := 4737374447569018586187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 158 (v := 18904473896177954227275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 145 (v := 21265657137612776834123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 130 (v := 23626840379047599440971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 155 (v := 37793939827656535082059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 98 (v := 40155123069091357688907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 62 (v := 42516306310526180295755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 78 (v := 56683405759135115936843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 74 (v := 59044589000569938543691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 175 (v := 61405772242004761150539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 172 (v := 75572871690613696791627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 124 (v := 80295238173483342005323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 117 (v := 94462337622092277646411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 101 (v := 99184704104961922860107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 115 (v := 151130735416528020210763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 51 (v := 155853101899397665424459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 117 (v := 188909667279485181920331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 89 (v := 193632033762354827134027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 64 (v := 226688599142442343629899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 9 (v := 231410965625311988843595) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (160, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (192, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (416, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (672, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (704, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (928, [(11, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (992, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 15007964699373372491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15007964699373372491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15007964699373372491 keys moves eq walked)
end FjordLeaf5x28
namespace FjordLeaf5x29
def keys : List Nat := [16160886203980219467, 4738527369073625433163, 18905626817682561074251, 23627993300552206287947, 37795092749161141929035, 42517459232030787142731, 56684558680639722783819, 61406925163509367997515, 75574024612118303638603, 80296391094987948852299, 94463490543596884493387, 99185857026466529707083, 151131888338032627057739, 188910820200989788767307, 226689752063946950476875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 70 (v := 16160886203980219467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 17 (v := 4738527369073625433163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 174 (v := 18905626817682561074251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 139 (v := 23627993300552206287947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 191 (v := 37795092749161141929035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 86 (v := 42517459232030787142731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 83 (v := 56684558680639722783819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 177 (v := 61406925163509367997515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 8 (v := 75574024612118303638603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 143 (v := 80296391094987948852299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 129 (v := 94463490543596884493387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 109 (v := 99185857026466529707083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 154 (v := 151131888338032627057739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 150 (v := 188910820200989788767307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 92 (v := 226689752063946950476875) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (192, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (704, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 16160886203980219467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16160886203980219467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16160886203980219467 keys moves eq walked)
end FjordLeaf5x29
namespace FjordLeaf5x30
def keys : List Nat := [17313807708587066443, 2378497049143409673291, 4739680290578232280139, 7100863532013054886987, 18906779739187167921227, 21267962980621990528075, 23629146222056813134923, 25990329463491635741771, 37796245670665748776011, 40157428912100571382859, 42518612153535393989707, 44879795394970216596555, 56685711602144329630795, 59046894843579152237643, 61408078085013974844491, 63769261326448797451339, 75575177533622910485579, 80297544016492555699275, 94464643465101491340363, 99187009947971136554059, 151133041259537233904715, 188911973122494395614283, 226690904985451557323851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 98 (v := 17313807708587066443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 134 (v := 2378497049143409673291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 26 (v := 4739680290578232280139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 147 (v := 7100863532013054886987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 181 (v := 18906779739187167921227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 161 (v := 21267962980621990528075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 140 (v := 23629146222056813134923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 176 (v := 25990329463491635741771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 22 (v := 37796245670665748776011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 130 (v := 40157428912100571382859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 95 (v := 42518612153535393989707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 31 (v := 44879795394970216596555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 85 (v := 56685711602144329630795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 78 (v := 59046894843579152237643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 178 (v := 61408078085013974844491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 87 (v := 63769261326448797451339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 28 (v := 75575177533622910485579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 151 (v := 80297544016492555699275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 132 (v := 94464643465101491340363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 110 (v := 99187009947971136554059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 171 (v := 151133041259537233904715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 165 (v := 188911973122494395614283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 106 (v := 226690904985451557323851) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (160, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (192, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (224, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (416, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (480, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (672, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (704, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (736, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (928, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 17313807708587066443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17313807708587066443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17313807708587066443 keys moves eq walked)
end FjordLeaf5x30
namespace FjordLeaf5x31
def keys : List Nat := [18466729213193913419, 37797398592170355622987, 75576330455127517332555, 151134194181041840751691, 226692057906956164170827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 147 (v := 18466729213193913419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 55 (v := 37797398592170355622987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 74 (v := 75576330455127517332555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 26 (v := 151134194181041840751691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 151 (v := 226692057906956164170827) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18466729213193913419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18466729213193913419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18466729213193913419 keys moves eq walked)
end FjordLeaf5x31
namespace FjordLeaf5x32
def keys : List Nat := [18754959589345625163, 609050769948051276875, 1199346580306756928587, 2379938201024168232011, 3560529821741579535435, 4741121442458990838859, 5921713063176402142283, 7102304683893813445707, 8282896304611224749131, 9463487925328636052555, 11824671166763458659403, 14185854408198281266251, 16547037649633103873099, 18908220891067926479947, 20088812511785337783371, 21269404132502749086795, 22449995753220160390219, 23630587373937571693643, 24811178994654982997067, 25991770615372394300491, 27172362236089805603915, 28352953856807216907339, 30714137098242039514187, 33075320339676862121035, 35436503581111684727883, 37797686822546507334731, 38387982632905212986443, 38978278443263918638155, 40158870063981329941579, 41339461684698741245003, 42520053305416152548427, 43700644926133563851851, 44881236546850975155275, 46061828167568386458699, 47242419788285797762123, 49603603029720620368971, 51964786271155442975819, 54325969512590265582667, 56687152754025088189515, 57867744374742499492939, 59048335995459910796363, 60228927616177322099787, 61409519236894733403211, 62590110857612144706635, 63770702478329556010059, 64951294099046967313483, 66131885719764378616907, 68493068961199201223755, 70854252202634023830603, 73215435444068846437451, 75576618685503669044299, 80298985168373314257995, 85021351651242959471691, 89743718134112604685387, 94466084616982249899083, 99188451099851895112779, 103910817582721540326475, 108633184065591185540171, 151134482411417992463435, 152315074032135403766859, 153495665652852815070283, 154676257273570226373707, 155856848894287637677131, 157037440515005048980555, 158218032135722460283979, 159398623756439871587403, 160579215377157282890827, 162940398618592105497675, 165301581860026928104523, 167662765101461750711371, 170023948342896573318219, 171204539963613984621643, 172385131584331395925067, 173565723205048807228491, 174746314825766218531915, 175926906446483629835339, 177107498067201041138763, 178288089687918452442187, 179468681308635863745611, 181829864550070686352459, 184191047791505508959307, 186552231032940331566155, 226692346137332315882571, 231414712620201961096267, 236137079103071606309963, 240859445585941251523659, 245581812068810896737355, 250304178551680541951051, 255026545034550187164747, 259748911517419832378443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 170 (v := 18754959589345625163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 115 (v := 609050769948051276875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 77 (v := 1199346580306756928587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 152 (v := 2379938201024168232011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 166 (v := 3560529821741579535435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 42 (v := 4741121442458990838859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 144 (v := 5921713063176402142283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 163 (v := 7102304683893813445707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 180 (v := 8282896304611224749131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 180 (v := 9463487925328636052555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 172 (v := 11824671166763458659403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 35 (v := 14185854408198281266251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 31 (v := 16547037649633103873099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 0 (v := 18908220891067926479947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 70 (v := 20088812511785337783371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 170 (v := 21269404132502749086795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 1 (v := 22449995753220160390219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 145 (v := 23630587373937571693643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 48 (v := 24811178994654982997067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 181 (v := 25991770615372394300491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 139 (v := 27172362236089805603915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 49 (v := 28352953856807216907339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 67 (v := 30714137098242039514187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 123 (v := 33075320339676862121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 22 (v := 35436503581111684727883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 73 (v := 37797686822546507334731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 75 (v := 38387982632905212986443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 112 (v := 38978278443263918638155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 145 (v := 40158870063981329941579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 157 (v := 41339461684698741245003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 110 (v := 42520053305416152548427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 59 (v := 43700644926133563851851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 45 (v := 44881236546850975155275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 75 (v := 46061828167568386458699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 166 (v := 47242419788285797762123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 81 (v := 49603603029720620368971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 172 (v := 51964786271155442975819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 94 (v := 54325969512590265582667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 88 (v := 56687152754025088189515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 69 (v := 57867744374742499492939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 81 (v := 59048335995459910796363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 188 (v := 60228927616177322099787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 179 (v := 61409519236894733403211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 170 (v := 62590110857612144706635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 89 (v := 63770702478329556010059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 132 (v := 64951294099046967313483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 31 (v := 66131885719764378616907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 64 (v := 68493068961199201223755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 149 (v := 70854252202634023830603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 178 (v := 73215435444068846437451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 96 (v := 75576618685503669044299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 163 (v := 80298985168373314257995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 118 (v := 85021351651242959471691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 129 (v := 89743718134112604685387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 138 (v := 94466084616982249899083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 112 (v := 99188451099851895112779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 177 (v := 103910817582721540326475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 5 (v := 108633184065591185540171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 49 (v := 151134482411417992463435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 8 (v := 152315074032135403766859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 101 (v := 153495665652852815070283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 62 (v := 154676257273570226373707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 81 (v := 155856848894287637677131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 120 (v := 157037440515005048980555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 6 (v := 158218032135722460283979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 17 (v := 159398623756439871587403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 74 (v := 160579215377157282890827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 45 (v := 162940398618592105497675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 72 (v := 165301581860026928104523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 145 (v := 167662765101461750711371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 58 (v := 170023948342896573318219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 24 (v := 171204539963613984621643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 34 (v := 172385131584331395925067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 157 (v := 173565723205048807228491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 40 (v := 174746314825766218531915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 38 (v := 175926906446483629835339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 143 (v := 177107498067201041138763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 1 (v := 178288089687918452442187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 162 (v := 179468681308635863745611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 5 (v := 181829864550070686352459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 25 (v := 184191047791505508959307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 136 (v := 186552231032940331566155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 173 (v := 226692346137332315882571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 32 (v := 231414712620201961096267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 179 (v := 236137079103071606309963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 60 (v := 240859445585941251523659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 61 (v := 245581812068810896737355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 180 (v := 250304178551680541951051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 21 (v := 255026545034550187164747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 163 (v := 259748911517419832378443) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (584, [(11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (632, [(11, 12)])]
theorem walked : RowMask.check 18754959589345625163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18754959589345625163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18754959589345625163 keys moves eq walked)
end FjordLeaf5x32
