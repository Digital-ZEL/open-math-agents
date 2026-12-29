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
import Batch060
import Batch065
import Batch069
import Batch075
import Batch080
import Batch084
import Batch086
import Batch088
import Batch091
import Batch093
import Batch097
import Batch103
import Batch106
import Batch109
import Batch115
import Batch119
import Batch120
import Batch124
import Batch125
import Batch129
import Batch131
import Batch132
import Batch134
import Batch135
import Batch139
import Batch143
import Batch146
import Batch147
import Batch149
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch157
import Batch159
import Batch160
import Batch162
import Batch167
import Batch168
import Batch181
import Batch188
import Batch193
import Batch197
import Batch203
import Batch207
import Batch210
import Batch235
import Batch241
import Batch243
import Batch245
import Batch256
import Batch260
import Batch267
import Batch270
import Batch271
import Batch277
import Batch279
import Batch307
import Batch312
import Batch315
import Batch316
import Batch318
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x38
def keys : List Nat := [20484341846255895627, 610780152204961547339, 1201075962563667199051, 2381667583281078502475, 3562259203998489805899, 4742850824715901109323, 5333146635074606761035, 5923442445433312412747, 7104034066150723716171, 8284625686868135019595, 9465217307585546323019, 11826400549020368929867, 14187583790455191536715, 16548767031890014143563, 18909950273324836750411, 20090541894042248053835, 21271133514759659357259, 22451725135477070660683, 23632316756194481964107, 24812908376911893267531, 25993499997629304570955, 27174091618346715874379, 28354683239064127177803, 30715866480498949784651, 33077049721933772391499, 35438232963368594998347, 37799416204803417605195, 38980007825520828908619, 40160599446238240212043, 41341191066955651515467, 42521782687673062818891, 43702374308390474122315, 44882965929107885425739, 46063557549825296729163, 47244149170542708032587, 49605332411977530639435, 51966515653412353246283, 54327698894847175853131, 56688882136281998459979, 57869473756999409763403, 59050065377716821066827, 60230656998434232370251, 61411248619151643673675, 62591840239869054977099, 63772431860586466280523, 66133615102021288887371, 68494798343456111494219, 70855981584890934101067, 75578348067760579314763, 80300714550630224528459, 85023081033499869742155, 89745447516369514955851, 94467813999239160169547, 99190180482108805383243, 103912546964978450596939, 108634913447848095810635, 226694075519589226153035, 231416442002458871366731, 236138808485328516580427, 240861174968198161794123, 245583541451067807007819, 250305907933937452221515, 255028274416807097435211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 57 (v := 20484341846255895627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 139 (v := 610780152204961547339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 129 (v := 1201075962563667199051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 36 (v := 2381667583281078502475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 11 (v := 3562259203998489805899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 111 (v := 4742850824715901109323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 112 (v := 5333146635074606761035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 173 (v := 5923442445433312412747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 16 (v := 7104034066150723716171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 7 (v := 8284625686868135019595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 53 (v := 9465217307585546323019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 18 (v := 11826400549020368929867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 80 (v := 14187583790455191536715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 59 (v := 16548767031890014143563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 60 (v := 18909950273324836750411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 90 (v := 20090541894042248053835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 10 (v := 21271133514759659357259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 13 (v := 22451725135477070660683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 189 (v := 23632316756194481964107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 62 (v := 24812908376911893267531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 8 (v := 25993499997629304570955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 145 (v := 27174091618346715874379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 109 (v := 28354683239064127177803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 96 (v := 30715866480498949784651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 151 (v := 33077049721933772391499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 42 (v := 35438232963368594998347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 138 (v := 37799416204803417605195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 148 (v := 38980007825520828908619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 6 (v := 40160599446238240212043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 177 (v := 41341191066955651515467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 166 (v := 42521782687673062818891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 77 (v := 43702374308390474122315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 73 (v := 44882965929107885425739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 85 (v := 46063557549825296729163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 25 (v := 47244149170542708032587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 107 (v := 49605332411977530639435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 3 (v := 51966515653412353246283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 109 (v := 54327698894847175853131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 116 (v := 56688882136281998459979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 80 (v := 57869473756999409763403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 96 (v := 59050065377716821066827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 2 (v := 60230656998434232370251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 3 (v := 61411248619151643673675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 177 (v := 62591840239869054977099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 95 (v := 63772431860586466280523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 62 (v := 66133615102021288887371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 80 (v := 68494798343456111494219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 165 (v := 70855981584890934101067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 167 (v := 75578348067760579314763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 35 (v := 80300714550630224528459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 148 (v := 85023081033499869742155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 150 (v := 89745447516369514955851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 172 (v := 94467813999239160169547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 140 (v := 99190180482108805383243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 9 (v := 103912546964978450596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 21 (v := 108634913447848095810635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 44 (v := 226694075519589226153035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 87 (v := 231416442002458871366731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 15 (v := 236138808485328516580427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 79 (v := 240861174968198161794123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 87 (v := 245583541451067807007819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 8 (v := 250305907933937452221515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 45 (v := 255028274416807097435211) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (56, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (88, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (104, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (120, [(11, 12)]), (520, [(0, 3), (1, 10), (2, 11), (4, 7), (5, 8), (6, 12)]), (536, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (568, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (584, [(0, 3), (1, 10), (2, 11), (4, 7), (5, 8), (6, 12)]), (600, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (616, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (2048, [(10, 11)]), (2112, [(10, 11)]), (2176, [(10, 11)]), (2240, [(10, 11)]), (2304, [(10, 11)]), (2368, [(10, 11)]), (2432, [(10, 11)]), (2496, [(10, 11)])]
theorem walked : RowMask.check 20484341846255895627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20484341846255895627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20484341846255895627 keys moves eq walked)
end FjordLeaf5x38
namespace FjordLeaf5x39
def keys : List Nat := [20772572222407607371, 4743139055092052821067, 9465505537961698034763, 18910238503700988462155, 28354971469440278889547, 37799704435179569316939, 42522070918049214530635, 47244437400918859744331, 56689170366658150171723, 66133903332397440599115, 75578636298136731026507, 80301002781006376240203, 85023369263876021453899, 94468102229615311881291, 103912835195354602308683, 151136500024051054445643, 160581232989790344873035, 170025965955529635300427, 179470698921268925727819, 226694363749965377864779, 236139096715704668292171, 245583829681443958719563, 255028562647183249146955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 92 (v := 20772572222407607371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 141 (v := 4743139055092052821067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 84 (v := 9465505537961698034763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 87 (v := 18910238503700988462155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 130 (v := 28354971469440278889547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 160 (v := 37799704435179569316939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 183 (v := 42522070918049214530635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 43 (v := 47244437400918859744331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 123 (v := 56689170366658150171723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 69 (v := 66133903332397440599115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 9 (v := 75578636298136731026507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 63 (v := 80301002781006376240203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 169 (v := 85023369263876021453899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 184 (v := 94468102229615311881291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 19 (v := 103912835195354602308683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 158 (v := 151136500024051054445643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 165 (v := 160581232989790344873035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 142 (v := 170025965955529635300427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 46 (v := 179470698921268925727819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 77 (v := 226694363749965377864779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 35 (v := 236139096715704668292171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 98 (v := 245583829681443958719563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 54 (v := 255028562647183249146955) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 20772572222407607371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20772572222407607371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20772572222407607371 keys moves eq walked)
end FjordLeaf5x39
namespace FjordLeaf5x40
def keys : List Nat := [21060802598559319115, 611356612957264970827, 1201652423315970622539, 2382244044033381925963, 3562835664750793229387, 4743427285468204532811, 5333723095826910184523, 5924018906185615836235, 7104610526903027139659, 8285202147620438443083, 9465793768337849746507, 11826977009772672353355, 14188160251207494960203, 16549343492642317567051, 18910526734077140173899, 20091118354794551477323, 21271709975511962780747, 22452301596229374084171, 23632893216946785387595, 24813484837664196691019, 25994076458381607994443, 27174668079099019297867, 28355259699816430601291, 30716442941251253208139, 33077626182686075814987, 35438809424120898421835, 37799992665555721028683, 38390288475914426680395, 38980584286273132332107, 40161175906990543635531, 41341767527707954938955, 42522359148425366242379, 43112654958784071894091, 43702950769142777545803, 44883542389860188849227, 46064134010577600152651, 47244725631295011456075, 49605908872729834062923, 51967092114164656669771, 54328275355599479276619, 56689458597034301883467, 57870050217751713186891, 59050641838469124490315, 60231233459186535793739, 61411825079903947097163, 62592416700621358400587, 63773008321338769704011, 64953599942056181007435, 66134191562773592310859, 68495374804208414917707, 70856558045643237524555, 73217741287078060131403, 75578924528512882738251, 80301291011382527951947, 85023657494252173165643, 89746023977121818379339, 94468390459991463593035, 99190756942861108806731, 103913123425730754020427, 108635489908600399234123, 151136788254427206157387, 152317379875144617460811, 153497971495862028764235, 154678563116579440067659, 160581521220166496584779, 162942704461601319191627, 170026254185905787012171, 171206845806623198315595, 172387437427340609619019, 173568029048058020922443, 179470987151645077439563, 181832170393079900046411, 226694651980341529576523, 236139384946080820003915, 245584117911820110431307, 255028850877559400858699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 104 (v := 21060802598559319115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 144 (v := 611356612957264970827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 134 (v := 1201652423315970622539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 41 (v := 2382244044033381925963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 16 (v := 3562835664750793229387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 153 (v := 4743427285468204532811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 117 (v := 5333723095826910184523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 178 (v := 5924018906185615836235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 20 (v := 7104610526903027139659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 12 (v := 8285202147620438443083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 96 (v := 9465793768337849746507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 23 (v := 11826977009772672353355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 85 (v := 14188160251207494960203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 63 (v := 16549343492642317567051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 95 (v := 18910526734077140173899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 91 (v := 20091118354794551477323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 12 (v := 21271709975511962780747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 14 (v := 22452301596229374084171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 190 (v := 23632893216946785387595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 63 (v := 24813484837664196691019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 9 (v := 25994076458381607994443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 146 (v := 27174668079099019297867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 141 (v := 28355259699816430601291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 101 (v := 30716442941251253208139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 156 (v := 33077626182686075814987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 46 (v := 35438809424120898421835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 169 (v := 37799992665555721028683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 99 (v := 38390288475914426680395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 150 (v := 38980584286273132332107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 11 (v := 40161175906990543635531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 179 (v := 41341767527707954938955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 190 (v := 42522359148425366242379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 149 (v := 43112654958784071894091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 79 (v := 43702950769142777545803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 77 (v := 44883542389860188849227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 87 (v := 46064134010577600152651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 52 (v := 47244725631295011456075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 111 (v := 49605908872729834062923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 8 (v := 51967092114164656669771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 113 (v := 54328275355599479276619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 126 (v := 56689458597034301883467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 81 (v := 57870050217751713186891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 98 (v := 59050641838469124490315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 3 (v := 60231233459186535793739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 4 (v := 61411825079903947097163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 178 (v := 62592416700621358400587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 96 (v := 63773008321338769704011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 135 (v := 64953599942056181007435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 75 (v := 66134191562773592310859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 84 (v := 68495374804208414917707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 170 (v := 70856558045643237524555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 0 (v := 73217741287078060131403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 21 (v := 75578924528512882738251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 75 (v := 80301291011382527951947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 175 (v := 85023657494252173165643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 155 (v := 89746023977121818379339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 190 (v := 94468390459991463593035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 141 (v := 99190756942861108806731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 24 (v := 103913123425730754020427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 26 (v := 108635489908600399234123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 170 (v := 151136788254427206157387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 38 (v := 152317379875144617460811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 134 (v := 153497971495862028764235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 77 (v := 154678563116579440067659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 177 (v := 160581521220166496584779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 68 (v := 162942704461601319191627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 150 (v := 170026254185905787012171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 38 (v := 171206845806623198315595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 52 (v := 172387437427340609619019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 161 (v := 173568029048058020922443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 57 (v := 179470987151645077439563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 22 (v := 181832170393079900046411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 89 (v := 226694651980341529576523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 41 (v := 236139384946080820003915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 103 (v := 245584117911820110431307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 59 (v := 255028850877559400858699) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (632, [(11, 12)])]
theorem walked : RowMask.check 21060802598559319115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21060802598559319115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21060802598559319115 keys moves eq walked)
end FjordLeaf5x40
