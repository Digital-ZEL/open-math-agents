import Batch008
import Batch009
import Batch012
import Batch017
import Batch023
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch051
import Batch052
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch075
import Batch076
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch097
import Batch098
import Batch101
import Batch103
import Batch105
import Batch106
import Batch107
import Batch108
import Batch109
import Batch116
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch168
import Batch169
import Batch171
import Batch173
import Batch181
import Batch182
import Batch184
import Batch189
import Batch191
import Batch198
import Batch200
import Batch203
import Batch204
import Batch207
import Batch208
import Batch214
import Batch215
import Batch219
import Batch222
import Batch236
import Batch237
import Batch241
import Batch243
import Batch245
import Batch248
import Batch249
import Batch250
import Batch252
import Batch253
import Batch257
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch268
import Batch270
import Batch271
import Batch273
import Batch274
import Batch275
import Batch277
import Batch278
import Batch279
import Batch280
import Batch285
import Batch288
import Batch291
import Batch292
import Batch295
import Batch296
import Batch307
import Batch312
import Batch318
import Batch320
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group12
import Group13
import Group14
import Group15
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group25
import Group27
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x44
def keys : List Nat := [24212637203411960907, 2385395878638234567755, 4746579120073057174603, 9468945602942702388299, 11830128844377524995147, 14191312085812347601995, 18913678568681992815691, 21274861810116815422539, 23636045051551638029387, 28358411534421283243083, 33080778017290928456779, 37803144500160573670475, 40164327741595396277323, 42525510983030218884171, 47247877465899864097867, 49609060707334686704715, 75582076363117735380043, 80304442845987380593739, 85026809328857025807435, 94471542294596316234827, 99193908777465961448523, 103916275260335606662219, 113361008226074897089611, 118083374708944542303307, 122805741191814187517003, 151139940089032058799179, 155862306571901704012875, 170029406020510639653963, 174751772503380284867659, 226697803814946382218315, 231420170297816027432011, 245587269746424963073099, 250309636229294608286795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 7 (v := 24212637203411960907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 102 (v := 2385395878638234567755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 10 (v := 4746579120073057174603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 171 (v := 9468945602942702388299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 73 (v := 11830128844377524995147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 107 (v := 14191312085812347601995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 177 (v := 18913678568681992815691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 51 (v := 21274861810116815422539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 31 (v := 23636045051551638029387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 189 (v := 28358411534421283243083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 170 (v := 33080778017290928456779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 49 (v := 37803144500160573670475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 53 (v := 40164327741595396277323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 31 (v := 42525510983030218884171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 109 (v := 47247877465899864097867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 149 (v := 49609060707334686704715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 107 (v := 75582076363117735380043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 117 (v := 80304442845987380593739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 32 (v := 85026809328857025807435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 49 (v := 94471542294596316234827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 160 (v := 99193908777465961448523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 48 (v := 103916275260335606662219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 146 (v := 113361008226074897089611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 116 (v := 118083374708944542303307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 70 (v := 122805741191814187517003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 66 (v := 151139940089032058799179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 162 (v := 155862306571901704012875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 33 (v := 170029406020510639653963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 89 (v := 174751772503380284867659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 166 (v := 226697803814946382218315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 94 (v := 231420170297816027432011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 145 (v := 245587269746424963073099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 12 (v := 250309636229294608286795) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 24212637203411960907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24212637203411960907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24212637203411960907 keys moves eq walked)
end FjordLeaf4x44
namespace FjordLeaf4x45
def keys : List Nat := [24500867579563672651, 614796677938269324363, 1205092488296974976075, 2385684109014386279499, 3566275729731797582923, 4746867350449208886347, 5927458971166620189771, 7108050591884031493195, 8288642212601442796619, 9469233833318854100043, 10059529643677559751755, 10649825454036265403467, 11830417074753676706891, 13011008695471088010315, 14191600316188499313739, 16552783557623321920587, 18913966799058144527435, 20094558419775555830859, 21275150040492967134283, 22455741661210378437707, 23636333281927789741131, 24816924902645201044555, 25997516523362612347979, 27178108144080023651403, 28358699764797434954827, 29539291385514846258251, 30719883006232257561675, 31900474626949668865099, 33081066247667080168523, 35442249489101902775371, 37803432730536725382219, 38393728540895431033931, 40164615971971547989067, 42525799213406370595915, 44886982454841193202763, 47248165696276015809611, 49609348937710838416459, 75582364593493887091787, 76172660403852592743499, 76762956214211298395211, 80304731076363532305483, 81485322697080943608907, 85027097559233177519179, 85617393369591883170891, 86207689179950588822603, 94471830524972467946571, 95652422145689879249995, 99194197007842113160267, 100374788628559524463691, 103916563490711758373963, 105097155111429169677387, 113361296456451048801355, 113951592266809754453067, 118083662939320694015051, 122806029422190339228747, 151140228319408210510923, 152320819940125621814347, 155862594802277855724619, 157043186422995267028043, 170029694250886791365707, 171210285871604202669131, 174752060733756436579403, 175932652354473847882827, 226698092045322533930059, 227878683666039945233483, 231420458528192179143755, 232601050148909590447179, 245587557976801114784843, 246768149597518526088267, 250309924459670759998539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 51 (v := 24500867579563672651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 1 (v := 614796677938269324363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 55 (v := 1205092488296974976075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 38 (v := 2385684109014386279499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 24 (v := 3566275729731797582923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 83 (v := 4746867350449208886347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 47 (v := 5927458971166620189771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 9 (v := 7108050591884031493195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 62 (v := 8288642212601442796619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 8 (v := 9469233833318854100043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 35 (v := 10059529643677559751755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 54 (v := 10649825454036265403467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 95 (v := 11830417074753676706891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 34 (v := 13011008695471088010315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 62 (v := 14191600316188499313739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 10 (v := 16552783557623321920587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 70 (v := 18913966799058144527435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 16 (v := 20094558419775555830859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 56 (v := 21275150040492967134283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 87 (v := 22455741661210378437707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 20 (v := 23636333281927789741131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 48 (v := 24816924902645201044555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 76 (v := 25997516523362612347979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 93 (v := 27178108144080023651403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 20 (v := 28358699764797434954827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 48 (v := 29539291385514846258251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 75 (v := 30719883006232257561675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 1 (v := 31900474626949668865099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 15 (v := 33081066247667080168523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 44 (v := 35442249489101902775371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 3 (v := 37803432730536725382219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 32 (v := 38393728540895431033931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 81 (v := 40164615971971547989067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 46 (v := 42525799213406370595915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 3 (v := 44886982454841193202763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 39 (v := 47248165696276015809611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 79 (v := 49609348937710838416459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 80 (v := 75582364593493887091787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 3 (v := 76172660403852592743499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 30 (v := 76762956214211298395211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 19 (v := 80304731076363532305483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 50 (v := 81485322697080943608907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 93 (v := 85027097559233177519179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 9 (v := 85617393369591883170891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 14 (v := 86207689179950588822603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 61 (v := 94471830524972467946571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 76 (v := 95652422145689879249995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 2 (v := 99194197007842113160267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 12 (v := 100374788628559524463691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 25 (v := 103916563490711758373963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 34 (v := 105097155111429169677387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 74 (v := 113361296456451048801355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 90 (v := 113951592266809754453067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 27 (v := 118083662939320694015051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 51 (v := 122806029422190339228747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 38 (v := 151140228319408210510923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 91 (v := 152320819940125621814347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 93 (v := 155862594802277855724619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 33 (v := 157043186422995267028043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 11 (v := 170029694250886791365707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 33 (v := 171210285871604202669131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 70 (v := 174752060733756436579403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 84 (v := 175932652354473847882827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 34 (v := 226698092045322533930059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 52 (v := 227878683666039945233483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 89 (v := 231420458528192179143755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 4 (v := 232601050148909590447179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 31 (v := 245587557976801114784843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 33 (v := 246768149597518526088267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 37 (v := 250309924459670759998539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(2, 3), (4, 5), (7, 8), (9, 11), (10, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(2, 3), (4, 5), (7, 8), (9, 11), (10, 12)]), (184, [(11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(2, 3), (4, 5), (7, 8), (9, 11), (10, 12)]), (648, [(0, 9), (1, 11), (2, 12), (3, 12), (5, 8), (6, 7), (7, 12), (8, 9), (9, 11), (10, 11), (11, 12)]), (680, [(2, 3), (4, 5), (7, 8), (9, 11), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1672, [(0, 9), (1, 11), (2, 12), (3, 12), (5, 8), (6, 7), (7, 12), (8, 9), (9, 11), (10, 11), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3408, [(0, 11), (1, 12), (2, 3), (3, 9), (4, 5), (5, 7), (6, 8), (7, 8), (9, 11), (11, 12)])]
theorem walked : RowMask.check 24500867579563672651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24500867579563672651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24500867579563672651 keys moves eq walked)
end FjordLeaf4x45
namespace FjordLeaf4x46
def keys : List Nat := [36894773754087277643, 75594758499668410696779, 151152622225582734115915]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 166 (v := 36894773754087277643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 51 (v := 75594758499668410696779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 19 (v := 151152622225582734115915) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36894773754087277643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36894773754087277643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36894773754087277643 keys moves eq walked)
end FjordLeaf4x46
namespace FjordLeaf4x47
def keys : List Nat := [37183004130238989387, 627478814488944641099, 1217774624847650292811, 2398366245565061596235, 3578957866282472899659, 4759549486999884203083, 5940141107717295506507, 7120732728434706809931, 8301324349152118113355, 9481915969869529416779, 10662507590586940720203, 11843099211304352023627, 13023690832021763327051, 14204282452739174630475, 15384874073456585933899, 16565465694173997237323, 18926648935608819844171, 20107240556326231147595, 21287832177043642451019, 22468423797761053754443, 23649015418478465057867, 24829607039195876361291, 26010198659913287664715, 27190790280630698968139, 28371381901348110271563, 29551973522065521574987, 30732565142782932878411, 31913156763500344181835, 33093748384217755485259, 34274340004935166788683, 35454931625652578092107, 37816114867087400698955, 40177298108522223305803, 42538481349957045912651, 44899664591391868519499, 47260847832826691126347, 49622031074261513733195, 75595046730044562408523, 76185342540403268060235, 76775638350761973711947, 80317413212914207622219, 81498004833631618925643, 85039779695783852835915, 86220371316501264139339, 94484512661523143263307, 95665104282240554566731, 99206879144392788477003, 100387470765110199780427, 103929245627262433690699, 105109837247979844994123, 113373978593001724118091, 118096345075871369331787, 122818711558741014545483, 151152910455958885827659, 152333502076676297131083, 153514093697393708434507, 154694685318111119737931, 155875276938828531041355, 157055868559545942344779, 158236460180263353648203, 159417051800980764951627, 160597643421698176255051, 161778235042415587558475, 162958826663132998861899, 164139418283850410165323, 165320009904567821468747, 166500601525285232772171, 167681193146002644075595, 170042376387437466682443, 171222968008154877985867, 172403559628872289289291, 173584151249589700592715, 174764742870307111896139, 175945334491024523199563, 177125926111741934502987, 178306517732459345806411, 179487109353176757109835, 180667700973894168413259, 181848292594611579716683, 183028884215328991020107, 184209475836046402323531, 188931842318916047537227, 191293025560350870144075, 193654208801785692750923, 196015392043220515357771, 198376575284655337964619, 200737758526090160571467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 15 (v := 37183004130238989387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 177 (v := 627478814488944641099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 19 (v := 1217774624847650292811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 191 (v := 2398366245565061596235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 63 (v := 3578957866282472899659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 110 (v := 4759549486999884203083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 34 (v := 5940141107717295506507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 119 (v := 7120732728434706809931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 42 (v := 8301324349152118113355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 80 (v := 9481915969869529416779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 88 (v := 10662507590586940720203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 134 (v := 11843099211304352023627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 145 (v := 13023690832021763327051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 157 (v := 14204282452739174630475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 101 (v := 15384874073456585933899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 104 (v := 16565465694173997237323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 105 (v := 18926648935608819844171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 136 (v := 20107240556326231147595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 109 (v := 21287832177043642451019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 31 (v := 22468423797761053754443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 93 (v := 23649015418478465057867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 86 (v := 24829607039195876361291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 43 (v := 26010198659913287664715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 151 (v := 27190790280630698968139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 91 (v := 28371381901348110271563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 25 (v := 29551973522065521574987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 175 (v := 30732565142782932878411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 24 (v := 31913156763500344181835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 16 (v := 33093748384217755485259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 23 (v := 34274340004935166788683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 68 (v := 35454931625652578092107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 169 (v := 37816114867087400698955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 121 (v := 40177298108522223305803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 101 (v := 42538481349957045912651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 134 (v := 44899664591391868519499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 182 (v := 47260847832826691126347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 191 (v := 49622031074261513733195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 75 (v := 75595046730044562408523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 91 (v := 76185342540403268060235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 137 (v := 76775638350761973711947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 12 (v := 80317413212914207622219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 98 (v := 81498004833631618925643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 95 (v := 85039779695783852835915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 58 (v := 86220371316501264139339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 122 (v := 94484512661523143263307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 109 (v := 95665104282240554566731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 16 (v := 99206879144392788477003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 186 (v := 100387470765110199780427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 111 (v := 103929245627262433690699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 116 (v := 105109837247979844994123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 4 (v := 113373978593001724118091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 146 (v := 118096345075871369331787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 97 (v := 122818711558741014545483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 60 (v := 151152910455958885827659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 67 (v := 152333502076676297131083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 183 (v := 153514093697393708434507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 95 (v := 154694685318111119737931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 15 (v := 155875276938828531041355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 157 (v := 157055868559545942344779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 55 (v := 158236460180263353648203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 37 (v := 159417051800980764951627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 61 (v := 160597643421698176255051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 7 (v := 161778235042415587558475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 96 (v := 162958826663132998861899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 27 (v := 164139418283850410165323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 123 (v := 165320009904567821468747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 49 (v := 166500601525285232772171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 165 (v := 167681193146002644075595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 80 (v := 170042376387437466682443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 48 (v := 171222968008154877985867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 69 (v := 172403559628872289289291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 166 (v := 173584151249589700592715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 107 (v := 174764742870307111896139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 50 (v := 175945334491024523199563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 155 (v := 177125926111741934502987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 2 (v := 178306517732459345806411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 89 (v := 179487109353176757109835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 84 (v := 180667700973894168413259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 30 (v := 181848292594611579716683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 96 (v := 183028884215328991020107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 55 (v := 184209475836046402323531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 177 (v := 188931842318916047537227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 168 (v := 191293025560350870144075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 105 (v := 193654208801785692750923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 151 (v := 196015392043220515357771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 37 (v := 198376575284655337964619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 81 (v := 200737758526090160571467) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (520, [(11, 12)]), (552, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2288, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2512, [(0, 12), (1, 6), (2, 7), (3, 8), (5, 11), (9, 12), (10, 11), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 11), (9, 12), (10, 11), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 37183004130238989387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37183004130238989387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37183004130238989387 keys moves eq walked)
end FjordLeaf4x47
