import Batch004
import Batch005
import Batch015
import Batch016
import Batch021
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch049
import Batch050
import Batch059
import Batch064
import Batch068
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch096
import Batch102
import Batch113
import Batch114
import Batch128
import Batch129
import Batch137
import Batch138
import Batch145
import Batch165
import Batch166
import Batch175
import Batch180
import Batch185
import Batch188
import Batch191
import Batch192
import Batch193
import Batch194
import Batch197
import Batch201
import Batch203
import Batch205
import Batch206
import Batch208
import Batch213
import Batch218
import Batch219
import Batch221
import Batch223
import Batch233
import Batch234
import Batch240
import Batch243
import Batch247
import Batch248
import Batch250
import Batch251
import Batch255
import Batch256
import Batch262
import Batch284
import Batch285
import Batch291
import Batch294
import Batch295
import Batch305
import Batch306
import Batch309
import Batch311
import Batch313
import Batch314
import Batch316
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf4x13
def keys : List Nat := [10665389784677418059, 1191257010502088721483, 2371848631219500024907, 3552440251936911328331, 4733031872654322631755, 5913623493371733935179, 7094215114089145238603, 9455398355523967845451, 11816581596958790452299, 14177764838393613059147, 16538948079828435665995, 18900131321263258272843, 20080722941980669576267, 21261314562698080879691, 22441906183415492183115, 23622497804132903486539, 24803089424850314789963, 25983681045567726093387, 28344864287002548700235, 30706047528437371307083, 37789597252741839127627, 42511963735611484341323, 47234330218481129555019, 51956696701350774768715, 75568529115699000837195, 77929712357133823444043, 80290895598568646050891, 82652078840003468657739, 85013262081438291264587, 87374445322873113871435, 89735628564307936478283, 92096811805742759085131, 94457995047177581691979, 96819178288612404298827, 99180361530047226905675, 101541544771482049512523, 103902728012916872119371, 106263911254351694726219, 113347460978656162546763, 118069827461525807760459, 122792193944395452974155, 127514560427265098187851, 151126392841613324256331, 152306984462330735559755, 155848759324482969470027, 157029350945200380773451, 160571125807352614683723, 165293492290222259897419, 226684256567527647675467, 231406623050397292889163, 236128989533266938102859, 240851356016136583316555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 190 (v := 10665389784677418059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 129 (v := 1191257010502088721483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 143 (v := 2371848631219500024907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 89 (v := 3552440251936911328331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 42 (v := 4733031872654322631755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 58 (v := 5913623493371733935179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 31 (v := 7094215114089145238603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 147 (v := 9455398355523967845451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 26 (v := 11816581596958790452299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 145 (v := 14177764838393613059147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 168 (v := 16538948079828435665995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 30 (v := 18900131321263258272843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 15 (v := 20080722941980669576267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 70 (v := 21261314562698080879691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 166 (v := 22441906183415492183115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 77 (v := 23622497804132903486539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 20 (v := 24803089424850314789963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 147 (v := 25983681045567726093387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 89 (v := 28344864287002548700235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 167 (v := 30706047528437371307083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 148 (v := 37789597252741839127627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 137 (v := 42511963735611484341323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 169 (v := 47234330218481129555019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 114 (v := 51956696701350774768715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 186 (v := 75568529115699000837195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 98 (v := 77929712357133823444043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 9 (v := 80290895598568646050891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 98 (v := 82652078840003468657739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 9 (v := 85013262081438291264587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 187 (v := 87374445322873113871435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 89 (v := 89735628564307936478283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 166 (v := 92096811805742759085131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 23 (v := 94457995047177581691979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 87 (v := 96819178288612404298827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 69 (v := 99180361530047226905675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 62 (v := 101541544771482049512523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 112 (v := 103902728012916872119371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 180 (v := 106263911254351694726219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 74 (v := 113347460978656162546763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 183 (v := 118069827461525807760459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 140 (v := 122792193944395452974155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 178 (v := 127514560427265098187851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 96 (v := 151126392841613324256331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 161 (v := 152306984462330735559755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 173 (v := 155848759324482969470027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 93 (v := 157029350945200380773451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 143 (v := 160571125807352614683723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 48 (v := 165293492290222259897419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 87 (v := 226684256567527647675467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 149 (v := 231406623050397292889163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 131 (v := 236128989533266938102859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 52 (v := 240851356016136583316555) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(3, 4), (6, 7), (11, 12)]), (368, [(3, 4), (6, 7), (11, 12)]), (448, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (480, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (1472, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (1504, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 5), (3, 4), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2624, [(0, 3), (1, 9), (2, 11), (4, 6), (5, 10), (6, 10), (7, 12), (9, 10)]), (2688, [(0, 9), (1, 3), (2, 5), (3, 4), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2752, [(0, 3), (1, 9), (2, 11), (4, 6), (5, 10), (6, 10), (7, 12), (9, 10)]), (3584, [(0, 3), (1, 9), (2, 11), (4, 10), (5, 6), (7, 12), (9, 10)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3712, [(0, 3), (1, 9), (2, 11), (4, 10), (5, 6), (7, 12), (9, 10)]), (3776, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 10665389784677418059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10665389784677418059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10665389784677418059 keys moves eq walked)
end CedarLeaf4x13
namespace CedarLeaf4x14
def keys : List Nat := [11530080913132553291, 4733896563782777766987, 9456263046652422980683, 18900996012391713408075, 28345728978131003835467, 37790461943870294262859, 42512828426739939476555, 47235194909609584690251, 75569393806827455972427, 80291760289697101186123, 85014126772566746399819, 94458859738306036827211, 113348325669784617681995, 118070692152654262895691, 122793058635523908109387, 151127257532741779391563, 160571990498481069818955, 188906189395698941101131, 198350922361438231528523, 226685121258656102810699, 236129854224395393238091, 264464053121613264520267, 273908786087352554947659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 37 (v := 11530080913132553291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 74 (v := 4733896563782777766987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 180 (v := 9456263046652422980683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 56 (v := 18900996012391713408075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 110 (v := 28345728978131003835467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 181 (v := 37790461943870294262859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 164 (v := 42512828426739939476555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 1 (v := 47235194909609584690251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 23 (v := 75569393806827455972427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 35 (v := 80291760289697101186123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 20 (v := 85014126772566746399819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 42 (v := 94458859738306036827211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 94 (v := 113348325669784617681995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 5 (v := 118070692152654262895691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 149 (v := 122793058635523908109387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 131 (v := 151127257532741779391563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 173 (v := 160571990498481069818955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 152 (v := 188906189395698941101131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 169 (v := 198350922361438231528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 114 (v := 226685121258656102810699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 142 (v := 236129854224395393238091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 63 (v := 264464053121613264520267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 170 (v := 273908786087352554947659) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(3, 4), (6, 7), (11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 11530080913132553291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11530080913132553291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11530080913132553291 keys moves eq walked)
end CedarLeaf4x14
namespace CedarLeaf4x15
def keys : List Nat := [12683002417739400267, 2373866243852562007115, 4735049485287384613963, 7096232726722207220811, 9457415968157029827659, 11818599209591852434507, 18902148933896320255051, 21263332175331142861899, 28346881899635610682443, 30708065141070433289291, 37791614865374901109835, 42513981348244546323531, 47236347831114191537227, 75570546728332062819403, 77931729969766885426251, 80292913211201708033099, 82654096452636530639947, 85015279694071353246795, 87376462935506175853643, 94460012659810643674187, 96821195901245466281035, 103904745625549934101579, 113349478591289224528971, 118071845074158869742667, 122794211557028514956363, 151128410454246386238539, 160573143419985676665931, 188907342317203547948107, 198352075282942838375499, 226686274180160709657675, 236131007145900000085067, 264465206043117871367243, 273909939008857161794635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 94 (v := 12683002417739400267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 8 (v := 2373866243852562007115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 113 (v := 4735049485287384613963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 77 (v := 7096232726722207220811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 40 (v := 9457415968157029827659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 78 (v := 11818599209591852434507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 93 (v := 18902148933896320255051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 105 (v := 21263332175331142861899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 140 (v := 28346881899635610682443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 191 (v := 30708065141070433289291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 42 (v := 37791614865374901109835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 8 (v := 42513981348244546323531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 39 (v := 47236347831114191537227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 74 (v := 75570546728332062819403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 119 (v := 77931729969766885426251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 70 (v := 80292913211201708033099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 114 (v := 82654096452636530639947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 37 (v := 85015279694071353246795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 4 (v := 87376462935506175853643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 71 (v := 94460012659810643674187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 99 (v := 96821195901245466281035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 126 (v := 103904745625549934101579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 133 (v := 113349478591289224528971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 26 (v := 118071845074158869742667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 163 (v := 122794211557028514956363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 188 (v := 151128410454246386238539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 32 (v := 160573143419985676665931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 13 (v := 188907342317203547948107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 15 (v := 198352075282942838375499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 165 (v := 226686274180160709657675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 159 (v := 236131007145900000085067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 98 (v := 264465206043117871367243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 182 (v := 273909939008857161794635) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1248, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(11, 12)]), (1440, [(3, 4), (6, 7), (11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)]), (1728, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)])]
theorem walked : RowMask.check 12683002417739400267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12683002417739400267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12683002417739400267 keys moves eq walked)
end CedarLeaf4x15
namespace CedarLeaf4x16
def keys : List Nat := [14124154298497958987, 1194715775015909262411, 2375307395733320565835, 4736490637168143172683, 5917082257885554476107, 7097673878602965779531, 9458857120037788386379, 11820040361472610993227, 18903590085777078813771, 20084181706494490117195, 21264773327211901420619, 23625956568646724027467, 24806548189364135330891, 25987139810081546634315, 37793056017255659668555, 42515422500125304882251, 47237788982994950095947, 75571987880212821378123, 77933171121647643984971, 80294354363082466591819, 82655537604517289198667, 85016720845952111805515, 87377904087386934412363, 94461453811691402232907, 96822637053126224839755, 99183820294561047446603, 101545003535995870053451, 113350919743169983087691, 118073286226039628301387, 122795652708909273515083, 151129851606127144797259, 152310443226844556100683, 153491034847561967404107, 155852218088996790010955, 157032809709714201314379, 158213401330431612617803, 188908783469084306506827, 193631149951953951720523, 226687715332041468216395, 229048898573476290823243, 231410081814911113430091, 233771265056345936036939, 264466647194998629925963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 175 (v := 14124154298497958987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 4 (v := 1194715775015909262411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 46 (v := 2375307395733320565835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 138 (v := 4736490637168143172683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 105 (v := 5917082257885554476107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 106 (v := 7097673878602965779531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 95 (v := 9458857120037788386379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 107 (v := 11820040361472610993227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 136 (v := 18903590085777078813771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 49 (v := 20084181706494490117195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 127 (v := 21264773327211901420619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 114 (v := 23625956568646724027467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 39 (v := 24806548189364135330891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 166 (v := 25987139810081546634315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 112 (v := 37793056017255659668555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 26 (v := 42515422500125304882251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 83 (v := 47237788982994950095947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 134 (v := 75571987880212821378123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 134 (v := 77933171121647643984971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 89 (v := 80294354363082466591819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 123 (v := 82655537604517289198667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 58 (v := 85016720845952111805515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 7 (v := 87377904087386934412363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 102 (v := 94461453811691402232907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 107 (v := 96822637053126224839755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 91 (v := 99183820294561047446603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 68 (v := 101545003535995870053451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 184 (v := 113350919743169983087691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 36 (v := 118073286226039628301387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 182 (v := 122795652708909273515083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 70 (v := 151129851606127144797259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 176 (v := 152310443226844556100683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 54 (v := 153491034847561967404107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 9 (v := 155852218088996790010955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 102 (v := 157032809709714201314379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 167 (v := 158213401330431612617803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 78 (v := 188908783469084306506827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 58 (v := 193631149951953951720523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 32 (v := 226687715332041468216395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 138 (v := 229048898573476290823243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 172 (v := 231410081814911113430091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 73 (v := 233771265056345936036939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 139 (v := 264466647194998629925963) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(3, 4), (6, 7), (11, 12)]), (112, [(3, 4), (6, 7), (11, 12)]), (192, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (224, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (304, [(3, 4), (6, 7), (11, 12)]), (368, [(3, 4), (6, 7), (11, 12)]), (384, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (416, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (1216, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (1248, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (1408, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1440, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1728, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (2096, [(3, 4), (6, 7), (11, 12)]), (2160, [(3, 4), (6, 7), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 14124154298497958987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14124154298497958987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14124154298497958987 keys moves eq walked)
end CedarLeaf4x16
