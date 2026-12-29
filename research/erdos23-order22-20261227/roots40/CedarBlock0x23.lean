import Batch006
import Batch012
import Batch016
import Batch022
import Batch027
import Batch032
import Batch033
import Batch042
import Batch050
import Batch056
import Batch059
import Batch062
import Batch074
import Batch080
import Batch083
import Batch086
import Batch097
import Batch100
import Batch103
import Batch104
import Batch114
import Batch115
import Batch119
import Batch120
import Batch129
import Batch138
import Batch141
import Batch167
import Batch171
import Batch173
import Batch180
import Batch188
import Batch191
import Batch214
import Batch216
import Batch219
import Batch222
import Batch234
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch252
import Batch256
import Batch258
import Batch260
import Batch261
import Batch267
import Batch270
import Batch271
import Batch276
import Batch278
import Batch279
import Batch285
import Batch291
import Batch306
import Batch309
import Batch312
import Batch314
import Batch315
import Batch324
import Batch326
import Group00
import Group01
import Group02
import Group03
import Group05
import Group06
import Group07
import Group12
import Group13
import Group14
import Group15
import Group21
import Group22
import Group23
import Group24
import Group28
import Group29
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf0x20
def keys : List Nat := [14998273465324078155, 2376181514900146685003, 4737364756334969291851, 9459731239204614505547, 11820914480639437112395, 37793930136422485787723, 42516296619292131001419, 47238663102161776215115, 113351793862336809206859, 118074160345206454420555, 122796526828076099634251, 151130725725293970916427, 155853092208163616130123, 188909657588251132625995, 193632024071120777839691, 264467521314165456045131, 269189887797035101258827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 23 (v := 14998273465324078155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 85 (v := 2376181514900146685003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 174 (v := 4737364756334969291851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 122 (v := 9459731239204614505547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 134 (v := 11820914480639437112395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 148 (v := 37793930136422485787723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 56 (v := 42516296619292131001419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 110 (v := 47238663102161776215115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 19 (v := 113351793862336809206859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 58 (v := 118074160345206454420555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 8 (v := 122796526828076099634251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 109 (v := 151130725725293970916427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 45 (v := 155853092208163616130123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 111 (v := 188909657588251132625995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 84 (v := 193632024071120777839691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 159 (v := 264467521314165456045131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 17 (v := 269189887797035101258827) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1216, [(9, 10)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)])]
theorem walked : RowMask.check 14998273465324078155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14998273465324078155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14998273465324078155 keys moves eq walked)
end CedarLeaf0x20
namespace CedarLeaf0x21
def keys : List Nat := [15574734217627501643, 1196166354935038805067, 2376757975652450108491, 3557349596369861411915, 4737941217087272715339, 7099124458522095322187, 9460307699956917929035, 10640899320674329232459, 11821490941391740535883, 13002082562109151839307, 37794506597174789211211, 38975098217892200514635, 42516873080044434424907, 47239239562914079638603, 48419831183631490942027, 113352370323089112630347, 114532961943806523933771, 118074736805958757844043, 122797103288828403057739, 123977694909545814361163, 151131302186046274339915, 155853668668915919553611, 188910234049003436049483, 193632600531873081263179, 264468097774917759468619, 269190464257787404682315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 40 (v := 15574734217627501643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 47 (v := 1196166354935038805067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 29 (v := 2376757975652450108491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 17 (v := 3557349596369861411915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 76 (v := 4737941217087272715339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 2 (v := 7099124458522095322187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 0 (v := 9460307699956917929035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 48 (v := 10640899320674329232459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 88 (v := 11821490941391740535883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 29 (v := 13002082562109151839307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 93 (v := 37794506597174789211211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 47 (v := 38975098217892200514635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 41 (v := 42516873080044434424907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 33 (v := 47239239562914079638603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 60 (v := 48419831183631490942027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 71 (v := 113352370323089112630347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 1 (v := 114532961943806523933771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 25 (v := 118074736805958757844043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 49 (v := 122797103288828403057739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 61 (v := 123977694909545814361163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 31 (v := 151131302186046274339915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 88 (v := 155853668668915919553611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 78 (v := 188910234049003436049483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 39 (v := 193632600531873081263179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 60 (v := 264468097774917759468619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 64 (v := 269190464257787404682315) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(9, 10)]), (1216, [(9, 10)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)])]
theorem walked : RowMask.check 15574734217627501643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15574734217627501643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15574734217627501643 keys moves eq walked)
end CedarLeaf0x21
namespace CedarLeaf0x22
def keys : List Nat := [18457037979144619083, 37797388900936306328651, 75576320763893468038219, 151134184489807791457355, 226692048215722114876491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 134 (v := 18457037979144619083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 46 (v := 37797388900936306328651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 61 (v := 75576320763893468038219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 13 (v := 151134184489807791457355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 138 (v := 226692048215722114876491) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18457037979144619083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18457037979144619083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18457037979144619083 keys moves eq walked)
end CedarLeaf0x22
namespace CedarLeaf0x23
def keys : List Nat := [18745268355296330827, 609041078714001982539, 1199336889072707634251, 2379928509790118937675, 3560520130507530241099, 4741111751224941544523, 7102294992659764151371, 9463478234094586758219, 10644069854811998061643, 11824661475529409365067, 13005253096246820668491, 18908211199833877185611, 20088802820551288489035, 21269394441268699792459, 22449986061986111095883, 28352944165573167613003, 29533535786290578916427, 30714127407007990219851, 31894719027725401523275, 37797677131312458040395, 38387972941671163692107, 38978268752029869343819, 42520043614182103254091, 47242410097051748467787, 48423001717769159771211, 75576608994269619749963, 76166904804628325401675, 76757200614987031053387, 80298975477139264963659, 85021341960008910177355, 86201933580726321480779, 113355540857226781459531, 114536132477944192762955, 151134472720183943169099, 152315064340901354472523, 153495655961618765775947, 154676247582336177079371, 155856839203053588382795, 158218022444488410989643, 160579205685923233596491, 161759797306640644899915, 162940388927358056203339, 164120980548075467506763, 170023938651662524023883, 171204530272379935327307, 172385121893097346630731, 173565713513814757934155, 179468671617401814451275, 180649263238119225754699, 181829854858836637058123, 183010446479554048361547, 226692336446098266588235, 227872928066815677891659, 231414702928967911801931, 236137069411837557015627, 237317661032554968319051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 168 (v := 18745268355296330827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 113 (v := 609041078714001982539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 75 (v := 1199336889072707634251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 150 (v := 2379928509790118937675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 165 (v := 3560520130507530241099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 41 (v := 4741111751224941544523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 161 (v := 7102294992659764151371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 178 (v := 9463478234094586758219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 22 (v := 10644069854811998061643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 170 (v := 11824661475529409365067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 99 (v := 13005253096246820668491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 190 (v := 18908211199833877185611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 69 (v := 20088802820551288489035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 168 (v := 21269394441268699792459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 0 (v := 22449986061986111095883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 47 (v := 28352944165573167613003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 173 (v := 29533535786290578916427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 65 (v := 30714127407007990219851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 186 (v := 31894719027725401523275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 71 (v := 37797677131312458040395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 73 (v := 38387972941671163692107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 110 (v := 38978268752029869343819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 109 (v := 42520043614182103254091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 164 (v := 47242410097051748467787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 101 (v := 48423001717769159771211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 94 (v := 75576608994269619749963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 74 (v := 76166904804628325401675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 80 (v := 76757200614987031053387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 162 (v := 80298975477139264963659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 116 (v := 85021341960008910177355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 44 (v := 86201933580726321480779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 72 (v := 113355540857226781459531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 144 (v := 114536132477944192762955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 47 (v := 151134472720183943169099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 6 (v := 152315064340901354472523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 99 (v := 153495655961618765775947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 61 (v := 154676247582336177079371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 80 (v := 155856839203053588382795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 4 (v := 158218022444488410989643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 72 (v := 160579205685923233596491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 170 (v := 161759797306640644899915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 43 (v := 162940388927358056203339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 14 (v := 164120980548075467506763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 56 (v := 170023938651662524023883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 23 (v := 171204530272379935327307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 32 (v := 172385121893097346630731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 156 (v := 173565713513814757934155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 160 (v := 179468671617401814451275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 66 (v := 180649263238119225754699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 3 (v := 181829854858836637058123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 86 (v := 183010446479554048361547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 171 (v := 226692336446098266588235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 0 (v := 227872928066815677891659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 31 (v := 231414702928967911801931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 177 (v := 236137069411837557015627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 107 (v := 237317661032554968319051) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (648, [(11, 12)]), (664, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1048, [(11, 12)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1544, [(11, 12)]), (1560, [(11, 12)]), (1600, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 10), (10, 11), (11, 12)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (1672, [(11, 12)]), (1680, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (1688, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 18745268355296330827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18745268355296330827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18745268355296330827 keys moves eq walked)
end CedarLeaf0x23
