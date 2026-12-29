import Batch006
import Batch007
import Batch012
import Batch016
import Batch022
import Batch023
import Batch028
import Batch033
import Batch042
import Batch043
import Batch050
import Batch051
import Batch054
import Batch056
import Batch059
import Batch060
import Batch062
import Batch075
import Batch080
import Batch083
import Batch084
import Batch086
import Batch097
import Batch101
import Batch103
import Batch105
import Batch115
import Batch116
import Batch119
import Batch120
import Batch129
import Batch130
import Batch138
import Batch139
import Batch141
import Batch167
import Batch168
import Batch171
import Batch173
import Batch180
import Batch181
import Batch188
import Batch189
import Batch190
import Batch191
import Batch214
import Batch216
import Batch235
import Batch236
import Batch241
import Batch243
import Batch245
import Batch248
import Batch252
import Batch256
import Batch260
import Batch267
import Batch268
import Batch270
import Batch271
import Batch276
import Batch277
import Batch279
import Batch306
import Batch307
import Batch309
import Batch312
import Batch314
import Batch315
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf0x24
def keys : List Nat := [19033498731448042571, 1199625119448859345995, 2380216740166270649419, 4741399981601093256267, 7102583223035915863115, 9463766464470738469963, 11824949705905561076811, 18908499430210028897355, 21269682671644851504203, 28353232395949319324747, 30714415637384141931595, 37797965361688609752139, 38978556982406021055563, 42520331844558254965835, 47242698327427900179531, 75576897224645771461707, 76757488845363182765131, 80299263707515416675403, 85021630190385061889099, 113355829087602933171275, 151134760950560094880843, 153495944191994917487691, 155857127433429740094539, 158218310674864562701387, 160579493916299385308235, 162940677157734207915083, 170024226882038675735627, 172385410123473498342475, 179468959847777966163019, 181830143089212788769867, 226692624676474418299979, 231414991159344063513675, 236137357642213708727371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 186 (v := 19033498731448042571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 93 (v := 1199625119448859345995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 167 (v := 2380216740166270649419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 56 (v := 4741399981601093256267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 177 (v := 7102583223035915863115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 190 (v := 9463766464470738469963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 181 (v := 11824949705905561076811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 12 (v := 18908499430210028897355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 179 (v := 21269682671644851504203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 58 (v := 28353232395949319324747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 74 (v := 30714415637384141931595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 84 (v := 37797965361688609752139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 122 (v := 38978556982406021055563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 119 (v := 42520331844558254965835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 172 (v := 47242698327427900179531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 110 (v := 75576897224645771461707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 91 (v := 76757488845363182765131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 176 (v := 80299263707515416675403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 121 (v := 85021630190385061889099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 75 (v := 113355829087602933171275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 65 (v := 151134760950560094880843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 116 (v := 153495944191994917487691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 95 (v := 155857127433429740094539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 20 (v := 158218310674864562701387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 84 (v := 160579493916299385308235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 54 (v := 162940677157734207915083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 70 (v := 170024226882038675735627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 43 (v := 172385410123473498342475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 171 (v := 179468959847777966163019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 12 (v := 181830143089212788769867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 187 (v := 226692624676474418299979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 44 (v := 231414991159344063513675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 182 (v := 236137357642213708727371) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (656, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1168, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1552, [(11, 12)]), (1600, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 10), (10, 11), (11, 12)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (1680, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19033498731448042571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19033498731448042571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19033498731448042571 keys moves eq walked)
end CedarLeaf0x24
namespace CedarLeaf0x25
def keys : List Nat := [20762880988358313035, 9465495846727648740427, 18910228812466939167819, 28354961778206229595211, 37799694743945520022603, 47244427709684810449995, 75578626606902681732171, 85023359572641972159563, 113357558469859843441739, 151136490332817005151307, 160581223298556295578699, 170025956264295586006091, 179470689230034876433483, 226694354058731328570443, 236139087024470618997835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 81 (v := 20762880988358313035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 73 (v := 9465495846727648740427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 77 (v := 18910228812466939167819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 123 (v := 28354961778206229595211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 152 (v := 37799694743945520022603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 36 (v := 47244427709684810449995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 190 (v := 75578626606902681732171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 165 (v := 85023359572641972159563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 103 (v := 113357558469859843441739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 147 (v := 151136490332817005151307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 154 (v := 160581223298556295578699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 132 (v := 170025956264295586006091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 39 (v := 179470689230034876433483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 66 (v := 226694354058731328570443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 31 (v := 236139087024470618997835) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(1664, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 20762880988358313035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20762880988358313035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20762880988358313035 keys moves eq walked)
end CedarLeaf0x25
namespace CedarLeaf0x26
def keys : List Nat := [23068723997572006987, 9467801689736862434379, 18912534655476152861771, 37802000586954733716555, 47246733552694024143947, 75580932449911895426123, 85025665415651185853515, 113359864312869057135691, 151138796175826218845259, 170028262107304799700043, 226696659901740542264395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 165 (v := 23068723997572006987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 148 (v := 9467801689736862434379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 144 (v := 18912534655476152861771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 26 (v := 37802000586954733716555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 96 (v := 47246733552694024143947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 79 (v := 75580932449911895426123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 19 (v := 85025665415651185853515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 136 (v := 113359864312869057135691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 34 (v := 151138796175826218845259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 2 (v := 170028262107304799700043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 143 (v := 226696659901740542264395) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 23068723997572006987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23068723997572006987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23068723997572006987 keys moves eq walked)
end CedarLeaf0x26
namespace CedarLeaf0x27
def keys : List Nat := [23356954373723718731, 613652764732429370443, 1203948575091135022155, 2384540195808546325579, 3565131816525957629003, 4745723437243368932427, 7106906678678191539275, 9468089920113014146123, 10058385730471719797835, 10648681540830425449547, 11829273161547836752971, 13009864782265248056395, 18912822885852304573515, 20093414506569715876939, 21274006127287127180363, 22454597748004538483787, 28357555851591595000907, 29538147472309006304331, 30718739093026417607755, 31899330713743828911179, 37802288817330885428299, 38392584627689591080011, 38982880438048296731723, 42524655300200530641995, 47247021783070175855691, 47837317593428881507403, 48427613403787587159115, 75581220680288047137867, 76171516490646752789579, 76761812301005458441291, 80303587163157692351563, 85025953646027337565259, 85616249456386043216971, 86206545266744748868683, 113360152543245208847435, 114540744163962620150859, 151139084406202370557003, 152319676026919781860427, 153500267647637193163851, 154680859268354604467275, 155861450889072015770699, 158222634130506838377547, 170028550337680951411787, 171209141958398362715211, 172389733579115774018635, 173570325199833185322059, 226696948132116693976139, 227877539752834105279563, 231419314614986339189835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 185 (v := 23356954373723718731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 156 (v := 613652764732429370443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 160 (v := 1203948575091135022155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 88 (v := 2384540195808546325579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 31 (v := 3565131816525957629003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 191 (v := 4745723437243368932427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 63 (v := 7106906678678191539275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 161 (v := 9468089920113014146123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 81 (v := 10058385730471719797835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 64 (v := 10648681540830425449547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 63 (v := 11829273161547836752971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 130 (v := 13009864782265248056395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 164 (v := 18912822885852304573515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 103 (v := 20093414506569715876939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 40 (v := 21274006127287127180363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 21 (v := 22454597748004538483787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 179 (v := 28357555851591595000907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 9 (v := 29538147472309006304331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 130 (v := 30718739093026417607755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 17 (v := 31899330713743828911179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 41 (v := 37802288817330885428299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 109 (v := 38392584627689591080011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 165 (v := 38982880438048296731723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 25 (v := 42524655300200530641995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 103 (v := 47247021783070175855691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 34 (v := 47837317593428881507403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 117 (v := 48427613403787587159115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 98 (v := 75581220680288047137867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 88 (v := 76171516490646752789579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 117 (v := 76761812301005458441291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 111 (v := 80303587163157692351563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 27 (v := 85025953646027337565259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 109 (v := 85616249456386043216971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 55 (v := 86206545266744748868683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 143 (v := 113360152543245208847435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 146 (v := 114540744163962620150859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 54 (v := 151139084406202370557003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 47 (v := 152319676026919781860427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 150 (v := 153500267647637193163851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 80 (v := 154680859268354604467275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 152 (v := 155861450889072015770699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 34 (v := 158222634130506838377547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 22 (v := 170028550337680951411787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 43 (v := 171209141958398362715211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 61 (v := 172389733579115774018635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 164 (v := 173570325199833185322059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 161 (v := 226696948132116693976139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 13 (v := 227877539752834105279563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 91 (v := 231419314614986339189835) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (664, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1544, [(0, 9), (1, 8), (2, 12), (3, 12), (4, 5), (5, 11), (6, 10), (7, 12), (8, 9), (10, 11)]), (1560, [(11, 12)]), (1600, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 10), (10, 11), (11, 12)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 9), (9, 11), (10, 12)]), (1672, [(11, 12)]), (1680, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 9), (9, 11), (10, 12)]), (1688, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 23356954373723718731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23356954373723718731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23356954373723718731 keys moves eq walked)
end CedarLeaf0x27
