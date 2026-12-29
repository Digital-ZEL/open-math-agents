import Batch001
import Batch012
import Batch014
import Batch026
import Batch029
import Batch030
import Batch036
import Batch037
import Batch047
import Batch054
import Batch061
import Batch063
import Batch066
import Batch094
import Batch100
import Batch105
import Batch107
import Batch110
import Batch111
import Batch118
import Batch119
import Batch125
import Batch126
import Batch127
import Batch131
import Batch136
import Batch141
import Batch144
import Batch145
import Batch146
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch178
import Batch187
import Batch192
import Batch193
import Batch205
import Batch209
import Batch230
import Batch246
import Batch254
import Batch261
import Batch262
import Batch275
import Batch280
import Batch281
import Batch290
import Batch293
import Batch296
import Batch297
import Batch300
import Batch301
import Batch302
import Batch310
import Batch314
import Batch316
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x4
def keys : List Nat := [1749367396361077835, 1182340988113772381259, 3543524229548594988107, 4724115850266006291531, 5904707470983417594955, 9446482333135651505227, 10627073953853062808651, 14168848816005296718923, 15349440436722708022347, 28335948264614232360011, 29516539885331643663435, 33058314747483877573707, 34238906368201288877131, 37780681230353522787403, 38961272851070934090827, 42503047713223168001099, 43683639333940579304523, 47225414196092813214795, 48406005816810224518219, 51947780678962458428491, 53128372299679869731915, 66114880127571394069579, 67295471748288805373003, 70837246610441039283275, 72017838231158450586699, 75559613093310684496971, 80281979576180329710667, 85004346059049974924363, 89726712541919620138059, 103893811990528555779147, 108616178473398200992843, 151117476819225007916107, 155839843302094653129803, 160562209784964298343499, 165284576267833943557195, 179451675716442879198283, 184174042199312524411979, 188896408682182169625675, 193618775165051814839371, 198341141647921460053067, 203063508130791105266763, 217230607579400040907851, 221952974062269686121547, 226675340545139331335243, 231397707028008976548939, 236120073510878621762635, 240842439993748266976331, 255009539442357202617419, 259731905925226847831115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 118 (v := 1749367396361077835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 14 (v := 1182340988113772381259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 104 (v := 3543524229548594988107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 182 (v := 4724115850266006291531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 52 (v := 5904707470983417594955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 88 (v := 9446482333135651505227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 168 (v := 10627073953853062808651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 137 (v := 14168848816005296718923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 159 (v := 15349440436722708022347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 144 (v := 28335948264614232360011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 33 (v := 29516539885331643663435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 151 (v := 33058314747483877573707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 129 (v := 34238906368201288877131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 176 (v := 37780681230353522787403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 177 (v := 38961272851070934090827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 187 (v := 42503047713223168001099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 182 (v := 43683639333940579304523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 54 (v := 47225414196092813214795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 53 (v := 48406005816810224518219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 0 (v := 51947780678962458428491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 119 (v := 53128372299679869731915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 13 (v := 66114880127571394069579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 71 (v := 67295471748288805373003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 29 (v := 70837246610441039283275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 66 (v := 72017838231158450586699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 38 (v := 75559613093310684496971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 57 (v := 80281979576180329710667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 8 (v := 85004346059049974924363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 191 (v := 89726712541919620138059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 166 (v := 103893811990528555779147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 93 (v := 108616178473398200992843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 52 (v := 151117476819225007916107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 155 (v := 155839843302094653129803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 55 (v := 160562209784964298343499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 186 (v := 165284576267833943557195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 173 (v := 179451675716442879198283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 8 (v := 184174042199312524411979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 175 (v := 188896408682182169625675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 54 (v := 193618775165051814839371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 148 (v := 198341141647921460053067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 185 (v := 203063508130791105266763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 72 (v := 217230607579400040907851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 95 (v := 221952974062269686121547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 143 (v := 226675340545139331335243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 171 (v := 231397707028008976548939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 11 (v := 236120073510878621762635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 33 (v := 240842439993748266976331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 131 (v := 255009539442357202617419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 151 (v := 259731905925226847831115) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (544, [(4, 5)]), (560, [(11, 12)]), (608, [(4, 5)]), (624, [(11, 12)]), (672, [(4, 5)]), (688, [(11, 12)]), (736, [(4, 5)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(11, 12)]), (928, [(4, 5)]), (944, [(11, 12)]), (992, [(4, 5)]), (1008, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 1749367396361077835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1749367396361077835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1749367396361077835 keys moves eq walked)
end EmberLeaf7x4
namespace EmberLeaf7x5
def keys : List Nat := [2037597772512789579, 592333408131218441291, 1182629218489924093003, 3543812459924746699851, 4724404080642158003275, 5314699891000863654987, 5904995701359569306699, 9446770563511803216971, 10627362184229214520395, 12988545425664037127243, 14169137046381448430667, 15349728667098859734091, 28336236494990384071755, 29516828115707795375179, 33058602977860029285451, 34239194598577440588875, 37780969460729674499147, 38371265271088380150859, 38961561081447085802571, 41322744322881908409419, 42503335943599319712843, 43093631753958025364555, 43683927564316731016267, 47225702426468964926539, 48406294047186376229963, 50767477288621198836811, 51948068909338610140235, 53128660530056021443659, 66115168357947545781323, 67295759978664957084747, 70837534840817190995019, 72018126461534602298443, 75559901323686836208715, 80282267806556481422411, 85004634289426126636107, 89727000772295771849803, 103894100220904707490891, 108616466703774352704587, 151117765049601159627851, 155840131532470804841547, 160562498015340450055243, 165284864498210095268939, 179451963946819030910027, 184174330429688676123723, 188896696912558321337419, 193619063395427966551115, 198341429878297611764811, 203063796361167256978507, 217230895809776192619595, 221953262292645837833291, 226675628775515483046987, 231397995258385128260683, 236120361741254773474379, 240842728224124418688075, 255009827672733354329163, 259732194155602999542859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 139 (v := 2037597772512789579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 27 (v := 592333408131218441291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 34 (v := 1182629218489924093003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 122 (v := 3543812459924746699851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 10 (v := 4724404080642158003275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 71 (v := 5314699891000863654987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 69 (v := 5904995701359569306699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 106 (v := 9446770563511803216971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 179 (v := 10627362184229214520395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 166 (v := 12988545425664037127243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 153 (v := 14169137046381448430667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 167 (v := 15349728667098859734091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 162 (v := 28336236494990384071755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 42 (v := 29516828115707795375179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 164 (v := 33058602977860029285451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 135 (v := 34239194598577440588875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 2 (v := 37780969460729674499147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 191 (v := 38371265271088380150859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 186 (v := 38961561081447085802571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 110 (v := 41322744322881908409419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 11 (v := 42503335943599319712843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 121 (v := 43093631753958025364555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 189 (v := 43683927564316731016267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 69 (v := 47225702426468964926539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 56 (v := 48406294047186376229963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 86 (v := 50767477288621198836811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 11 (v := 51948068909338610140235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 121 (v := 53128660530056021443659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 25 (v := 66115168357947545781323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 73 (v := 67295759978664957084747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 39 (v := 70837534840817190995019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 67 (v := 72018126461534602298443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 55 (v := 75559901323686836208715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 73 (v := 80282267806556481422411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 16 (v := 85004634289426126636107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 6 (v := 89727000772295771849803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 174 (v := 103894100220904707490891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 100 (v := 108616466703774352704587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 71 (v := 151117765049601159627851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 173 (v := 155840131532470804841547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 71 (v := 160562498015340450055243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 6 (v := 165284864498210095268939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 189 (v := 179451963946819030910027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 18 (v := 184174330429688676123723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 191 (v := 188896696912558321337419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 68 (v := 193619063395427966551115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 161 (v := 198341429878297611764811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 1 (v := 203063796361167256978507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 82 (v := 217230895809776192619595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 103 (v := 221953262292645837833291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 160 (v := 226675628775515483046987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 187 (v := 231397995258385128260683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 19 (v := 236120361741254773474379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 40 (v := 240842728224124418688075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 139 (v := 255009827672733354329163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 158 (v := 259732194155602999542859) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (32, [(4, 5)]), (40, [(4, 5)]), (56, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (88, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (96, [(4, 5)]), (104, [(4, 5)]), (112, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (120, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5)]), (432, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (480, [(4, 5)]), (496, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (536, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (544, [(4, 5)]), (552, [(4, 5)]), (568, [(11, 12)]), (600, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (608, [(4, 5)]), (616, [(4, 5)]), (624, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (632, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (752, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (928, [(4, 5)]), (944, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (992, [(4, 5)]), (1008, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 2037597772512789579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2037597772512789579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2037597772512789579 keys moves eq walked)
end EmberLeaf7x5
