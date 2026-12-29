import Batch005
import Batch006
import Batch016
import Batch022
import Batch027
import Batch032
import Batch033
import Batch042
import Batch050
import Batch055
import Batch056
import Batch059
import Batch062
import Batch074
import Batch075
import Batch080
import Batch083
import Batch086
import Batch096
import Batch097
import Batch100
import Batch103
import Batch104
import Batch114
import Batch123
import Batch138
import Batch143
import Batch166
import Batch167
import Batch173
import Batch180
import Batch197
import Batch200
import Batch234
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch251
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
import Batch288
import Batch306
import Batch309
import Batch312
import Batch318
import Group00
import Group02
import Group03
import Group05
import Group06
import Group08
import Group09
import Group11
import Group17
import Group19
import Group20
import Group30
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf3x18
def keys : List Nat := [13859002397576070219, 9458591968136866497611, 18903324933876156925003, 28348057899615447352395, 37792790865354737779787, 47237523831094028207179, 75571722728311899489355, 94461188659790480344139, 151129586454226222908491, 188908518317183384618059, 226687450180140546327627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 171 (v := 13859002397576070219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 93 (v := 9458591968136866497611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 133 (v := 18903324933876156925003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 174 (v := 28348057899615447352395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 108 (v := 37792790865354737779787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 81 (v := 47237523831094028207179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 132 (v := 75571722728311899489355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 100 (v := 94461188659790480344139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 66 (v := 151129586454226222908491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 74 (v := 188908518317183384618059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 30 (v := 226687450180140546327627) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13859002397576070219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13859002397576070219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13859002397576070219 keys moves eq walked)
end BirchLeaf3x18
namespace BirchLeaf3x19
def keys : List Nat := [14435463149879493707, 1195027083867290797131, 2375618704584702100555, 4736801946019524707403, 7097985187454347314251, 9459168428889169921099, 10639760049606581224523, 11820351670323992527947, 18903901394628460348491, 20084493015345871651915, 21265084636063282955339, 28348634360367750775883, 29529225981085162079307, 30709817601802573382731, 37793367326107041203275, 40154550567541863810123, 47238100291846331630667, 49599283533281154237515, 75572299189064202912843, 76752890809781614216267, 80294665671933848126539, 94461765120542783767627, 95642356741260195071051, 151130162914978526331979, 153491346156413348938827, 155852529397848171545675, 158213712639282994152523, 188909094777935688041547, 191270278019370510648395, 226688026640892849751115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 10 (v := 14435463149879493707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 29 (v := 1195027083867290797131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 72 (v := 2375618704584702100555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 163 (v := 4736801946019524707403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 125 (v := 7097985187454347314251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 113 (v := 9459168428889169921099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 179 (v := 10639760049606581224523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 125 (v := 11820351670323992527947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 147 (v := 18903901394628460348491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 56 (v := 20084493015345871651915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 137 (v := 21265084636063282955339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 187 (v := 28348634360367750775883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 145 (v := 29529225981085162079307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 26 (v := 30709817601802573382731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 137 (v := 37793367326107041203275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 85 (v := 40154550567541863810123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 101 (v := 47238100291846331630667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 41 (v := 49599283533281154237515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 158 (v := 75572299189064202912843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 54 (v := 76752890809781614216267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 111 (v := 80294665671933848126539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 111 (v := 94461765120542783767627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 78 (v := 95642356741260195071051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 96 (v := 151130162914978526331979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 79 (v := 153491346156413348938827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 34 (v := 155852529397848171545675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 186 (v := 158213712639282994152523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 100 (v := 188909094777935688041547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 159 (v := 191270278019370510648395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 53 (v := 226688026640892849751115) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2656, [(0, 6), (5, 12), (10, 12), (11, 12)]), (3136, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 14435463149879493707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14435463149879493707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14435463149879493707 keys moves eq walked)
end BirchLeaf3x19
namespace BirchLeaf3x20
def keys : List Nat := [15011923902182917195, 2376195165337005524043, 4737378406771828130891, 9459744889641473344587, 11820928131076295951435, 18904477855380763771979, 21265661096815586378827, 28349210821120054199371, 30710394062554876806219, 37793943786859344626763, 40155127028294167233611, 47238676752598635054155, 49599859994033457661003, 75572875649816506336331, 80295242132686151550027, 94462341581295087191115, 151130739375730829755467, 155853105858600474969163, 188909671238687991465035, 226688603101645153174603, 231410969584514798388299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 34 (v := 15011923902182917195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 96 (v := 2376195165337005524043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 185 (v := 4737378406771828130891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 128 (v := 9459744889641473344587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 139 (v := 11820928131076295951435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 161 (v := 18904477855380763771979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 148 (v := 21265661096815586378827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 7 (v := 28349210821120054199371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 37 (v := 30710394062554876806219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 159 (v := 37793943786859344626763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 101 (v := 40155127028294167233611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 116 (v := 47238676752598635054155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 52 (v := 49599859994033457661003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 176 (v := 75572875649816506336331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 127 (v := 80295242132686151550027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 120 (v := 94462341581295087191115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 119 (v := 151130739375730829755467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 55 (v := 155853105858600474969163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 121 (v := 188909671238687991465035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 68 (v := 226688603101645153174603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 12 (v := 231410969584514798388299) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 15011923902182917195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15011923902182917195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15011923902182917195 keys moves eq walked)
end BirchLeaf3x20
namespace BirchLeaf3x21
def keys : List Nat := [15588384654486340683, 2376771626089308947531, 4737954867524131554379, 7099138108958954161227, 9460321350393776768075, 11821504591828599374923, 18905054316133067195467, 21266237557567889802315, 28349787281872357622859, 30710970523307180229707, 75573452110568809759819, 80295818593438454973515, 94462918042047390614603, 226689179562397456598091, 231411546045267101811787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 41 (v := 15588384654486340683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 30 (v := 2376771626089308947531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 77 (v := 4737954867524131554379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 3 (v := 7099138108958954161227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 1 (v := 9460321350393776768075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 89 (v := 11821504591828599374923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 67 (v := 18905054316133067195467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 53 (v := 21266237557567889802315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 13 (v := 28349787281872357622859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 69 (v := 30710970523307180229707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 72 (v := 75573452110568809759819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 15 (v := 80295818593438454973515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 59 (v := 94462918042047390614603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 28 (v := 226689179562397456598091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 86 (v := 231411546045267101811787) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(16, [(1, 2), (3, 4), (8, 9), (10, 11)]), (48, [(1, 2), (3, 4), (8, 9), (10, 11)]), (144, [(1, 2), (3, 4), (8, 9), (10, 11)]), (176, [(1, 2), (3, 4), (8, 9), (10, 11)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (272, [(1, 2), (3, 4), (8, 9), (10, 11)]), (304, [(1, 2), (3, 4), (8, 9), (10, 11)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(1, 2), (3, 4), (8, 9), (10, 11)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (512, [(1, 2), (3, 4), (8, 9), (10, 11)]), (544, [(1, 2), (3, 4), (8, 9), (10, 11)]), (576, [(1, 2), (3, 4), (8, 9), (10, 11)]), (608, [(1, 2), (3, 4), (8, 9), (10, 11)]), (640, [(1, 2), (3, 4), (8, 9), (10, 11)]), (672, [(1, 2), (3, 4), (8, 9), (10, 11)]), (704, [(1, 2), (3, 4), (8, 9), (10, 11)]), (1040, [(1, 2), (3, 4), (8, 9), (10, 11)]), (1296, [(1, 2), (3, 4), (8, 9), (10, 11)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2048, [(1, 2), (3, 4), (8, 9), (10, 11)]), (2112, [(1, 2), (3, 4), (8, 9), (10, 11)]), (2560, [(1, 2), (3, 4), (8, 9), (10, 11)]), (2624, [(1, 2), (3, 4), (8, 9), (10, 11)])]
theorem walked : RowMask.check 15588384654486340683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15588384654486340683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15588384654486340683 keys moves eq walked)
end BirchLeaf3x21
namespace BirchLeaf3x22
def keys : List Nat := [18470688416003458123, 75576334414330326877259, 151134198140244650296395, 226692061866158973715531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 153 (v := 18470688416003458123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 80 (v := 75576334414330326877259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 32 (v := 151134198140244650296395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 157 (v := 226692061866158973715531) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18470688416003458123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18470688416003458123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18470688416003458123 keys moves eq walked)
end BirchLeaf3x22
namespace BirchLeaf3x23
def keys : List Nat := [18758918792155169867, 1199350539509566473291, 2379942160226977776715, 3560533780944389080139, 4741125401661800383563, 7102308643096622990411, 9463491884531445597259, 10644083505248856900683, 11824675125966268204107, 13005266746683679507531, 18908224850270736024651, 20088816470988147328075, 21269408091705558631499, 22449999712422969934923, 28352957816010026452043, 29533549436727437755467, 30714141057444849058891, 31894732678162260362315, 75576622644706478589003, 76757214265423889892427, 80298989127576123802699, 94466088576185059443787, 95646680196902470747211, 151134486370620802008139, 152315077991338213311563, 153495669612055624614987, 154676261232773035918411, 155856852853490447221835, 158218036094925269828683, 160579219336360092435531, 161759810957077503738955, 162940402577794915042379, 164120994198512326345803, 170023952302099382862923, 171204543922816794166347, 172385135543534205469771, 173565727164251616773195, 179468685267838673290315, 180649276888556084593739, 181829868509273495897163, 183010460129990907200587, 226692350096535125427275, 227872941717252536730699, 245581816028013706282059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 177 (v := 18758918792155169867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 84 (v := 1199350539509566473291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 158 (v := 2379942160226977776715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 172 (v := 3560533780944389080139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 48 (v := 4741125401661800383563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 169 (v := 7102308643096622990411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 186 (v := 9463491884531445597259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 26 (v := 10644083505248856900683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 178 (v := 11824675125966268204107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 103 (v := 13005266746683679507531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 5 (v := 18908224850270736024651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 73 (v := 20088816470988147328075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 173 (v := 21269408091705558631499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 2 (v := 22449999712422969934923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 55 (v := 28352957816010026452043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 175 (v := 29533549436727437755467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 71 (v := 30714141057444849058891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 188 (v := 31894732678162260362315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 102 (v := 75576622644706478589003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 84 (v := 76757214265423889892427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 168 (v := 80298989127576123802699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 143 (v := 94466088576185059443787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 86 (v := 95646680196902470747211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 56 (v := 151134486370620802008139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 15 (v := 152315077991338213311563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 107 (v := 153495669612055624614987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 68 (v := 154676261232773035918411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 87 (v := 155856852853490447221835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 12 (v := 158218036094925269828683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 80 (v := 160579219336360092435531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 174 (v := 161759810957077503738955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 51 (v := 162940402577794915042379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 18 (v := 164120994198512326345803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 63 (v := 170023952302099382862923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 27 (v := 171204543922816794166347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 37 (v := 172385135543534205469771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 158 (v := 173565727164251616773195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 168 (v := 179468685267838673290315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 68 (v := 180649276888556084593739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 9 (v := 181829868509273495897163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 88 (v := 183010460129990907200587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 179 (v := 226692350096535125427275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 4 (v := 227872941717252536730699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 64 (v := 245581816028013706282059) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3136, [(0, 6), (5, 12)]), (3344, [(0, 9), (1, 8), (2, 10), (3, 4), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (3, 10), (4, 11), (5, 10), (6, 12), (7, 12), (9, 11), (11, 12)])]
theorem walked : RowMask.check 18758918792155169867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18758918792155169867) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18758918792155169867 keys moves eq walked)
end BirchLeaf3x23
