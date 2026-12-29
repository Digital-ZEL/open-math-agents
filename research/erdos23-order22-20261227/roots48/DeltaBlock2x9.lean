import Batch001
import Batch002
import Batch014
import Batch019
import Batch020
import Batch026
import Batch030
import Batch037
import Batch040
import Batch041
import Batch045
import Batch047
import Batch048
import Batch057
import Batch058
import Batch071
import Batch072
import Batch079
import Batch081
import Batch082
import Batch085
import Batch087
import Batch090
import Batch092
import Batch111
import Batch121
import Batch122
import Batch127
import Batch133
import Batch136
import Batch142
import Batch148
import Batch151
import Batch152
import Batch153
import Batch155
import Batch163
import Batch164
import Batch172
import Batch178
import Batch183
import Batch211
import Batch212
import Batch218
import Batch230
import Batch231
import Batch242
import Batch254
import Batch255
import Batch259
import Batch265
import Batch270
import Batch282
import Batch288
import Batch293
import Batch294
import Batch296
import Batch297
import Batch298
import Batch299
import Batch302
import Batch303
import Batch322
import Batch323
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x6
def keys : List Nat := [2320762833904010315, 4724687245703549224011, 9447053728573194437707, 18891786694312484865099, 37781252625791065719883, 47225985591530356147275, 56670718557269646574667, 75560184488748227429451, 113339116351705389139019, 151118048214662550848587, 160562781180401841275979, 170007514146141131703371, 188896980077619712558155, 198341713043359002985547, 207786446009098293412939, 226675911940576874267723, 264454843803534035977291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 177 (v := 2320762833904010315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 41 (v := 4724687245703549224011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 139 (v := 9447053728573194437707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 127 (v := 18891786694312484865099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 31 (v := 37781252625791065719883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 86 (v := 47225985591530356147275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 55 (v := 56670718557269646574667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 81 (v := 75560184488748227429451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 135 (v := 113339116351705389139019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 109 (v := 151118048214662550848587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 103 (v := 160562781180401841275979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 56 (v := 170007514146141131703371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 28 (v := 188896980077619712558155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 178 (v := 198341713043359002985547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 157 (v := 207786446009098293412939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 186 (v := 226675911940576874267723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 149 (v := 264454843803534035977291) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(11, 12)]), (1088, [(11, 12)]), (1600, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 2320762833904010315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2320762833904010315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2320762833904010315 keys moves eq walked)
end DeltaLeaf2x6
namespace DeltaLeaf2x7
def keys : List Nat := [2897223586207433803, 1183488844303618737227, 2364080465021030040651, 4725263706455852647499, 5905855327173263950923, 7086446947890675254347, 9447630189325497861195, 11808813430760320468043, 18892363155064788288587, 20072954775782199592011, 21253546396499610895435, 23614729637934433502283, 25975912879369256109131, 37781829086543369143371, 40143012327978191750219, 42504195569413014357067, 44865378810847836963915, 47226562052282659570763, 49587745293717482177611, 56671295018021949998155, 59032478259456772605003, 61393661500891595211851, 63754844742326417818699, 75560760949500530852939, 76741352570217942156363, 80283127432370176066635, 113339692812457692562507, 118062059295327337776203, 151118624675414854272075, 153479807916849676878923, 160563357641154144699467, 162924540882588967306315, 170008090606893435126859, 172369273848328257733707, 188897556538372015981643, 191258739779806838588491, 198342289504111306409035, 200703472745546129015883, 207787022469850596836427, 210148205711285419443275, 226676488401329177691211, 264455420264286339400779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 38 (v := 2897223586207433803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 73 (v := 1183488844303618737227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 150 (v := 2364080465021030040651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 90 (v := 4725263706455852647499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 105 (v := 5905855327173263950923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 174 (v := 7086446947890675254347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 187 (v := 9447630189325497861195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 159 (v := 11808813430760320468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 162 (v := 18892363155064788288587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 56 (v := 20072954775782199592011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 179 (v := 21253546396499610895435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 30 (v := 23614729637934433502283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 33 (v := 25975912879369256109131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 74 (v := 37781829086543369143371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 170 (v := 40143012327978191750219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 38 (v := 42504195569413014357067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 35 (v := 44865378810847836963915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 119 (v := 47226562052282659570763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 56 (v := 49587745293717482177611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 70 (v := 56671295018021949998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 177 (v := 59032478259456772605003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 67 (v := 61393661500891595211851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 45 (v := 63754844742326417818699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 128 (v := 75560760949500530852939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 26 (v := 76741352570217942156363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 106 (v := 80283127432370176066635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 165 (v := 113339692812457692562507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 23 (v := 118062059295327337776203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 161 (v := 151118624675414854272075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 69 (v := 153479807916849676878923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 150 (v := 160563357641154144699467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 135 (v := 162924540882588967306315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 91 (v := 170008090606893435126859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 143 (v := 172369273848328257733707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 70 (v := 188897556538372015981643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 40 (v := 191258739779806838588491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 18 (v := 198342289504111306409035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 29 (v := 200703472745546129015883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 172 (v := 207787022469850596836427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 31 (v := 210148205711285419443275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 40 (v := 226676488401329177691211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 178 (v := 264455420264286339400779) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (992, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2976, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 2897223586207433803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2897223586207433803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2897223586207433803 keys moves eq walked)
end DeltaLeaf2x7
namespace DeltaLeaf2x8
def keys : List Nat := [3473684338510857291, 2364656925773333464139, 4725840167208156070987, 7087023408642978677835, 9448206650077801284683, 11809389891512623891531, 18892939615817091712075, 21254122857251914318923, 23615306098686736925771, 37782405547295672566859, 40143588788730495173707, 42504772030165317780555, 47227138513034962994251, 49588321754469785601099, 56671871478774253421643, 59033054720209076028491, 61394237961643898635339, 75561337410252834276427, 80283703893122479490123, 113340269273209995985995, 118062635756079641199691, 151119201136167157695563, 160563934101906448122955, 170008667067645738550347, 188898132999124319405131, 198342865964863609832523, 207787598930602900259915, 226677064862081481114699, 264455996725038642824267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 95 (v := 3473684338510857291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 15 (v := 2364656925773333464139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 133 (v := 4725840167208156070987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 30 (v := 7087023408642978677835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 46 (v := 9448206650077801284683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 16 (v := 11809389891512623891531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 9 (v := 18892939615817091712075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 18 (v := 21254122857251914318923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 56 (v := 23615306098686736925771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 116 (v := 37782405547295672566859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 7 (v := 40143588788730495173707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 73 (v := 42504772030165317780555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 153 (v := 47227138513034962994251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 79 (v := 49588321754469785601099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 84 (v := 56671871478774253421643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 184 (v := 59033054720209076028491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 77 (v := 61394237961643898635339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 174 (v := 75561337410252834276427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 144 (v := 80283703893122479490123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 2 (v := 113340269273209995985995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 40 (v := 118062635756079641199691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 21 (v := 151119201136167157695563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 6 (v := 160563934101906448122955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 129 (v := 170008667067645738550347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 109 (v := 188898132999124319405131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 50 (v := 198342865964863609832523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 186 (v := 207787598930602900259915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 86 (v := 226677064862081481114699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 15 (v := 264455996725038642824267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 3473684338510857291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3473684338510857291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3473684338510857291 keys moves eq walked)
end DeltaLeaf2x8
namespace DeltaLeaf2x9
def keys : List Nat := [4050145090814280779, 1184641765808225584203, 2365233386525636887627, 3545825007243048191051, 4726416627960459494475, 5907008248677870797899, 7087599869395282101323, 8268191490112693404747, 9448783110830104708171, 11809966352264927315019, 18893516076569395135563, 20074107697286806438987, 21254699318004217742411, 22435290938721629045835, 23615882559439040349259, 24796474180156451652683, 25977065800873862956107, 37782982008047975990347, 40144165249482798597195, 42505348490917621204043, 44866531732352443810891, 47227714973787266417739, 49588898215222089024587, 56672447939526556845131, 59033631180961379451979, 61394814422396202058827, 63755997663831024665675, 75561913871005137699915, 76742505491722549003339, 80284280353874782913611, 81464871974592194217035, 113340845733962299409483, 118063212216831944623179, 151119777596919461119051, 160564510562658751546443, 170009243528398041973835, 188898709459876622828619, 198343442425615913256011, 207788175391355203683403, 226677641322833784538187, 264456573185790946247755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 150 (v := 4050145090814280779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 127 (v := 1184641765808225584203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 59 (v := 2365233386525636887627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 170 (v := 3545825007243048191051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 177 (v := 4726416627960459494475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 153 (v := 5907008248677870797899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 72 (v := 7087599869395282101323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 79 (v := 8268191490112693404747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 94 (v := 9448783110830104708171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 57 (v := 11809966352264927315019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 46 (v := 18893516076569395135563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 81 (v := 20074107697286806438987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 43 (v := 21254699318004217742411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 108 (v := 22435290938721629045835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 79 (v := 23615882559439040349259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 151 (v := 24796474180156451652683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 53 (v := 25977065800873862956107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 159 (v := 37782982008047975990347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 35 (v := 40144165249482798597195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 108 (v := 42505348490917621204043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 66 (v := 44866531732352443810891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 187 (v := 47227714973787266417739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 103 (v := 49588898215222089024587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 101 (v := 56672447939526556845131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 1 (v := 59033631180961379451979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 87 (v := 61394814422396202058827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 54 (v := 63755997663831024665675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 27 (v := 75561913871005137699915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 60 (v := 76742505491722549003339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 182 (v := 80284280353874782913611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 145 (v := 81464871974592194217035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 31 (v := 113340845733962299409483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 61 (v := 118063212216831944623179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 74 (v := 151119777596919461119051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 54 (v := 160564510562658751546443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 165 (v := 170009243528398041973835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 147 (v := 188898709459876622828619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 83 (v := 198343442425615913256011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 9 (v := 207788175391355203683403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 130 (v := 226677641322833784538187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 40 (v := 264456573185790946247755) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (992, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 4050145090814280779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4050145090814280779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4050145090814280779 keys moves eq walked)
end DeltaLeaf2x9
