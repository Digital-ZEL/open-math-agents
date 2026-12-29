import Batch006
import Batch016
import Batch022
import Batch033
import Batch050
import Batch065
import Batch097
import Batch106
import Batch115
import Batch120
import Batch123
import Batch129
import Batch138
import Batch145
import Batch157
import Batch160
import Batch167
import Batch180
import Batch188
import Batch193
import Batch206
import Batch210
import Batch235
import Batch243
import Batch248
import Batch256
import Batch262
import Batch276
import Batch280
import Batch306
import Batch312
import Batch314
import Batch316
import Batch321
import Group00
import Group01
import Group02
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
namespace EmberLeaf7x25
def keys : List Nat := [19043189965463782475, 1199634810682875085899, 2380226431400286389323, 4741409672835108996171, 9463776155704754209867, 14186142638574399423563, 28353242087183335064651, 33075608570052980278347, 37797975052922625492043, 38978566673640036795467, 40159158294357448098891, 42520341535792270705739, 47242708018661915919435, 51965074501531561133131, 66132173950140496774219, 70854540433010141987915, 75576906915879787201611, 80299273398749432415307, 85021639881619077629003, 89744006364488722842699, 103911105813097658483787, 108633472295967303697483, 151134770641794110620747, 153495953883228933227595, 155857137124663755834443, 160579503607533401048139, 165301870090403046261835, 179468969539011981902923, 184191336021881627116619, 226692634367708434039883, 231415000850578079253579, 236137367333447724467275, 240859733816317369680971, 255026833264926305322059, 259749199747795950535755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 187 (v := 19043189965463782475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 94 (v := 1199634810682875085899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 168 (v := 2380226431400286389323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 57 (v := 4741409672835108996171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 191 (v := 9463776155704754209867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 41 (v := 14186142638574399423563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 59 (v := 28353242087183335064651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 126 (v := 33075608570052980278347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 85 (v := 37797975052922625492043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 123 (v := 38978566673640036795467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 152 (v := 40159158294357448098891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 120 (v := 42520341535792270705739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 173 (v := 47242708018661915919435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 174 (v := 51965074501531561133131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 35 (v := 66132173950140496774219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 150 (v := 70854540433010141987915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 111 (v := 75576906915879787201611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 177 (v := 80299273398749432415307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 122 (v := 85021639881619077629003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 131 (v := 89744006364488722842699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 179 (v := 103911105813097658483787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 6 (v := 108633472295967303697483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 66 (v := 151134770641794110620747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 117 (v := 153495953883228933227595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 96 (v := 155857137124663755834443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 85 (v := 160579503607533401048139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 78 (v := 165301870090403046261835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 172 (v := 179468969539011981902923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 28 (v := 184191336021881627116619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 188 (v := 226692634367708434039883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 45 (v := 231415000850578079253579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 183 (v := 236137367333447724467275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 62 (v := 240859733816317369680971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 23 (v := 255026833264926305322059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 164 (v := 259749199747795950535755) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (608, [(4, 5), (11, 12)]), (624, [(11, 12)]), (656, [(11, 12)]), (672, [(4, 5), (11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (736, [(4, 5), (11, 12)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(11, 12)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(11, 12)]), (864, [(7, 8)]), (880, [(11, 12)]), (912, [(11, 12)]), (928, [(4, 5), (11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1008, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2144, [(4, 5), (11, 12)]), (2208, [(4, 5), (11, 12)]), (2272, [(4, 5), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2464, [(4, 5), (11, 12)]), (2528, [(4, 5), (11, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 19043189965463782475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19043189965463782475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19043189965463782475 keys moves eq walked)
end EmberLeaf7x25
namespace EmberLeaf7x26
def keys : List Nat := [19331420341615494219, 609627230700321145931, 1199923041059026797643, 2380514661776438101067, 2970810472135143752779, 3561106282493849404491, 4741697903211260707915, 5331993713569966359627, 5922289523928672011339, 7102881144646083314763, 8283472765363494618187, 9464064386080905921611, 10644656006798317225035, 11825247627515728528459, 13005839248233139831883, 14186430868950551135307, 15367022489667962438731, 16547614110385373742155, 17728205731102785045579, 28353530317559486776395, 29534121938276898079819, 30714713558994309383243, 31895305179711720686667, 33075896800429131990091, 34256488421146543293515, 35437080041863954596939, 36617671662581365900363, 37798263283298777203787, 38388559093657482855499, 38978854904016188507211, 40159446524733599810635, 40749742335092305462347, 41340038145451011114059, 42520629766168422417483, 43110925576527128069195, 43701221386885833720907, 44881813007603245024331, 46062404628320656327755, 47242996249038067631179, 48423587869755478934603, 49604179490472890238027, 50784771111190301541451, 51965362731907712844875, 53145954352625124148299, 54326545973342535451723, 55507137594059946755147, 66132462180516648485963, 67313053801234059789387, 68493645421951471092811, 69674237042668882396235, 70854828663386293699659, 72035420284103705003083, 73216011904821116306507, 74396603525538527609931, 75577195146255938913355, 80299561629125584127051, 85021928111995229340747, 89744294594864874554443, 103911394043473810195531, 108633760526343455409227, 151135058872170262332491, 153496242113605084939339, 155857425355039907546187, 158218608596474730153035, 160579791837909552759883, 162940975079344375366731, 165302158320779197973579, 167663341562214020580427, 179469257769388133614667, 181830441010822956221515, 184191624252257778828363, 186552807493692601435211, 226692922598084585751627, 231415289080954230965323, 236137655563823876179019, 240860022046693521392715, 255027121495302457033803, 259749487978172102247499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 44 (v := 19331420341615494219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 91 (v := 609627230700321145931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 50 (v := 1199923041059026797643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 31 (v := 2380514661776438101067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 70 (v := 2970810472135143752779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 20 (v := 3561106282493849404491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 79 (v := 4741697903211260707915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 4 (v := 5331993713569966359627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 44 (v := 5922289523928672011339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 4 (v := 7102881144646083314763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 59 (v := 8283472765363494618187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 3 (v := 9464064386080905921611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 50 (v := 10644656006798317225035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 90 (v := 11825247627515728528459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 31 (v := 13005839248233139831883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 58 (v := 14186430868950551135307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 81 (v := 15367022489667962438731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 6 (v := 16547614110385373742155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 30 (v := 17728205731102785045579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 15 (v := 28353530317559486776395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 44 (v := 29534121938276898079819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 70 (v := 30714713558994309383243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 94 (v := 31895305179711720686667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 11 (v := 33075896800429131990091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 27 (v := 34256488421146543293515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 40 (v := 35437080041863954596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 54 (v := 36617671662581365900363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 95 (v := 37798263283298777203787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 29 (v := 38388559093657482855499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 49 (v := 38978854904016188507211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 76 (v := 40159446524733599810635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 0 (v := 40749742335092305462347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 9 (v := 41340038145451011114059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 43 (v := 42520629766168422417483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 61 (v := 43110925576527128069195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 76 (v := 43701221386885833720907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 0 (v := 44881813007603245024331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 16 (v := 46062404628320656327755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 35 (v := 47242996249038067631179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 62 (v := 48423587869755478934603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 75 (v := 49604179490472890238027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 91 (v := 50784771111190301541451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 3 (v := 51965362731907712844875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 13 (v := 53145954352625124148299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 16 (v := 54326545973342535451723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 25 (v := 55507137594059946755147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 91 (v := 66132462180516648485963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 6 (v := 67313053801234059789387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 7 (v := 68493645421951471092811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 16 (v := 69674237042668882396235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 18 (v := 70854828663386293699659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 28 (v := 72035420284103705003083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 30 (v := 73216011904821116306507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 38 (v := 74396603525538527609931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 74 (v := 75577195146255938913355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 17 (v := 80299561629125584127051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 90 (v := 85021928111995229340747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 37 (v := 89744294594864874554443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 22 (v := 103911394043473810195531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 40 (v := 108633760526343455409227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 33 (v := 151135058872170262332491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 21 (v := 153496242113605084939339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 90 (v := 155857425355039907546187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 55 (v := 158218608596474730153035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 93 (v := 160579791837909552759883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 36 (v := 162940975079344375366731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 60 (v := 165302158320779197973579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 81 (v := 167663341562214020580427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 10 (v := 179469257769388133614667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 31 (v := 181830441010822956221515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 40 (v := 184191624252257778828363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 48 (v := 186552807493692601435211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 30 (v := 226692922598084585751627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 88 (v := 231415289080954230965323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 16 (v := 236137655563823876179019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 26 (v := 240860022046693521392715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 40 (v := 255027121495302457033803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 45 (v := 259749487978172102247499) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(4, 5), (11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (536, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(4, 5), (11, 12)]), (632, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 19331420341615494219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19331420341615494219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19331420341615494219 keys moves eq walked)
end EmberLeaf7x26
