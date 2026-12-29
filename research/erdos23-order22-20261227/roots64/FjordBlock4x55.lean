import Batch010
import Batch013
import Batch017
import Batch024
import Batch025
import Batch028
import Batch035
import Batch039
import Batch044
import Batch046
import Batch053
import Batch054
import Batch056
import Batch061
import Batch062
import Batch066
import Batch067
import Batch069
import Batch077
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch117
import Batch119
import Batch124
import Batch125
import Batch131
import Batch134
import Batch140
import Batch141
import Batch144
import Batch170
import Batch171
import Batch174
import Batch182
import Batch184
import Batch189
import Batch190
import Batch191
import Batch199
import Batch200
import Batch204
import Batch205
import Batch207
import Batch208
import Batch215
import Batch216
import Batch220
import Batch222
import Batch223
import Batch238
import Batch244
import Batch249
import Batch252
import Batch269
import Batch271
import Batch273
import Batch274
import Batch286
import Batch289
import Batch291
import Batch292
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x54
def keys : List Nat := [42082920524818089035, 1222674541242229392459, 2403266161959640695883, 4764449403394463302731, 7125632644829285909579, 9486815886264108516427, 10667407506981519819851, 11847999127698931123275, 14209182369133753730123, 18931548852003398943819, 20112140472720810247243, 21292732093438221550667, 23653915334873044157515, 26015098576307866764363, 28376281817742689371211, 30737465059177511978059, 33098648300612334584907, 37821014783481979798603, 40182198024916802405451, 42543381266351625012299, 44904564507786447619147, 47265747749221270225995, 49626930990656092832843, 75599946646439141508171, 76780538267156552811595, 80322313129308786721867, 85044679612178431935563, 86225271232895843238987, 94489412577917722362955, 95670004198635133666379, 99211779060787367576651, 103934145543657012790347, 113378878509396303217739, 118101244992265948431435, 122823611475135593645131, 151157810372353464927307, 153518993613788287534155, 155880176855223110141003, 158241360096657932747851, 170047276303832045782091, 172408459545266868388939, 174769642786701690995787, 177130826028136513602635, 188936742235310626636875, 191297925476745449243723, 193659108718180271850571, 196020291959615094457419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 22 (v := 42082920524818089035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 120 (v := 1222674541242229392459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 127 (v := 2403266161959640695883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 81 (v := 4764449403394463302731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 22 (v := 7125632644829285909579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 41 (v := 9486815886264108516427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 126 (v := 10667407506981519819851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 22 (v := 11847999127698931123275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 29 (v := 14209182369133753730123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 67 (v := 18931548852003398943819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 178 (v := 20112140472720810247243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 166 (v := 21292732093438221550667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 174 (v := 23653915334873044157515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 70 (v := 26015098576307866764363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 13 (v := 28376281817742689371211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 26 (v := 30737465059177511978059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 55 (v := 33098648300612334584907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 131 (v := 37821014783481979798603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 177 (v := 40182198024916802405451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 4 (v := 42543381266351625012299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 176 (v := 44904564507786447619147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 74 (v := 47265747749221270225995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 36 (v := 49626930990656092832843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 24 (v := 75599946646439141508171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 11 (v := 76780538267156552811595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 118 (v := 80322313129308786721867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 184 (v := 85044679612178431935563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 83 (v := 86225271232895843238987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 14 (v := 94489412577917722362955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 135 (v := 95670004198635133666379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 52 (v := 99211779060787367576651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 164 (v := 103934145543657012790347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 105 (v := 113378878509396303217739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 2 (v := 118101244992265948431435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 143 (v := 122823611475135593645131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 62 (v := 151157810372353464927307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 69 (v := 153518993613788287534155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 88 (v := 155880176855223110141003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 90 (v := 158241360096657932747851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 38 (v := 170047276303832045782091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 109 (v := 172408459545266868388939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 153 (v := 174769642786701690995787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 169 (v := 177130826028136513602635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 132 (v := 188936742235310626636875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 22 (v := 191297925476745449243723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 156 (v := 193659108718180271850571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 171 (v := 196020291959615094457419) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1104, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 42082920524818089035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42082920524818089035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42082920524818089035 keys moves eq walked)
end FjordLeaf4x54
namespace FjordLeaf4x55
def keys : List Nat := [42371150900969800779, 632666961259675452491, 1222962771618381104203, 2403554392335792407627, 2993850202694498059339, 3584146013053203711051, 4764737633770615014475, 5945329254488026317899, 7125920875205437621323, 8306512495922848924747, 9487104116640260228171, 10077399926998965879883, 10667695737357671531595, 11848287358075082835019, 13028878978792494138443, 14209470599509905441867, 15390062220227316745291, 16570653840944728048715, 18931837082379550655563, 20112428703096961958987, 21293020323814373262411, 22473611944531784565835, 23654203565249195869259, 24834795185966607172683, 26015386806684018476107, 27195978427401429779531, 28376570048118841082955, 29557161668836252386379, 30737753289553663689803, 31918344910271074993227, 33098936530988486296651, 34279528151705897600075, 35460119772423308903499, 37821303013858131510347, 38411598824216837162059, 40182486255292954117195, 40772782065651659768907, 42543669496727776724043, 44904852738162599330891, 47266035979597421937739, 47856331789956127589451, 49627219221032244544587, 75600234876815293219915, 76190530687173998871627, 76780826497532704523339, 80322601359684938433611, 81503192980402349737035, 85044967842554583647307, 85635263652913289299019, 86225559463271994950731, 94489700808293874074699, 95670292429011285378123, 99212067291163519288395, 100392658911880930591819, 103934433774033164502091, 105115025394750575805515, 113379166739772454929483, 113969462550131160581195, 118101533222642100143179, 122823899705511745356875, 123414195515870451008587, 151158098602729616639051, 153519281844164439245899, 155880465085599261852747, 158241648327034084459595, 170047564534208197493835, 172408747775643020100683, 174769931017077842707531, 177131114258512665314379, 188937030465686778348619, 191298213707121600955467, 193659396948556423562315, 196020580189991246169163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 28 (v := 42371150900969800779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 7 (v := 632666961259675452491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 126 (v := 1222962771618381104203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 133 (v := 2403554392335792407627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 174 (v := 2993850202694498059339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 97 (v := 3584146013053203711051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 86 (v := 4764737633770615014475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 97 (v := 5945329254488026317899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 24 (v := 7125920875205437621323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 65 (v := 8306512495922848924747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 47 (v := 9487104116640260228171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 89 (v := 10077399926998965879883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 132 (v := 10667695737357671531595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 28 (v := 11848287358075082835019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 160 (v := 13028878978792494138443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 34 (v := 14209470599509905441867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 118 (v := 15390062220227316745291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 133 (v := 16570653840944728048715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 73 (v := 18931837082379550655563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 184 (v := 20112428703096961958987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 172 (v := 21293020323814373262411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 41 (v := 22473611944531784565835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 179 (v := 23654203565249195869259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 104 (v := 24834795185966607172683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 72 (v := 26015386806684018476107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 158 (v := 27195978427401429779531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 19 (v := 28376570048118841082955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 51 (v := 29557161668836252386379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 28 (v := 30737753289553663689803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 38 (v := 31918344910271074993227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 60 (v := 33098936530988486296651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 37 (v := 34279528151705897600075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 82 (v := 35460119772423308903499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 137 (v := 37821303013858131510347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 133 (v := 38411598824216837162059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 182 (v := 40182486255292954117195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 90 (v := 40772782065651659768907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 9 (v := 42543669496727776724043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 178 (v := 44904852738162599330891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 80 (v := 47266035979597421937739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 38 (v := 47856331789956127589451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 41 (v := 49627219221032244544587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 30 (v := 75600234876815293219915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 103 (v := 76190530687173998871627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 17 (v := 76780826497532704523339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 123 (v := 80322601359684938433611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 134 (v := 81503192980402349737035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 190 (v := 85044967842554583647307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 115 (v := 85635263652913289299019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 89 (v := 86225559463271994950731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 18 (v := 94489700808293874074699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 139 (v := 95670292429011285378123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 55 (v := 99212067291163519288395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 5 (v := 100392658911880930591819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 168 (v := 103934433774033164502091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 128 (v := 105115025394750575805515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 110 (v := 113379166739772454929483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 105 (v := 113969462550131160581195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 7 (v := 118101533222642100143179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 147 (v := 122823899705511745356875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 39 (v := 123414195515870451008587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 68 (v := 151158098602729616639051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 75 (v := 153519281844164439245899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 93 (v := 155880465085599261852747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 92 (v := 158241648327034084459595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 44 (v := 170047564534208197493835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 115 (v := 172408747775643020100683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 158 (v := 174769931017077842707531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 171 (v := 177131114258512665314379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 138 (v := 188937030465686778348619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 27 (v := 191298213707121600955467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 161 (v := 193659396948556423562315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 173 (v := 196020580189991246169163) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(2, 3), (7, 8), (9, 11), (10, 12)]), (56, [(11, 12)]), (152, [(2, 3), (7, 8), (9, 11), (10, 12)]), (168, [(2, 3), (7, 8), (9, 11), (10, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (680, [(2, 3), (7, 8), (9, 11), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(2, 3), (7, 8), (9, 11), (10, 12)]), (1176, [(2, 3), (7, 8), (9, 11), (10, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 42371150900969800779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42371150900969800779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42371150900969800779 keys moves eq walked)
end FjordLeaf4x55
