import Batch001
import Batch002
import Batch013
import Batch014
import Batch019
import Batch026
import Batch029
import Batch030
import Batch037
import Batch040
import Batch045
import Batch047
import Batch048
import Batch057
import Batch071
import Batch079
import Batch081
import Batch085
import Batch086
import Batch087
import Batch090
import Batch092
import Batch093
import Batch094
import Batch095
import Batch101
import Batch102
import Batch110
import Batch111
import Batch121
import Batch126
import Batch127
import Batch132
import Batch133
import Batch163
import Batch171
import Batch172
import Batch178
import Batch183
import Batch195
import Batch199
import Batch202
import Batch204
import Batch230
import Batch240
import Batch242
import Batch246
import Batch250
import Batch254
import Batch259
import Batch264
import Batch265
import Batch269
import Batch270
import Batch272
import Batch274
import Batch275
import Batch276
import Batch278
import Batch281
import Batch282
import Batch288
import Batch290
import Batch302
import Batch303
import Batch308
import Batch310
import Batch312
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf7x4
def keys : List Nat := [1465096223085495371, 1182056716940496798795, 2362648337657908102219, 3543239958375319405643, 4723831579092730709067, 5904423199810142012491, 7085014820527553315915, 8265606441244964619339, 9446198061962375922763, 11807381303397198529611, 18890931027701666350155, 20071522648419077653579, 21252114269136488957003, 22432705889853900260427, 23613297510571311563851, 24793889131288722867275, 25974480752006134170699, 27155072372723545474123, 28335663993440956777547, 30696847234875779384395, 37780396959180247204939, 40141580200615069811787, 42502763442049892418635, 44863946683484715025483, 75559328822137408914507, 76739920442854820217931, 80281695305007054128203, 81462286925724465431627, 94448794753615989769291, 95629386374333401072715, 151117192548051732333643, 152297784168769143637067, 155839559030921377547339, 157020150651638788850763, 160561925513791022761035, 170006658479530313188427, 171187250100247724491851, 174729024962399958402123, 175909616583117369705547, 179451391445269603615819, 188896124411008894043211, 193618490893878539256907, 226675056273966055752779, 227855647894683467056203, 231397422756835700966475, 232578014377553112269899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 76 (v := 1465096223085495371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 170 (v := 1182056716940496798795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 69 (v := 2362648337657908102219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 73 (v := 3543239958375319405643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 143 (v := 4723831579092730709067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 22 (v := 5904423199810142012491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 98 (v := 7085014820527553315915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 27 (v := 8265606441244964619339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 56 (v := 9446198061962375922763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 91 (v := 11807381303397198529611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 59 (v := 18890931027701666350155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 7 (v := 20071522648419077653579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 133 (v := 21252114269136488957003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 94 (v := 22432705889853900260427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 175 (v := 23613297510571311563851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 115 (v := 24793889131288722867275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 4 (v := 25974480752006134170699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 110 (v := 27155072372723545474123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 118 (v := 28335663993440956777547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 164 (v := 30696847234875779384395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 142 (v := 37780396959180247204939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 123 (v := 40141580200615069811787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 156 (v := 42502763442049892418635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 191 (v := 44863946683484715025483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 7 (v := 75559328822137408914507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 158 (v := 76739920442854820217931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 27 (v := 80281695305007054128203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 87 (v := 81462286925724465431627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 109 (v := 94448794753615989769291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 163 (v := 95629386374333401072715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 11 (v := 151117192548051732333643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 72 (v := 152297784168769143637067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 117 (v := 155839559030921377547339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 43 (v := 157020150651638788850763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 24 (v := 160561925513791022761035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 181 (v := 170006658479530313188427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 173 (v := 171187250100247724491851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 99 (v := 174729024962399958402123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 17 (v := 175909616583117369705547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 148 (v := 179451391445269603615819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 145 (v := 188896124411008894043211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 27 (v := 193618490893878539256907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 112 (v := 226675056273966055752779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 141 (v := 227855647894683467056203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 141 (v := 231397422756835700966475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 162 (v := 232578014377553112269899) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (1344, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (10, 11)]), (1360, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (10, 11)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (3328, [(0, 3), (1, 10), (2, 11), (3, 8), (4, 8), (5, 6), (6, 12), (7, 12), (8, 9), (9, 12)]), (3344, [(0, 3), (1, 10), (2, 11), (3, 8), (4, 8), (5, 6), (6, 12), (7, 12), (8, 9), (9, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)]), (3408, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1465096223085495371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1465096223085495371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1465096223085495371 keys moves eq walked)
end BirchLeaf7x4
namespace BirchLeaf7x5
def keys : List Nat := [1753326599237207115, 1182344947316648510539, 2362936568034059813963, 3543528188751471117387, 4724119809468882420811, 5904711430186293724235, 7085303050903705027659, 9446486292338527634507, 11807669533773350241355, 18891219258077818061899, 20071810878795229365323, 21252402499512640668747, 23613585740947463275595, 24794177361664874579019, 25974768982382285882443, 28335952223817108489291, 30697135465251931096139, 37780685189556398916683, 40141868430991221523531, 42503051672426044130379, 44864234913860866737227, 75559617052513560626251, 76740208673230971929675, 80281983535383205839947, 81462575156100617143371, 94449082983992141481035, 95629674604709552784459, 99171449466861786694731, 100352041087579197998155, 151117480778427884045387, 155839847261297529259083, 160562213744167174472779, 170006946709906464900171, 174729313192776110113867, 179451679675645755327563, 188896412641385045754955, 193618779124254690968651, 226675344504342207464523, 231397710987211852678219, 245564810435820788319307, 250287176918690433533003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 126 (v := 1753326599237207115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 22 (v := 1182344947316648510539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 106 (v := 2362936568034059813963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 112 (v := 3543528188751471117387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 190 (v := 4724119809468882420811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 59 (v := 5904711430186293724235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 133 (v := 7085303050903705027659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 96 (v := 9446486292338527634507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 121 (v := 11807669533773350241355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 97 (v := 18891219258077818061899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 33 (v := 20071810878795229365323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 159 (v := 21252402499512640668747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 14 (v := 23613585740947463275595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 135 (v := 24794177361664874579019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 24 (v := 25974768982382285882443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 152 (v := 28335952223817108489291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 185 (v := 30697135465251931096139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 184 (v := 37780685189556398916683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 145 (v := 40141868430991221523531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 2 (v := 42503051672426044130379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 18 (v := 44864234913860866737227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 46 (v := 75559617052513560626251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 189 (v := 76740208673230971929675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 64 (v := 80281983535383205839947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 113 (v := 81462575156100617143371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 130 (v := 94449082983992141481035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 177 (v := 95629674604709552784459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 109 (v := 99171449466861786694731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 124 (v := 100352041087579197998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 60 (v := 151117480778427884045387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 163 (v := 155839847261297529259083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 63 (v := 160562213744167174472779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 26 (v := 170006946709906464900171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 129 (v := 174729313192776110113867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 181 (v := 179451679675645755327563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 183 (v := 188896412641385045754955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 61 (v := 193618779124254690968651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 151 (v := 226675344504342207464523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 178 (v := 231397710987211852678219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 29 (v := 245564810435820788319307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 131 (v := 250287176918690433533003) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1753326599237207115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1753326599237207115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1753326599237207115 keys moves eq walked)
end BirchLeaf7x5
namespace BirchLeaf7x6
def keys : List Nat := [2329787351540630603, 4724696270221185844299, 9447062753090831057995, 18891795718830121485387, 28336528684569411912779, 37781261650308702340171, 75560193513265864049739, 94449659444744444904523, 151118057239180187468875, 160562790204919477896267, 170007523170658768323659, 179452256136398058751051, 188896989102137349178443, 226675920965094510888011, 245565386896573091742795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 191 (v := 2329787351540630603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 53 (v := 4724696270221185844299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 153 (v := 9447062753090831057995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 139 (v := 18891795718830121485387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 4 (v := 28336528684569411912779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 44 (v := 37781261650308702340171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 94 (v := 75560193513265864049739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 153 (v := 94449659444744444904523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 123 (v := 151118057239180187468875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 117 (v := 160562790204919477896267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 68 (v := 170007523170658768323659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 31 (v := 179452256136398058751051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 41 (v := 188896989102137349178443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 7 (v := 226675920965094510888011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 52 (v := 245565386896573091742795) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1344, [(11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2329787351540630603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2329787351540630603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2329787351540630603 keys moves eq walked)
end BirchLeaf7x6
namespace BirchLeaf7x7
def keys : List Nat := [2906248103844054091, 1183497868821255357515, 2364089489538666660939, 4725272730973489267787, 5905864351690900571211, 7086455972408311874635, 9447639213843134481483, 11808822455277957088331, 18892372179582424908875, 20072963800299836212299, 21253555421017247515723, 23614738662452070122571, 25975921903886892729419, 28337105145321715336267, 30698288386756537943115, 37781838111061005763659, 40143021352495828370507, 42504204593930650977355, 44865387835365473584203, 75560769974018167473227, 76741361594735578776651, 80283136456887812686923, 94450235905496748328011, 95630827526214159631435, 99172602388366393541707, 151118633699932490892363, 153479816941367313499211, 160563366665671781319755, 162924549907106603926603, 170008099631411071747147, 172369282872845894353995, 179452832597150362174539, 181814015838585184781387, 188897565562889652601931, 191258748804324475208779, 226676497425846814311499, 245565963357325395166283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 51 (v := 2906248103844054091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 85 (v := 1183497868821255357515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 163 (v := 2364089489538666660939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 102 (v := 4725272730973489267787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 117 (v := 5905864351690900571211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 186 (v := 7086455972408311874635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 8 (v := 9447639213843134481483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 172 (v := 11808822455277957088331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 173 (v := 18892372179582424908875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 63 (v := 20072963800299836212299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 188 (v := 21253555421017247515723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 41 (v := 23614738662452070122571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 42 (v := 25975921903886892729419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 43 (v := 28337105145321715336267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 29 (v := 30698288386756537943115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 86 (v := 37781838111061005763659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 180 (v := 40143021352495828370507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 50 (v := 42504204593930650977355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 44 (v := 44865387835365473584203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 140 (v := 75560769974018167473227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 34 (v := 76741361594735578776651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 118 (v := 80283136456887812686923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 175 (v := 94450235905496748328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 191 (v := 95630827526214159631435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 126 (v := 99172602388366393541707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 174 (v := 151118633699932490892363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 82 (v := 153479816941367313499211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 163 (v := 160563366665671781319755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 148 (v := 162924549907106603926603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 102 (v := 170008099631411071747147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 152 (v := 172369282872845894353995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 69 (v := 179452832597150362174539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 180 (v := 181814015838585184781387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 82 (v := 188897565562889652601931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 50 (v := 191258748804324475208779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 52 (v := 226676497425846814311499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 73 (v := 245565963357325395166283) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (1104, [(11, 12)]), (1360, [(11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2906248103844054091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2906248103844054091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2906248103844054091 keys moves eq walked)
end BirchLeaf7x7
