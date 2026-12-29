import Batch005
import Batch006
import Batch007
import Batch016
import Batch022
import Batch032
import Batch033
import Batch042
import Batch050
import Batch051
import Batch059
import Batch075
import Batch083
import Batch088
import Batch092
import Batch114
import Batch129
import Batch166
import Batch167
import Batch173
import Batch180
import Batch181
import Batch188
import Batch197
import Batch203
import Batch213
import Batch233
import Batch234
import Batch235
import Batch243
import Batch248
import Batch252
import Batch256
import Batch267
import Batch271
import Batch273
import Batch274
import Batch285
import Batch305
import Batch306
import Batch307
import Batch312
import Batch314
import Batch315
import Batch318
import Batch319
import Batch324
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group12
import Group13
import Group14
import Group17
import Group18
import Group19
import Group21
import Group22
import Group23
import Group25
import Group28
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf2x19
def keys : List Nat := [12683573064274216011, 2373866814499096822859, 4735050055933919429707, 7096233297368742036555, 9457416538803564643403, 11818599780238387250251, 37791615436021435925579, 42513981918891081139275, 75570547298978597635147, 80292913781848242848843, 85015280264717888062539, 113349479161935759344715, 151128411024892921054283, 160573143990632211481675, 188907342887850082763851, 226686274750807244473419, 236131007716546534900811, 264465206613764406182987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 97 (v := 12683573064274216011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 11 (v := 2373866814499096822859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 114 (v := 4735050055933919429707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 79 (v := 7096233297368742036555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 43 (v := 9457416538803564643403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 81 (v := 11818599780238387250251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 45 (v := 37791615436021435925579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 9 (v := 42513981918891081139275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 76 (v := 75570547298978597635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 71 (v := 80292913781848242848843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 39 (v := 85015280264717888062539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 136 (v := 113349479161935759344715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 191 (v := 151128411024892921054283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 35 (v := 160573143990632211481675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 16 (v := 188907342887850082763851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 167 (v := 226686274750807244473419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 161 (v := 236131007716546534900811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 101 (v := 264465206613764406182987) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(11, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (9, 12), (10, 12)]), (288, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (9, 12), (10, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (9, 12), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (7, 8), (11, 12)])]
theorem walked : RowMask.check 12683573064274216011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12683573064274216011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12683573064274216011 keys moves eq walked)
end CedarLeaf2x19
namespace CedarLeaf2x20
def keys : List Nat := [13260033816577639499, 1193851654533988942923, 2374443275251400246347, 3555034895968811549771, 4735626516686222853195, 5916218137403634156619, 7096809758121045460043, 9457992999555868066891, 11819176240990690673739, 37792191896773739349067, 38972783517491150652491, 42514558379643384562763, 43695150000360795866187, 75571123759730901058635, 76751715380448312362059, 80293490242600546272331, 81474081863317957575755, 85015856725470191486027, 113350055622688062768203, 114530647243405474071627, 118072422105557707981899, 119253013726275119285323, 151128987485645224477771, 160573720451384514905163, 188907919348602386187339, 226686851211559547896907, 236131584177298838324299, 264465783074516709606475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 29 (v := 13260033816577639499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 38 (v := 1193851654533988942923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 19 (v := 2374443275251400246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 8 (v := 3555034895968811549771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 65 (v := 4735626516686222853195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 34 (v := 5916218137403634156619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 88 (v := 7096809758121045460043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 90 (v := 9457992999555868066891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 83 (v := 11819176240990690673739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 85 (v := 37792191896773739349067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 42 (v := 38972783517491150652491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 33 (v := 42514558379643384562763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 70 (v := 43695150000360795866187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 62 (v := 75571123759730901058635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 24 (v := 76751715380448312362059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 5 (v := 80293490242600546272331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 47 (v := 81474081863317957575755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 86 (v := 85015856725470191486027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 68 (v := 113350055622688062768203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 0 (v := 114530647243405474071627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 23 (v := 118072422105557707981899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 41 (v := 119253013726275119285323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 23 (v := 151128987485645224477771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 91 (v := 160573720451384514905163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 72 (v := 188907919348602386187339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 19 (v := 226686851211559547896907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 14 (v := 236131584177298838324299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 58 (v := 264465783074516709606475) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(3, 4), (6, 7), (9, 11), (10, 12)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (9, 12), (10, 12)]), (272, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (9, 12), (10, 12)]), (288, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (9, 12), (10, 12)]), (304, [(3, 4), (6, 7), (9, 11), (10, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(3, 4), (6, 7), (9, 11), (10, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (9, 12), (10, 12)]), (1296, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (9, 12), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 13260033816577639499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13260033816577639499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13260033816577639499 keys moves eq walked)
end CedarLeaf2x20
namespace CedarLeaf2x21
def keys : List Nat := [18448180587308450891, 75576311906501631870027, 151134175632415955289163, 226692039358330278708299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 116 (v := 18448180587308450891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 43 (v := 75576311906501631870027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 187 (v := 151134175632415955289163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 120 (v := 226692039358330278708299) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18448180587308450891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18448180587308450891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18448180587308450891 keys moves eq walked)
end CedarLeaf2x21
namespace CedarLeaf2x22
def keys : List Nat := [19024641339611874379, 1199616262057023177803, 2380207882774434481227, 4741391124209257088075, 7102574365644079694923, 18908490572818192729163, 21269673814253015336011, 23630857055687837942859, 25992040297122660549707, 75576888367253935293515, 76757479987971346596939, 80299254850123580507211, 94466354298732516148299, 99188720781602161361995, 151134752093168258712651, 153495935334603081319499, 155857118576037903926347, 158218301817472726533195, 170024218024646839567435, 172385401266081662174283, 174746584507516484781131, 177107767748951307387979, 226692615819082582131787, 231414982301952227345483, 245582081750561162986571, 250304448233430808200267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 182 (v := 19024641339611874379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 89 (v := 1199616262057023177803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 163 (v := 2380207882774434481227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 52 (v := 4741391124209257088075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 173 (v := 7102574365644079694923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 9 (v := 18908490572818192729163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 177 (v := 21269673814253015336011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 151 (v := 23630857055687837942859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 185 (v := 25992040297122660549707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 106 (v := 75576888367253935293515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 87 (v := 76757479987971346596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 172 (v := 80299254850123580507211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 145 (v := 94466354298732516148299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 117 (v := 99188720781602161361995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 61 (v := 151134752093168258712651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 112 (v := 153495935334603081319499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 91 (v := 155857118576037903926347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 16 (v := 158218301817472726533195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 67 (v := 170024218024646839567435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 41 (v := 172385401266081662174283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 45 (v := 174746584507516484781131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 146 (v := 177107767748951307387979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 183 (v := 226692615819082582131787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 40 (v := 231414982301952227345483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 65 (v := 245582081750561162986571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 182 (v := 250304448233430808200267) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (128, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (160, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1104, [(11, 12)]), (1152, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2176, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (2208, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3200, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (3264, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3520, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19024641339611874379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19024641339611874379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19024641339611874379 keys moves eq walked)
end CedarLeaf2x22
namespace CedarLeaf2x23
def keys : List Nat := [20754023596522144843, 4743120506466167358539, 9465486989335812572235, 18910219955075102999627, 75578617749510845563979, 80300984232380490777675, 85023350715250135991371, 94468083680989426418763, 151136481475425168983115, 160581214441164459410507, 170025947406903749837899, 226694345201339492402251, 236139078167078782829643, 245583811132818073257035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 64 (v := 20754023596522144843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 116 (v := 4743120506466167358539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 59 (v := 9465486989335812572235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 65 (v := 18910219955075102999627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 173 (v := 75578617749510845563979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 40 (v := 80300984232380490777675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 154 (v := 85023350715250135991371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 176 (v := 94468083680989426418763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 130 (v := 151136481475425168983115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 140 (v := 160581214441164459410507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 120 (v := 170025947406903749837899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 49 (v := 226694345201339492402251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 20 (v := 236139078167078782829643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 90 (v := 245583811132818073257035) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 20754023596522144843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20754023596522144843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20754023596522144843 keys moves eq walked)
end CedarLeaf2x23
