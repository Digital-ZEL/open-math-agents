import Batch001
import Batch002
import Batch014
import Batch019
import Batch030
import Batch037
import Batch040
import Batch047
import Batch048
import Batch055
import Batch057
import Batch071
import Batch072
import Batch079
import Batch081
import Batch094
import Batch095
import Batch100
import Batch102
import Batch111
import Batch127
import Batch136
import Batch163
import Batch164
import Batch172
import Batch174
import Batch178
import Batch183
import Batch187
import Batch190
import Batch191
import Batch211
import Batch212
import Batch218
import Batch221
import Batch230
import Batch231
import Batch242
import Batch254
import Batch255
import Batch259
import Batch265
import Batch270
import Batch276
import Batch278
import Batch282
import Batch293
import Batch294
import Batch302
import Batch303
import Batch309
import Batch314
import Batch315
import Batch322
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x5
def keys : List Nat := [2315012114253022283, 4724681494983898235979, 9447047977853543449675, 18891780943592833877067, 28336513909332124304459, 37781246875071414731851, 47225979840810705159243, 75560178738028576441419, 85004911703767866868811, 113339110600985738150987, 122783843566725028578379, 151118042463942899860555, 160562775429682190287947, 170007508395421480715339, 179452241361160771142731, 188896974326900061570123, 198341707292639351997515, 226675906189857223279691, 236120639155596513707083, 264454838052814384989259, 273899571018553675416651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 167 (v := 2315012114253022283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 33 (v := 4724681494983898235979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 130 (v := 9447047977853543449675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 119 (v := 18891780943592833877067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 181 (v := 28336513909332124304459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 22 (v := 37781246875071414731851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 83 (v := 47225979840810705159243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 75 (v := 75560178738028576441419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 28 (v := 85004911703767866868811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 127 (v := 113339110600985738150987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 14 (v := 122783843566725028578379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 99 (v := 151118042463942899860555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 94 (v := 160562775429682190287947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 48 (v := 170007508395421480715339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 16 (v := 179452241361160771142731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 19 (v := 188896974326900061570123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 175 (v := 198341707292639351997515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 180 (v := 226675906189857223279691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 31 (v := 236120639155596513707083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 141 (v := 264454838052814384989259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 103 (v := 273899571018553675416651) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1216, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 2315012114253022283 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2315012114253022283) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2315012114253022283 keys moves eq walked)
end EmberLeaf4x5
namespace EmberLeaf4x6
def keys : List Nat := [2891472866556445771, 1183483093583967749195, 2364074714301379052619, 4725257955736201659467, 5905849576453612962891, 7086441197171024266315, 9447624438605846873163, 10628216059323258176587, 11808807680040669480011, 18892357404345137300555, 20072949025062548603979, 21253540645779959907403, 28337090370084427727947, 29517681990801839031371, 30698273611519250334795, 37781823335823718155339, 42504189818693363369035, 47226556301563008582731, 75560755198780879864907, 76741346819498291168331, 77921938440215702471755, 80283121681650525078603, 85005488164520170292299, 86186079785237581595723, 87366671405954992899147, 113339687061738041574475, 118062053544607686788171, 122784420027477332001867, 151118618924695203284043, 153479802166130025890891, 160563351890434493711435, 162924535131869316318283, 170008084856173784138827, 172369268097608606745675, 179452817821913074566219, 181814001063347897173067, 188897550787652364993611, 198342283753391655421003, 226676482650609526703179, 229037665892044349310027, 236121215616348817130571, 238482398857783639737419, 264455414513566688412747, 273900147479305978840139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 32 (v := 2891472866556445771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 67 (v := 1183483093583967749195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 144 (v := 2364074714301379052619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 84 (v := 4725257955736201659467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 99 (v := 5905849576453612962891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 168 (v := 7086441197171024266315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 182 (v := 9447624438605846873163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 6 (v := 10628216059323258176587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 154 (v := 11808807680040669480011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 158 (v := 18892357404345137300555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 53 (v := 20072949025062548603979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 175 (v := 21253540645779959907403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 30 (v := 28337090370084427727947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 58 (v := 29517681990801839031371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 19 (v := 30698273611519250334795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 69 (v := 37781823335823718155339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 33 (v := 42504189818693363369035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 115 (v := 47226556301563008582731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 122 (v := 75560755198780879864907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 20 (v := 76741346819498291168331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 148 (v := 77921938440215702471755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 100 (v := 80283121681650525078603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 49 (v := 85005488164520170292299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 154 (v := 86186079785237581595723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 147 (v := 87366671405954992899147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 160 (v := 113339687061738041574475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 21 (v := 118062053544607686788171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 28 (v := 122784420027477332001867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 155 (v := 151118618924695203284043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 63 (v := 153479802166130025890891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 145 (v := 160563351890434493711435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 130 (v := 162924535131869316318283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 87 (v := 170008084856173784138827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 139 (v := 172369268097608606745675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 56 (v := 179452817821913074566219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 171 (v := 181814001063347897173067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 65 (v := 188897550787652364993611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 14 (v := 198342283753391655421003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 34 (v := 226676482650609526703179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 69 (v := 229037665892044349310027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 52 (v := 236121215616348817130571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 135 (v := 238482398857783639737419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 173 (v := 264455414513566688412747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 117 (v := 273900147479305978840139) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 2891472866556445771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2891472866556445771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2891472866556445771 keys moves eq walked)
end EmberLeaf4x6
namespace EmberLeaf4x7
def keys : List Nat := [4044394371163292747, 1184636015088574596171, 4726410877240808506443, 5907002497958219809867, 9448777360110453720139, 10629368980827865023563, 18893510325849744147531, 20074101946567155450955, 28338243291589034574923, 29518834912306445878347, 37782976257328325002315, 42505342740197970216011, 47227709223067615429707, 75561908120285486711883, 76742499741002898015307, 80284274603155131925579, 81464866223872543229003, 85006641086024777139275, 86187232706742188442699, 113340839983242648421451, 118063206466112293635147, 122785572948981938848843, 151119771846199810131019, 160564504811939100558411, 170009237777678390985803, 179453970743417681413195, 226677635572114133550155, 236122368537853423977547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 143 (v := 4044394371163292747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 122 (v := 1184636015088574596171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 171 (v := 4726410877240808506443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 148 (v := 5907002497958219809867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 88 (v := 9448777360110453720139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 40 (v := 10629368980827865023563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 41 (v := 18893510325849744147531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 78 (v := 20074101946567155450955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 112 (v := 28338243291589034574923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 81 (v := 29518834912306445878347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 153 (v := 37782976257328325002315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 103 (v := 42505342740197970216011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 182 (v := 47227709223067615429707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 23 (v := 75561908120285486711883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 55 (v := 76742499741002898015307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 178 (v := 80284274603155131925579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 140 (v := 81464866223872543229003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 98 (v := 85006641086024777139275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 163 (v := 86187232706742188442699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 25 (v := 113340839983242648421451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 59 (v := 118063206466112293635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 57 (v := 122785572948981938848843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 67 (v := 151119771846199810131019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 48 (v := 160564504811939100558411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 160 (v := 170009237777678390985803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 136 (v := 179453970743417681413195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 126 (v := 226677635572114133550155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 101 (v := 236122368537853423977547) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (160, [(4, 5)]), (176, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (304, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (480, [(4, 5)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1184, [(4, 5)]), (1200, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2688, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3712, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 4044394371163292747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4044394371163292747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4044394371163292747 keys moves eq walked)
end EmberLeaf4x7
