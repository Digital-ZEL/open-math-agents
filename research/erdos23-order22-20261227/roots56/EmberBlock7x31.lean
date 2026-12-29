import Batch007
import Batch012
import Batch016
import Batch023
import Batch028
import Batch033
import Batch036
import Batch038
import Batch043
import Batch046
import Batch051
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch070
import Batch097
import Batch100
import Batch103
import Batch105
import Batch106
import Batch108
import Batch109
import Batch115
import Batch119
import Batch120
import Batch124
import Batch125
import Batch129
import Batch130
import Batch131
import Batch132
import Batch134
import Batch135
import Batch139
import Batch141
import Batch143
import Batch144
import Batch146
import Batch147
import Batch157
import Batch158
import Batch159
import Batch160
import Batch161
import Batch162
import Batch168
import Batch181
import Batch188
import Batch193
import Batch207
import Batch210
import Batch235
import Batch241
import Batch243
import Batch245
import Batch256
import Batch258
import Batch260
import Batch261
import Batch277
import Batch278
import Batch279
import Batch307
import Batch315
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x29
def keys : List Nat := [20772572222374052939, 4743139055092019266635, 9465505537961664480331, 28354971469440245335115, 37799704435179535762507, 42522070918049180976203, 47244437400918826189899, 66133903332397407044683, 75578636298136697472075, 80301002781006342685771, 85023369263875987899467, 103912835195354568754251, 151136500024051020891211, 160581232989790311318603, 179470698921268892173387, 226694363749965344310347, 236139096715704634737739, 255028562647183215592523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 91 (v := 20772572222374052939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 140 (v := 4743139055092019266635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 83 (v := 9465505537961664480331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 129 (v := 28354971469440245335115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 159 (v := 37799704435179535762507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 182 (v := 42522070918049180976203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 42 (v := 47244437400918826189899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 68 (v := 66133903332397407044683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 8 (v := 75578636298136697472075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 62 (v := 80301002781006342685771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 168 (v := 85023369263875987899467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 18 (v := 103912835195354568754251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 157 (v := 151136500024051020891211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 164 (v := 160581232989790311318603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 45 (v := 179470698921268892173387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 76 (v := 226694363749965344310347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 34 (v := 236139096715704634737739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 53 (v := 255028562647183215592523) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 20772572222374052939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20772572222374052939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20772572222374052939 keys moves eq walked)
end EmberLeaf7x29
namespace EmberLeaf7x30
def keys : List Nat := [21060802598525764683, 611356612957231416395, 1201652423315937068107, 3562835664750759674955, 4743427285468170978379, 5333723095826876630091, 5924018906185582281803, 8285202147620404888651, 9465793768337816192075, 10646385389055227495499, 13007568630490050102347, 14188160251207461405771, 15368751871924872709195, 17729935113359695316043, 28355259699816397046859, 29535851320533808350283, 31897034561968630957131, 33077626182686042260555, 34258217803403453563979, 36619401044838276170827, 37799992665555687474251, 38390288475914393125963, 38980584286273098777675, 41341767527707921384523, 42522359148425332687947, 43112654958784038339659, 43702950769142743991371, 46064134010577566598219, 47244725631294977901643, 48425317252012389205067, 50786500493447211811915, 51967092114164623115339, 53147683734882034418763, 55508866976316857025611, 66134191562773558756427, 67314783183490970059851, 69675966424925792666699, 70856558045643203970123, 72037149666360615273547, 74398332907795437880395, 75578924528512849183819, 80301291011382494397515, 85023657494252139611211, 89746023977121784824907, 103913123425730720465995, 108635489908600365679691, 151136788254427172602955, 152317379875144583906379, 154678563116579406513227, 160581521220166463030347, 161762112840883874333771, 164123296082318696940619, 179470987151645043885131, 180651578772362455188555, 183012762013797277795403, 226694651980341496022091, 236139384946080786449483, 255028850877559367304267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 103 (v := 21060802598525764683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 143 (v := 611356612957231416395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 133 (v := 1201652423315937068107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 15 (v := 3562835664750759674955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 152 (v := 4743427285468170978379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 116 (v := 5333723095826876630091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 177 (v := 5924018906185582281803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 11 (v := 8285202147620404888651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 95 (v := 9465793768337816192075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 47 (v := 10646385389055227495499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 118 (v := 13007568630490050102347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 84 (v := 14188160251207461405771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 88 (v := 15368751871924872709195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 75 (v := 17729935113359695316043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 140 (v := 28355259699816397046859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 190 (v := 29535851320533808350283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 8 (v := 31897034561968630957131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 155 (v := 33077626182686042260555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 12 (v := 34258217803403453563979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 148 (v := 36619401044838276170827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 168 (v := 37799992665555687474251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 98 (v := 38390288475914393125963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 149 (v := 38980584286273098777675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 178 (v := 41341767527707921384523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 189 (v := 42522359148425332687947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 148 (v := 43112654958784038339659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 78 (v := 43702950769142743991371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 86 (v := 46064134010577566598219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 51 (v := 47244725631294977901643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 110 (v := 48425317252012389205067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 108 (v := 50786500493447211811915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 7 (v := 51967092114164623115339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 137 (v := 53147683734882034418763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 165 (v := 55508866976316857025611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 74 (v := 66134191562773558756427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 96 (v := 67314783183490970059851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 164 (v := 69675966424925792666699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 169 (v := 70856558045643203970123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 76 (v := 72037149666360615273547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 27 (v := 74398332907795437880395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 20 (v := 75578924528512849183819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 74 (v := 80301291011382494397515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 174 (v := 85023657494252139611211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 154 (v := 89746023977121784824907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 23 (v := 103913123425730720465995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 25 (v := 108635489908600365679691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 169 (v := 151136788254427172602955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 37 (v := 152317379875144583906379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 76 (v := 154678563116579406513227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 176 (v := 160581521220166463030347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 188 (v := 161762112840883874333771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 23 (v := 164123296082318696940619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 56 (v := 179470987151645043885131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 79 (v := 180651578772362455188555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 93 (v := 183012762013797277795403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 88 (v := 226694651980341496022091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 40 (v := 236139384946080786449483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 58 (v := 255028850877559367304267) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (96, [(4, 5)]), (104, [(11, 12)]), (120, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5)]), (480, [(4, 5)]), (536, [(11, 12)]), (544, [(4, 5)]), (552, [(11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (608, [(4, 5)]), (616, [(11, 12)]), (632, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (928, [(4, 5)]), (992, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2080, [(4, 5)]), (2208, [(4, 5)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2464, [(4, 5)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 21060802598525764683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21060802598525764683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21060802598525764683 keys moves eq walked)
end EmberLeaf7x30
namespace EmberLeaf7x31
def keys : List Nat := [21349032974677476427, 1201940653692088779851, 2382532274409500083275, 4743715515844322690123, 5924307136561733993547, 7104898757279145296971, 9466081998713967903819, 10646673619431379207243, 11827265240148790510667, 14188448481583613117515, 28355547930192548758603, 29536139550909960062027, 30716731171627371365451, 33077914413062193972299, 37800280895931839185995, 38980872516649250489419, 40161464137366661792843, 42522647378801484399691, 43703238999518895703115, 44883830620236307006539, 47245013861671129613387, 48425605482388540916811, 49606197103105952220235, 51967380344540774827083, 66134479793149710468171, 67315071413867121771595, 68495663034584533075019, 70856846276019355681867, 75579212758889000895563, 80301579241758646109259, 85023945724628291322955, 89746312207497936536651, 103913411656106872177739, 108635778138976517391435, 151137076484803324314699, 153498259726238146921547, 160581809450542614742091, 162942992691977437348939, 179471275382021195596875, 181832458623456018203723, 226694940210717647733835, 236139673176456938161227, 255029139107935519016011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 109 (v := 21349032974677476427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 139 (v := 1201940653692088779851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 46 (v := 2382532274409500083275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 158 (v := 4743715515844322690123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 183 (v := 5924307136561733993547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 25 (v := 7104898757279145296971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 98 (v := 9466081998713967903819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 49 (v := 10646673619431379207243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 25 (v := 11827265240148790510667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 86 (v := 14188448481583613117515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 142 (v := 28355547930192548758603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 191 (v := 29536139550909960062027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 102 (v := 30716731171627371365451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 157 (v := 33077914413062193972299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 173 (v := 37800280895931839185995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 154 (v := 38980872516649250489419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 12 (v := 40161464137366661792843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 2 (v := 42522647378801484399691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 82 (v := 43703238999518895703115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 78 (v := 44883830620236307006539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 54 (v := 47245013861671129613387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 112 (v := 48425605482388540916811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 112 (v := 49606197103105952220235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 9 (v := 51967380344540774827083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 76 (v := 66134479793149710468171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 97 (v := 67315071413867121771595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 85 (v := 68495663034584533075019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 171 (v := 70856846276019355681867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 26 (v := 75579212758889000895563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 80 (v := 80301579241758646109259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 177 (v := 85023945724628291322955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 156 (v := 89746312207497936536651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 25 (v := 103913411656106872177739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 27 (v := 108635778138976517391435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 175 (v := 151137076484803324314699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 139 (v := 153498259726238146921547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 179 (v := 160581809450542614742091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 70 (v := 162942992691977437348939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 58 (v := 179471275382021195596875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 23 (v := 181832458623456018203723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 94 (v := 226694940210717647733835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 43 (v := 236139673176456938161227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 60 (v := 255029139107935519016011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (736, [(4, 5), (11, 12)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(11, 12)]), (864, [(7, 8)]), (880, [(11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1008, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 21349032974677476427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21349032974677476427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21349032974677476427 keys moves eq walked)
end EmberLeaf7x31
