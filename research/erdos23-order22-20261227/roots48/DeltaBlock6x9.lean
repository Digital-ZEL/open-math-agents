import Batch001
import Batch003
import Batch014
import Batch015
import Batch019
import Batch020
import Batch026
import Batch047
import Batch048
import Batch054
import Batch055
import Batch057
import Batch058
import Batch071
import Batch072
import Batch079
import Batch081
import Batch082
import Batch094
import Batch095
import Batch100
import Batch101
import Batch102
import Batch110
import Batch111
import Batch112
import Batch119
import Batch120
import Batch121
import Batch122
import Batch136
import Batch137
import Batch141
import Batch142
import Batch148
import Batch151
import Batch152
import Batch156
import Batch158
import Batch159
import Batch230
import Batch231
import Batch242
import Batch254
import Batch265
import Batch266
import Batch271
import Batch275
import Batch281
import Batch282
import Batch283
import Batch288
import Batch293
import Batch297
import Batch298
import Batch299
import Batch300
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x6
def keys : List Nat := [1758374318591378507, 1182349995036002681931, 2362941615753413985355, 3543533236470825288779, 9446491340057881805899, 10627082960775293109323, 11807674581492704412747, 18891224305797172233291, 20071815926514583536715, 21252407547231994840139, 28335957271536462660683, 29516548892253873964107, 30697140512971285267531, 37780690237275753088075, 38961281857993164391499, 40141873478710575694923, 47225423203015043515467, 48406014823732454818891, 49586606444449866122315, 56670156168754333942859, 57850747789471745246283, 59031339410189156549707, 66114889134493624370251, 67295480755211035673675, 68476072375928446977099, 151117485826147238216779, 160562218791886528644171, 170006951757625819071563, 179451684723365109498955, 188896417689104399926347, 198341150654843690353739, 207785883620582980781131, 217230616586322271208523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 131 (v := 1758374318591378507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 27 (v := 1182349995036002681931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 108 (v := 2362941615753413985355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 115 (v := 3543533236470825288779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 98 (v := 9446491340057881805899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 173 (v := 10627082960775293109323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 122 (v := 11807674581492704412747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 99 (v := 18891224305797172233291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 35 (v := 20071815926514583536715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 161 (v := 21252407547231994840139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 154 (v := 28335957271536462660683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 36 (v := 29516548892253873964107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 186 (v := 30697140512971285267531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 188 (v := 37780690237275753088075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 185 (v := 38961281857993164391499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 147 (v := 40141873478710575694923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 62 (v := 47225423203015043515467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 55 (v := 48406014823732454818891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 34 (v := 49586606444449866122315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 45 (v := 56670156168754333942859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 26 (v := 57850747789471745246283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 173 (v := 59031339410189156549707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 17 (v := 66114889134493624370251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 72 (v := 67295480755211035673675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 148 (v := 68476072375928446977099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 65 (v := 151117485826147238216779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 65 (v := 160562218791886528644171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 28 (v := 170006951757625819071563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 183 (v := 179451684723365109498955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 187 (v := 188896417689104399926347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 156 (v := 198341150654843690353739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 147 (v := 207785883620582980781131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 76 (v := 217230616586322271208523) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (944, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1758374318591378507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1758374318591378507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1758374318591378507 keys moves eq walked)
end DeltaLeaf6x6
namespace DeltaLeaf6x7
def keys : List Nat := [2046604694743090251, 1182638225412154393675, 2363229846129565697099, 9446779570434033517643, 10627371191151444821067, 11807962811868856124491, 18891512536173323945035, 20072104156890735248459, 21252695777608146551883, 28336245501912614372427, 29516837122630025675851, 30697428743347436979275, 37780978467651904799819, 38961570088369316103243, 40142161709086727406667, 47225711433391195227211, 48406303054108606530635, 49586894674826017834059, 56670444399130485654603, 57851036019847896958027, 59031627640565308261451, 66115177364869776081995, 67295768985587187385419, 68476360606304598688843, 151117774056523389928523, 160562507022262680355915, 170007239988001970783307, 179451972953741261210699, 188896705919480551638091, 198341438885219842065483, 207786171850959132492875, 217230904816698422920267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 141 (v := 2046604694743090251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 36 (v := 1182638225412154393675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 116 (v := 2363229846129565697099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 108 (v := 9446779570434033517643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 180 (v := 10627371191151444821067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 130 (v := 11807962811868856124491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 102 (v := 18891512536173323945035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 38 (v := 20072104156890735248459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 163 (v := 21252695777608146551883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 164 (v := 28336245501912614372427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 43 (v := 29516837122630025675851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 1 (v := 30697428743347436979275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 4 (v := 37780978467651904799819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 188 (v := 38961570088369316103243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 153 (v := 40142161709086727406667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 71 (v := 47225711433391195227211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 57 (v := 48406303054108606530635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 41 (v := 49586894674826017834059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 48 (v := 56670444399130485654603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 29 (v := 57851036019847896958027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 175 (v := 59031627640565308261451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 27 (v := 66115177364869776081995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 74 (v := 67295768985587187385419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 155 (v := 68476360606304598688843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 73 (v := 151117774056523389928523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 73 (v := 160562507022262680355915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 31 (v := 170007239988001970783307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 191 (v := 179451972953741261210699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 1 (v := 188896705919480551638091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 163 (v := 198341438885219842065483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 150 (v := 207786171850959132492875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 84 (v := 217230904816698422920267) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (176, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (432, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (688, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (816, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2046604694743090251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2046604694743090251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2046604694743090251 keys moves eq walked)
end DeltaLeaf6x7
namespace DeltaLeaf6x8
def keys : List Nat := [4640678080108495947, 9449373643819398923339, 18894106609558689350731, 37783572541037270205515, 56673038472515851060299, 151120368129908755334219, 170009834061387336189003, 188899299992865917043787, 207788765924344497898571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 19 (v := 4640678080108495947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 136 (v := 9449373643819398923339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 102 (v := 18894106609558689350731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 23 (v := 37783572541037270205515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 115 (v := 56673038472515851060299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 134 (v := 151120368129908755334219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 29 (v := 170009834061387336189003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 11 (v := 188899299992865917043787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 23 (v := 207788765924344497898571) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (896, [(11, 12)])]
theorem walked : RowMask.check 4640678080108495947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4640678080108495947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4640678080108495947 keys moves eq walked)
end DeltaLeaf6x8
namespace DeltaLeaf6x9
def keys : List Nat := [5217138832411919435, 1185808759549823222859, 2366400380267234526283, 9449950104571702346827, 10630541725289113650251, 11811133346006524953675, 18894683070310992774219, 20075274691028404077643, 21255866311745815381067, 28339416036050283201611, 30700599277485105808459, 37784149001789573629003, 38964740622506984932427, 40145332243224396235851, 47228881967528864056395, 49590065208963686663243, 56673614933268154483787, 57854206553985565787211, 59034798174702977090635, 66118347899007444911179, 68479531140442267518027, 151120944590661058757707, 153482127832095881364555, 170010410522139639612491, 172371593763574462219339, 188899876453618220467275, 191261059695053043074123, 207789342385096801322059, 210150525626531623928907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 70 (v := 5217138832411919435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 0 (v := 1185808759549823222859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 119 (v := 2366400380267234526283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 169 (v := 9449950104571702346827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 79 (v := 10630541725289113650251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 100 (v := 11811133346006524953675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 151 (v := 18894683070310992774219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 125 (v := 20075274691028404077643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 94 (v := 21255866311745815381067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 156 (v := 28339416036050283201611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 107 (v := 30700599277485105808459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 69 (v := 37784149001789573629003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 35 (v := 38964740622506984932427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 74 (v := 40145332243224396235851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 35 (v := 47228881967528864056395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 126 (v := 49590065208963686663243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 131 (v := 56673614933268154483787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 47 (v := 57854206553985565787211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 13 (v := 59034798174702977090635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 104 (v := 66118347899007444911179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 9 (v := 68479531140442267518027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 184 (v := 151120944590661058757707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 140 (v := 153482127832095881364555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 77 (v := 170010410522139639612491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 3 (v := 172371593763574462219339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 55 (v := 188899876453618220467275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 87 (v := 191261059695053043074123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 36 (v := 207789342385096801322059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 44 (v := 210150525626531623928907) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (656, [(11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (912, [(11, 12)]), (944, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2656, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2912, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 5217138832411919435 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5217138832411919435) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5217138832411919435 keys moves eq walked)
end DeltaLeaf6x9
