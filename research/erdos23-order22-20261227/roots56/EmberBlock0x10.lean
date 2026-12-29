import Batch001
import Batch002
import Batch003
import Batch014
import Batch019
import Batch020
import Batch026
import Batch030
import Batch037
import Batch040
import Batch041
import Batch045
import Batch047
import Batch048
import Batch057
import Batch058
import Batch063
import Batch064
import Batch068
import Batch071
import Batch072
import Batch079
import Batch087
import Batch090
import Batch095
import Batch111
import Batch112
import Batch120
import Batch121
import Batch122
import Batch125
import Batch127
import Batch132
import Batch133
import Batch136
import Batch137
import Batch142
import Batch163
import Batch164
import Batch172
import Batch178
import Batch179
import Batch183
import Batch195
import Batch196
import Batch199
import Batch200
import Batch202
import Batch204
import Batch230
import Batch231
import Batch242
import Batch254
import Batch255
import Batch259
import Batch265
import Batch266
import Batch276
import Batch282
import Batch283
import Batch288
import Batch293
import Batch294
import Batch296
import Batch303
import Batch317
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x6
def keys : List Nat := [2329786258471453771, 4724696269128116667467, 9447062751997761881163, 18891795717737052308555, 28336528683476342735947, 37781261649215633163339, 47225994614954923590731, 75560193512172794872907, 94449659443651375727691, 151118057238087118292043, 160562790203826408719435, 170007523169565699146827, 179452256135304989574219, 188896989101044280001611, 198341722066783570429003, 226675920964001441711179, 245565386895480022565963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 189 (v := 2329786258471453771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 52 (v := 4724696269128116667467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 151 (v := 9447062751997761881163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 137 (v := 18891795717737052308555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 2 (v := 28336528683476342735947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 42 (v := 37781261649215633163339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 96 (v := 47225994614954923590731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 92 (v := 75560193512172794872907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 151 (v := 94449659443651375727691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 121 (v := 151118057238087118292043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 115 (v := 160562790203826408719435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 66 (v := 170007523169565699146827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 29 (v := 179452256135304989574219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 39 (v := 188896989101044280001611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 188 (v := 198341722066783570429003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 5 (v := 226675920964001441711179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 50 (v := 245565386895480022565963) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 2329786258471453771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2329786258471453771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2329786258471453771 keys moves eq walked)
end EmberLeaf0x6
namespace EmberLeaf0x7
def keys : List Nat := [2906247010774877259, 1183497867728186180683, 2364089488445597484107, 4725272729880420090955, 5905864350597831394379, 7086455971315242697803, 9447639212750065304651, 11808822454184887911499, 14170005695619710518347, 16531188937054533125195, 18892372178489355732043, 20072963799206767035467, 23614738661359000945739, 28337105144228646159435, 37781838109967936586827, 38962429730685347890251, 40143021351402759193675, 42504204592837581800523, 44865387834272404407371, 47226571075707227014219, 49587754317142049621067, 75560769972925098296395, 76741361593642509599819, 80283136455794743510091, 94450235904403679151179, 95630827525121090454603, 99172602387273324364875, 151118633698839421715531, 153479816940274244322379, 160563366664578712142923, 162924549906013534749771, 170008099630318002570315, 179452832596057292997707, 188897565561796583425099, 191258748803231406031947, 198342298527535873852491, 200703481768970696459339, 226676497424753745134667, 245565963356232325989451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 50 (v := 2906247010774877259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 84 (v := 1183497867728186180683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 162 (v := 2364089488445597484107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 101 (v := 4725272729880420090955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 116 (v := 5905864350597831394379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 185 (v := 7086455971315242697803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 7 (v := 9447639212750065304651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 171 (v := 11808822454184887911499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 175 (v := 14170005695619710518347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 72 (v := 16531188937054533125195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 172 (v := 18892372178489355732043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 62 (v := 20072963799206767035467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 40 (v := 23614738661359000945739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 42 (v := 28337105144228646159435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 85 (v := 37781838109967936586827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 8 (v := 38962429730685347890251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 179 (v := 40143021351402759193675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 49 (v := 42504204592837581800523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 43 (v := 44865387834272404407371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 129 (v := 47226571075707227014219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 64 (v := 49587754317142049621067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 139 (v := 75560769972925098296395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 33 (v := 76741361593642509599819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 117 (v := 80283136455794743510091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 174 (v := 94450235904403679151179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 190 (v := 95630827525121090454603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 125 (v := 99172602387273324364875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 173 (v := 151118633698839421715531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 81 (v := 153479816940274244322379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 162 (v := 160563366664578712142923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 147 (v := 162924549906013534749771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 101 (v := 170008099630318002570315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 68 (v := 179452832596057292997707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 81 (v := 188897565561796583425099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 49 (v := 191258748803231406031947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 28 (v := 198342298527535873852491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 37 (v := 200703481768970696459339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 51 (v := 226676497424753745134667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 72 (v := 245565963356232325989451) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (1104, [(11, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 2906247010774877259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2906247010774877259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2906247010774877259 keys moves eq walked)
end EmberLeaf0x7
namespace EmberLeaf0x8
def keys : List Nat := [3482707763078300747, 2364665949197900907595, 4725849190632723514443, 7087032432067546121291, 9448215673502368728139, 11809398914937191334987, 14170582156372013941835, 18892948639241659155531, 23615315122111304369227, 28337681604980949582923, 37782414570720240010315, 40143597812155062617163, 42504781053589885224011, 47227147536459530437707, 49588330777894353044555, 75561346433677401719883, 80283712916547046933579, 94450812365155982574667, 99173178848025627788363, 151119210159591725139019, 160563943125331015566411, 170008676091070305993803, 179453409056809596421195, 188898142022548886848587, 198342874988288177275979, 226677073885506048558155, 245566539816984629412939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 107 (v := 3482707763078300747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 27 (v := 2364665949197900907595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 143 (v := 4725849190632723514443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 42 (v := 7087032432067546121291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 58 (v := 9448215673502368728139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 28 (v := 11809398914937191334987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 3 (v := 14170582156372013941835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 19 (v := 18892948639241659155531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 66 (v := 23615315122111304369227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 85 (v := 28337681604980949582923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 128 (v := 37782414570720240010315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 17 (v := 40143597812155062617163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 83 (v := 42504781053589885224011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 164 (v := 47227147536459530437707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 88 (v := 49588330777894353044555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 186 (v := 75561346433677401719883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 154 (v := 80283712916547046933579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 4 (v := 94450812365155982574667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 138 (v := 99173178848025627788363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 33 (v := 151119210159591725139019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 18 (v := 160563943125331015566411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 139 (v := 170008676091070305993803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 109 (v := 179453409056809596421195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 121 (v := 188898142022548886848587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 61 (v := 198342874988288177275979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 98 (v := 226677073885506048558155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 94 (v := 245566539816984629412939) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (608, [(11, 12)]), (704, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)])]
theorem walked : RowMask.check 3482707763078300747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3482707763078300747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3482707763078300747 keys moves eq walked)
end EmberLeaf0x8
namespace EmberLeaf0x9
def keys : List Nat := [4059168515381724235, 1184650789232793027659, 2365242409950204331083, 3545834030667615634507, 4726425651385026937931, 5907017272102438241355, 7087608892819849544779, 8268200513537260848203, 9448792134254672151627, 11809975375689494758475, 14171158617124317365323, 16532341858559139972171, 18893525099993962579019, 20074116720711373882443, 23615891582863607792715, 24796483203581019096139, 28338258065733253006411, 37782991031472543433803, 38963582652189954737227, 40144174272907366040651, 41324765893624777344075, 42505357514342188647499, 43685949135059599950923, 44866540755777011254347, 47227723997211833861195, 49588907238646656468043, 75561922894429705143371, 76742514515147116446795, 80284289377299350357067, 81464880998016761660491, 94451388825908285998155, 95631980446625697301579, 99173755308777931211851, 100354346929495342515275, 151119786620344028562507, 160564519586083318989899, 170009252551822609417291, 179453985517561899844683, 188898718483301190272075, 198343451449040480699467, 226677650346258351981643, 245567116277736932836427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 162 (v := 4059168515381724235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 139 (v := 1184650789232793027659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 70 (v := 2365242409950204331083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 181 (v := 3545834030667615634507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 188 (v := 4726425651385026937931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 164 (v := 5907017272102438241355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 83 (v := 7087608892819849544779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 89 (v := 8268200513537260848203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 106 (v := 9448792134254672151627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 68 (v := 11809975375689494758475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 22 (v := 14171158617124317365323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 103 (v := 16532341858559139972171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 56 (v := 18893525099993962579019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 87 (v := 20074116720711373882443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 89 (v := 23615891582863607792715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 157 (v := 24796483203581019096139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 126 (v := 28338258065733253006411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 171 (v := 37782991031472543433803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 22 (v := 38963582652189954737227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 44 (v := 40144174272907366040651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 122 (v := 41324765893624777344075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 119 (v := 42505357514342188647499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 11 (v := 43685949135059599950923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 75 (v := 44866540755777011254347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 6 (v := 47227723997211833861195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 111 (v := 49588907238646656468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 39 (v := 75561922894429705143371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 68 (v := 76742514515147116446795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 1 (v := 80284289377299350357067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 152 (v := 81464880998016761660491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 27 (v := 94451388825908285998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 11 (v := 95631980446625697301579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 152 (v := 99173755308777931211851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 134 (v := 100354346929495342515275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 86 (v := 151119786620344028562507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 66 (v := 160564519586083318989899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 175 (v := 170009252551822609417291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 150 (v := 179453985517561899844683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 159 (v := 188898718483301190272075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 94 (v := 198343451449040480699467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 142 (v := 226677650346258351981643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 116 (v := 245567116277736932836427) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (624, [(11, 12)]), (704, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4059168515381724235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4059168515381724235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4059168515381724235 keys moves eq walked)
end EmberLeaf0x9
namespace EmberLeaf0x10
def keys : List Nat := [4635629267685147723, 18894101560746266002507, 37783567492224846857291, 75562499355182008566859, 94451965286660589421643, 151120363081096331985995, 170009829012574912840779, 188899294944053493695563, 226678226807010655405131, 245567692738489236259915]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 15 (v := 4635629267685147723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 98 (v := 18894101560746266002507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 19 (v := 37783567492224846857291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 76 (v := 75562499355182008566859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 43 (v := 94451965286660589421643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 130 (v := 151120363081096331985995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 25 (v := 170009829012574912840779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 7 (v := 188899294944053493695563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 179 (v := 226678226807010655405131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 132 (v := 245567692738489236259915) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4635629267685147723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4635629267685147723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4635629267685147723 keys moves eq walked)
end EmberLeaf0x10
