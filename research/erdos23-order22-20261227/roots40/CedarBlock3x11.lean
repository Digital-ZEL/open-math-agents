import Batch002
import Batch003
import Batch004
import Batch014
import Batch020
import Batch026
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch058
import Batch071
import Batch072
import Batch073
import Batch079
import Batch082
import Batch085
import Batch087
import Batch111
import Batch113
import Batch122
import Batch127
import Batch133
import Batch163
import Batch164
import Batch165
import Batch172
import Batch174
import Batch177
import Batch178
import Batch183
import Batch185
import Batch195
import Batch196
import Batch200
import Batch201
import Batch202
import Batch211
import Batch212
import Batch213
import Batch216
import Batch231
import Batch232
import Batch254
import Batch255
import Batch265
import Batch282
import Batch284
import Batch303
import Batch304
import Batch317
import Batch323
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x7
def keys : List Nat := [3463577627594785867, 2364646819062417392715, 4725830060497239999563, 7087013301932062606411, 9448196543366885213259, 11809379784801707820107, 18892929509106175640651, 21254112750540998247499, 37782395440584756495435, 40143578682019579102283, 42504761923454401709131, 75561327303541918205003, 77922510544976740811851, 80283693786411563418699, 94450793235020499059787, 96811976476455321666635, 113340259166499079914571, 115701442407933902521419, 151119191029456241624139, 160563923995195532051531, 170008656960934822478923, 188898122892413403333707, 226677054755370565043275, 245566520686849145898059, 264455986618327726752843]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 80 (v := 3463577627594785867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 0 (v := 2364646819062417392715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 123 (v := 4725830060497239999563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 19 (v := 7087013301932062606411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 33 (v := 9448196543366885213259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 5 (v := 11809379784801707820107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 188 (v := 18892929509106175640651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 5 (v := 21254112750540998247499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 106 (v := 37782395440584756495435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 4 (v := 40143578682019579102283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 66 (v := 42504761923454401709131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 165 (v := 75561327303541918205003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 163 (v := 77922510544976740811851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 137 (v := 80283693786411563418699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 186 (v := 94450793235020499059787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 17 (v := 96811976476455321666635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 185 (v := 113340259166499079914571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 180 (v := 115701442407933902521419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 6 (v := 151119191029456241624139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 185 (v := 160563923995195532051531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 116 (v := 170008656960934822478923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 99 (v := 188898122892413403333707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 77 (v := 226677054755370565043275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 84 (v := 245566520686849145898059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 6 (v := 264455986618327726752843) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)]), (1600, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1632, [(11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 3463577627594785867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3463577627594785867) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3463577627594785867 keys moves eq walked)
end CedarLeaf3x7
namespace CedarLeaf3x8
def keys : List Nat := [4040038379898209355, 1184631659097309512779, 2365223279814720816203, 3545814900532132119627, 4726406521249543423051, 5906998141966954726475, 7087589762684366029899, 8268181383401777333323, 9448773004119188636747, 11809956245554011243595, 18893505969858479064139, 20074097590575890367563, 21254689211293301670987, 22435280832010712974411, 37782971901337059918923, 40144155142771882525771, 42505338384206705132619, 44866521625641527739467, 75561903764294221628491, 76742495385011632931915, 77923087005729044235339, 79103678626446455538763, 80284270247163866842187, 81464861867881278145611, 82645453488598689449035, 94451369695772802483275, 95631961316490213786699, 96812552937207625090123, 97993144557925036393547, 113340835627251383338059, 115702018868686205944907, 151119767490208545047627, 160564500455947835475019, 170009233421687125902411, 188898699353165706757195, 226677631216122868466763, 245567097147601449321547, 264456563079080030176331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 138 (v := 4040038379898209355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 120 (v := 1184631659097309512779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 53 (v := 2365223279814720816203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 164 (v := 3545814900532132119627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 166 (v := 4726406521249543423051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 146 (v := 5906998141966954726475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 66 (v := 7087589762684366029899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 73 (v := 8268181383401777333323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 86 (v := 9448773004119188636747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 53 (v := 11809956245554011243595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 37 (v := 18893505969858479064139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 76 (v := 20074097590575890367563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 38 (v := 21254689211293301670987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 104 (v := 22435280832010712974411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 150 (v := 37782971901337059918923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 34 (v := 40144155142771882525771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 100 (v := 42505338384206705132619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 65 (v := 44866521625641527739467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 19 (v := 75561903764294221628491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 53 (v := 76742495385011632931915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 181 (v := 77923087005729044235339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 5 (v := 79103678626446455538763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 174 (v := 80284270247163866842187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 138 (v := 81464861867881278145611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 44 (v := 82645453488598689449035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 19 (v := 94451369695772802483275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 8 (v := 95631961316490213786699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 26 (v := 96812552937207625090123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 8 (v := 97993144557925036393547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 22 (v := 113340835627251383338059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 185 (v := 115702018868686205944907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 64 (v := 151119767490208545047627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 46 (v := 160564500455947835475019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 157 (v := 170009233421687125902411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 142 (v := 188898699353165706757195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 122 (v := 226677631216122868466763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 108 (v := 245567097147601449321547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 33 (v := 264456563079080030176331) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (1136, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1632, [(0, 6), (4, 12), (5, 11), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 4040038379898209355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4040038379898209355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4040038379898209355 keys moves eq walked)
end CedarLeaf3x8
namespace CedarLeaf3x9
def keys : List Nat := [4616499132201632843]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 182 (v := 4616499132201632843) (by decide +kernel))
ExactSlot.empty)
def moves : PivotRows.Table := [(256, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (512, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1024, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1280, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1536, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (2048, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (2304, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (2560, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (3072, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (3328, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (3584, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)])]
theorem walked : RowMask.check 4616499132201632843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4616499132201632843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4616499132201632843 keys moves eq walked)
end CedarLeaf3x9
namespace CedarLeaf3x10
def keys : List Nat := [5769420636808479819, 2366952662071631086667, 4728135903506453693515, 21256418593550211941451, 23617601834985034548299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 88 (v := 5769420636808479819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 137 (v := 2366952662071631086667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 64 (v := 4728135903506453693515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 109 (v := 21256418593550211941451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 146 (v := 23617601834985034548299) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (256, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (352, [(11, 12)]), (512, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (544, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (576, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (608, [(11, 12)]), (1024, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1056, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1088, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1120, [(11, 12)]), (1280, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1312, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1344, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1376, [(11, 12)]), (1536, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1568, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1600, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (1632, [(11, 12)]), (2048, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (2112, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (2304, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (2368, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (2560, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (2624, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (3072, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (3136, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (3328, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (3392, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (3584, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (3648, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)])]
theorem walked : RowMask.check 5769420636808479819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5769420636808479819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5769420636808479819 keys moves eq walked)
end CedarLeaf3x10
namespace CedarLeaf3x11
def keys : List Nat := [9228185150629020747, 18898694116629209875531, 37788160048107790730315, 75567091911064952439883, 113346023774022114149451, 151124955636979275859019, 188903887499936437568587, 226682819362893599278155, 264461751225850760987723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 67 (v := 9228185150629020747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 140 (v := 18898694116629209875531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 35 (v := 37788160048107790730315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 83 (v := 75567091911064952439883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 2 (v := 113346023774022114149451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 169 (v := 151124955636979275859019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 17 (v := 188903887499936437568587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 177 (v := 226682819362893599278155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 177 (v := 264461751225850760987723) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9228185150629020747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9228185150629020747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9228185150629020747 keys moves eq walked)
end CedarLeaf3x11
