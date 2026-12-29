import Batch006
import Batch016
import Batch027
import Batch033
import Batch038
import Batch050
import Batch056
import Batch062
import Batch065
import Batch067
import Batch097
import Batch100
import Batch104
import Batch106
import Batch107
import Batch115
import Batch120
import Batch125
import Batch129
import Batch132
import Batch138
import Batch141
import Batch144
import Batch145
import Batch146
import Batch157
import Batch158
import Batch160
import Batch167
import Batch180
import Batch188
import Batch193
import Batch206
import Batch210
import Batch234
import Batch235
import Batch285
import Batch306
import Group00
import Group01
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group11
import Group12
import Group13
import Group14
import Group15
import Group16
import Group17
import Group19
import Group20
import Group21
import Group23
import Group24
import Group25
import Group26
import Group28
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x22
def keys : List Nat := [17890268460856935499, 1198481889178268238923, 3559665130613090845771, 4740256751330502149195, 5920848372047913452619, 9462623234200147362891, 10643214854917558666315, 13004398096352381273163, 14184989717069792576587, 15365581337787203880011, 28352089165678728217675, 29532680786396139521099, 31893864027830962127947, 33074455648548373431371, 34255047269265784734795, 37796822131418018645067, 38977413752135429948491, 41338596993570252555339, 42519188614287663858763, 43699780235005075162187, 47241555097157309072459, 48422146717874720375883, 50783329959309542982731, 51963921580026954286155, 53144513200744365589579, 66131021028635889927243, 67311612649353301230667, 70853387511505535140939, 75575753994375180354635, 80298120477244825568331, 85020486960114470782027, 89742853442984115995723, 103909952891593051636811, 108632319374462696850507, 151133617720289503773771, 188912549583246665483339, 226691481446203827192907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 108 (v := 17890268460856935499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 63 (v := 1198481889178268238923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 155 (v := 3559665130613090845771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 31 (v := 4740256751330502149195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 136 (v := 5920848372047913452619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 168 (v := 9462623234200147362891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 12 (v := 10643214854917558666315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 91 (v := 13004398096352381273163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 26 (v := 14184989717069792576587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 66 (v := 15365581337787203880011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 38 (v := 28352089165678728217675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 165 (v := 29532680786396139521099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 180 (v := 31893864027830962127947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 115 (v := 33074455648548373431371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 188 (v := 34255047269265784734795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 30 (v := 37796822131418018645067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 107 (v := 38977413752135429948491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 155 (v := 41338596993570252555339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 100 (v := 42519188614287663858763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 57 (v := 43699780235005075162187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 155 (v := 47241555097157309072459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 99 (v := 48422146717874720375883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 103 (v := 50783329959309542982731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 167 (v := 51963921580026954286155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 134 (v := 53144513200744365589579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 24 (v := 66131021028635889927243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 89 (v := 67311612649353301230667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 145 (v := 70853387511505535140939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 35 (v := 75575753994375180354635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 154 (v := 80298120477244825568331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 106 (v := 85020486960114470782027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 124 (v := 89742853442984115995723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 169 (v := 103909952891593051636811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 1 (v := 108632319374462696850507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 179 (v := 151133617720289503773771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 173 (v := 188912549583246665483339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 112 (v := 226691481446203827192907) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5)]), (480, [(4, 5)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)])]
theorem walked : RowMask.check 17890268460856935499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17890268460856935499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17890268460856935499 keys moves eq walked)
end EmberLeaf7x22
namespace EmberLeaf7x23
def keys : List Nat := [18466729213160358987, 37797398592170322068555, 75576330455127483778123, 151134194181041807197259, 226692057906956130616395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 146 (v := 18466729213160358987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 54 (v := 37797398592170322068555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 73 (v := 75576330455127483778123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 25 (v := 151134194181041807197259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 150 (v := 226692057906956130616395) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18466729213160358987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18466729213160358987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18466729213160358987 keys moves eq walked)
end EmberLeaf7x23
namespace EmberLeaf7x24
def keys : List Nat := [18754959589312070731, 609050769948017722443, 1199346580306723374155, 3560529821741545981003, 4741121442458957284427, 5921713063176368587851, 8282896304611191194699, 9463487925328602498123, 10644079546046013801547, 13005262787480836408395, 14185854408198247711819, 15366446028915659015243, 17727629270350481622091, 28352953856807183352907, 29533545477524594656331, 31894728718959417263179, 33075320339676828566603, 34255911960394239870027, 36617095201829062476875, 37797686822546473780299, 38387982632905179432011, 38978278443263885083723, 41339461684698707690571, 42520053305416118993995, 43700644926133530297419, 46061828167568352904267, 47242419788285764207691, 48423011409003175511115, 50784194650437998117963, 51964786271155409421387, 53145377891872820724811, 55506561133307643331659, 66131885719764345062475, 67312477340481756365899, 69673660581916578972747, 70854252202633990276171, 72034843823351401579595, 74396027064786224186443, 75576618685503635489867, 80298985168373280703563, 85021351651242925917259, 89743718134112571130955, 103910817582721506772043, 108633184065591151985739, 151134482411417958909003, 152315074032135370212427, 154676257273570192819275, 155856848894287604122699, 157037440515005015426123, 159398623756439838032971, 160579215377157249336395, 161759806997874660639819, 164120990239309483246667, 165301581860026894550091, 166482173480744305853515, 168843356722179128460363, 179468681308635830191179, 180649272929353241494603, 183010456170788064101451, 184191047791505475404875, 185371639412222886708299, 187732822653657709315147, 226692346137332282328139, 231414712620201927541835, 236137079103071572755531, 240859445585941217969227, 255026545034550153610315, 259748911517419798824011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 43 (v := 18754959589312070731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 90 (v := 609050769948017722443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 49 (v := 1199346580306723374155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 19 (v := 3560529821741545981003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 78 (v := 4741121442458957284427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 43 (v := 5921713063176368587851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 58 (v := 8282896304611191194699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 2 (v := 9463487925328602498123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 49 (v := 10644079546046013801547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 30 (v := 13005262787480836408395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 57 (v := 14185854408198247711819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 80 (v := 15366446028915659015243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 29 (v := 17727629270350481622091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 14 (v := 28352953856807183352907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 43 (v := 29533545477524594656331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 93 (v := 31894728718959417263179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 10 (v := 33075320339676828566603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 26 (v := 34255911960394239870027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 53 (v := 36617095201829062476875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 94 (v := 37797686822546473780299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 28 (v := 38387982632905179432011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 48 (v := 38978278443263885083723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 8 (v := 41339461684698707690571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 42 (v := 42520053305416118993995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 75 (v := 43700644926133530297419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 15 (v := 46061828167568352904267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 34 (v := 47242419788285764207691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 61 (v := 48423011409003175511115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 90 (v := 50784194650437998117963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 2 (v := 51964786271155409421387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 12 (v := 53145377891872820724811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 24 (v := 55506561133307643331659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 90 (v := 66131885719764345062475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 5 (v := 67312477340481756365899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 15 (v := 69673660581916578972747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 17 (v := 70854252202633990276171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 27 (v := 72034843823351401579595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 37 (v := 74396027064786224186443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 73 (v := 75576618685503635489867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 16 (v := 80298985168373280703563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 89 (v := 85021351651242925917259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 36 (v := 89743718134112571130955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 21 (v := 103910817582721506772043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 39 (v := 108633184065591151985739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 32 (v := 151134482411417958909003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 87 (v := 152315074032135370212427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 56 (v := 154676257273570192819275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 89 (v := 155856848894287604122699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 31 (v := 157037440515005015426123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 78 (v := 159398623756439838032971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 92 (v := 160579215377157249336395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 19 (v := 161759806997874660639819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 49 (v := 164120990239309483246667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 59 (v := 165301581860026894550091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 71 (v := 166482173480744305853515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 89 (v := 168843356722179128460363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 9 (v := 179468681308635830191179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 21 (v := 180649272929353241494603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 36 (v := 183010456170788064101451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 39 (v := 184191047791505475404875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 43 (v := 185371639412222886708299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 49 (v := 187732822653657709315147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 29 (v := 226692346137332282328139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 87 (v := 231414712620201927541835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 15 (v := 236137079103071572755531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 25 (v := 240859445585941217969227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 39 (v := 255026545034550153610315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 44 (v := 259748911517419798824011) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (96, [(4, 5)]), (104, [(11, 12)]), (120, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5)]), (480, [(4, 5)]), (536, [(11, 12)]), (544, [(4, 5)]), (552, [(11, 12)]), (568, [(11, 12)]), (584, [(11, 12)]), (600, [(11, 12)]), (608, [(4, 5)]), (616, [(11, 12)]), (632, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (928, [(4, 5)]), (992, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2080, [(4, 5)]), (2144, [(4, 5)]), (2208, [(4, 5)]), (2272, [(4, 5)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2464, [(4, 5)]), (2528, [(4, 5)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 18754959589312070731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18754959589312070731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18754959589312070731 keys moves eq walked)
end EmberLeaf7x24
