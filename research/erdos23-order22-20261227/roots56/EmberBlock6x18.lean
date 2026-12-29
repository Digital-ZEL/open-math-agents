import Batch003
import Batch004
import Batch012
import Batch015
import Batch021
import Batch027
import Batch031
import Batch032
import Batch038
import Batch041
import Batch042
import Batch045
import Batch049
import Batch058
import Batch059
import Batch064
import Batch068
import Batch073
import Batch078
import Batch079
import Batch080
import Batch088
import Batch091
import Batch096
import Batch112
import Batch113
import Batch119
import Batch120
import Batch122
import Batch125
import Batch128
import Batch132
import Batch133
import Batch135
import Batch137
import Batch142
import Batch148
import Batch149
import Batch151
import Batch153
import Batch154
import Batch156
import Batch165
import Batch172
import Batch179
import Batch184
import Batch196
import Batch197
import Batch200
import Batch203
import Batch204
import Batch232
import Batch233
import Batch240
import Batch242
import Batch243
import Batch245
import Batch247
import Batch250
import Batch251
import Batch253
import Batch255
import Batch259
import Batch260
import Batch262
import Batch263
import Batch266
import Batch283
import Batch284
import Batch287
import Batch288
import Batch289
import Batch290
import Batch291
import Batch292
import Batch293
import Batch294
import Batch296
import Batch298
import Batch304
import Batch305
import Batch308
import Batch311
import Batch312
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x14
def keys : List Nat := [6941454547273843787, 4729307937416919057483, 18896407386025854698571, 23618773868895499912267, 37785873317504435553355, 42508239800374080767051, 56675339248983016408139, 75564805180461597262923, 80287171663331242476619, 94454271111940178117707, 99176637594809823331403, 151122668906375920682059, 170012134837854501536843, 188901600769333082391627, 207791066700811663246411, 226680532632290244101195, 245569998563768824955979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 176 (v := 6941454547273843787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 132 (v := 4729307937416919057483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 62 (v := 18896407386025854698571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 11 (v := 23618773868895499912267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 164 (v := 37785873317504435553355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 45 (v := 42508239800374080767051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 167 (v := 56675339248983016408139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 20 (v := 75564805180461597262923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 113 (v := 80287171663331242476619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 138 (v := 94454271111940178117707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 22 (v := 99176637594809823331403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 97 (v := 151122668906375920682059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 180 (v := 170012134837854501536843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 148 (v := 188901600769333082391627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 71 (v := 207791066700811663246411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 115 (v := 226680532632290244101195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 27 (v := 245569998563768824955979) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(832, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6941454547273843787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6941454547273843787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6941454547273843787 keys moves eq walked)
end EmberLeaf6x14
namespace EmberLeaf6x15
def keys : List Nat := [8094376051880690763, 2369277617486703297611, 4730460858921525904459, 7091644100356348511307, 18897560307530461545547, 23619926790400106759243, 40148209480443865007179, 56676492170487623255115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 33 (v := 8094376051880690763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 41 (v := 2369277617486703297611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 149 (v := 4730460858921525904459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 174 (v := 7091644100356348511307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 109 (v := 18897560307530461545547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 24 (v := 23619926790400106759243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 146 (v := 40148209480443865007179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 188 (v := 56676492170487623255115) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(512, [(0, 7), (3, 11), (5, 10), (8, 9)]), (576, [(0, 7), (3, 11), (5, 10), (8, 9)]), (608, [(0, 6), (3, 11), (4, 11), (5, 12), (6, 7), (8, 9), (10, 12), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (1024, [(0, 7), (3, 11), (5, 10), (8, 9)]), (1088, [(0, 7), (3, 11), (5, 10), (8, 9)]), (1280, [(0, 7), (3, 11), (5, 10), (8, 9)]), (1344, [(0, 6), (4, 11), (5, 12), (11, 12)]), (2048, [(0, 7), (3, 11), (5, 10), (8, 9)]), (2304, [(0, 7), (3, 11), (5, 10), (8, 9)]), (2560, [(0, 7), (3, 11), (5, 10), (8, 9)]), (2816, [(0, 7), (3, 11), (5, 10), (8, 9)]), (3072, [(0, 7), (3, 11), (5, 10), (8, 9)]), (3328, [(0, 7), (3, 11), (5, 10), (8, 9)])]
theorem walked : RowMask.check 8094376051880690763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8094376051880690763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8094376051880690763 keys moves eq walked)
end EmberLeaf6x15
namespace EmberLeaf6x16
def keys : List Nat := [9247297556487537739, 18898713229035068392523, 37788179160513649247307, 75567111023470810956875, 151124974749385134376011, 188903906612342296085579, 226682838475299457795147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 93 (v := 9247297556487537739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 154 (v := 18898713229035068392523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 58 (v := 37788179160513649247307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 103 (v := 75567111023470810956875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 3 (v := 151124974749385134376011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 40 (v := 188903906612342296085579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 5 (v := 226682838475299457795147) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(768, [(11, 12)]), (1280, [(11, 12)])]
theorem walked : RowMask.check 9247297556487537739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9247297556487537739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9247297556487537739 keys moves eq walked)
end EmberLeaf6x16
namespace EmberLeaf6x17
def keys : List Nat := [9535527932639249483, 599831338291344901195, 1190127148650050552907, 2370718769367461856331, 3551310390084873159755, 4731902010802284463179, 5912493631519695766603, 7093085252237107070027, 8273676872954518373451, 9454268493671929676875, 11815451735106752283723, 14176634976541574890571, 16537818217976397497419, 18899001459411220104267, 19489297269769925755979, 20079593080128631407691, 23621367942280865317963, 24801959562998276621387, 28343734425150510531659, 37788467390889800959051, 38378763201248506610763, 38969059011607212262475, 40149650632324623565899, 41330242253042034869323, 42510833873759446172747, 43691425494476857476171, 44872017115194268779595, 46052608735911680083019, 47233200356629091386443, 49594383598063913993291, 56677933322368381813835, 57858524943085793117259, 61400299805238027027531, 62580891425955438330955, 66122666288107672241227, 75567399253846962668619, 76747990874564373972043, 80289765736716607882315, 81470357357434019185739, 94456865185325543523403, 95637456806042954826827, 99179231668195188737099, 100359823288912600040523, 151125262979761286087755, 152305854600478697391179, 153486446221196108694603, 154667037841913519998027, 155847629462630931301451, 157028221083348342604875, 158208812704065753908299, 159389404324783165211723, 160569995945500576515147, 162931179186935399121995, 165292362428370221728843, 167653545669805044335691, 188904194842718447797323, 190084786463435859100747, 191265378084153270404171, 192445969704870681707595, 193626561325588093011019, 194807152946305504314443, 195987744567022915617867, 197168336187740326921291, 198348927808457738224715, 200710111049892560831563, 226683126705675609506891, 227863718326393020810315, 231405493188545254720587, 232586084809262666024011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 119 (v := 9535527932639249483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 90 (v := 599831338291344901195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 95 (v := 1190127148650050552907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 74 (v := 2370718769367461856331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 83 (v := 3551310390084873159755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 174 (v := 4731902010802284463179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 54 (v := 5912493631519695766603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 6 (v := 7093085252237107070027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 145 (v := 8273676872954518373451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 91 (v := 9454268493671929676875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 190 (v := 11815451735106752283723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 113 (v := 14176634976541574890571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 157 (v := 16537818217976397497419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 173 (v := 18899001459411220104267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 112 (v := 19489297269769925755979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 185 (v := 20079593080128631407691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 42 (v := 23621367942280865317963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 17 (v := 24801959562998276621387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 54 (v := 28343734425150510531659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 82 (v := 37788467390889800959051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 53 (v := 38378763201248506610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 63 (v := 38969059011607212262475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 165 (v := 40149650632324623565899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 137 (v := 41330242253042034869323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 83 (v := 42510833873759446172747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 31 (v := 43691425494476857476171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 144 (v := 44872017115194268779595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 65 (v := 46052608735911680083019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 127 (v := 47233200356629091386443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 167 (v := 49594383598063913993291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 10 (v := 56677933322368381813835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 54 (v := 57858524943085793117259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 144 (v := 61400299805238027027531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 164 (v := 62580891425955438330955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 147 (v := 66122666288107672241227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 126 (v := 75567399253846962668619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 158 (v := 76747990874564373972043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 148 (v := 80289765736716607882315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 10 (v := 81470357357434019185739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 182 (v := 94456865185325543523403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 51 (v := 95637456806042954826827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 45 (v := 99179231668195188737099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 156 (v := 100359823288912600040523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 27 (v := 151125262979761286087755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 157 (v := 152305854600478697391179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 185 (v := 153486446221196108694603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 42 (v := 154667037841913519998027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 113 (v := 155847629462630931301451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 90 (v := 157028221083348342604875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 142 (v := 158208812704065753908299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 2 (v := 159389404324783165211723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 88 (v := 160569995945500576515147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 178 (v := 162931179186935399121995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 18 (v := 165292362428370221728843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 128 (v := 167653545669805044335691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 63 (v := 188904194842718447797323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 136 (v := 190084786463435859100747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 111 (v := 191265378084153270404171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 69 (v := 192445969704870681707595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 179 (v := 193626561325588093011019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 34 (v := 194807152946305504314443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 128 (v := 195987744567022915617867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 1 (v := 197168336187740326921291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 108 (v := 198348927808457738224715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 53 (v := 200710111049892560831563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 27 (v := 226683126705675609506891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 179 (v := 227863718326393020810315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 97 (v := 231405493188545254720587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 182 (v := 232586084809262666024011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (168, [(11, 12)]), (280, [(11, 12)]), (392, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (776, [(11, 12)]), (792, [(11, 12)]), (904, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (2784, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9535527932639249483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9535527932639249483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9535527932639249483 keys moves eq walked)
end EmberLeaf6x17
namespace EmberLeaf6x18
def keys : List Nat := [9823758308790961227, 1190415379026202264651, 2371006999743613568075, 4732190241178436174923, 7093373482613258781771, 9454556724048081388619, 11815739965482903995467, 14176923206917726602315, 16538106448352549209163, 18899289689787371816011, 20079881310504783119435, 23621656172657017029707, 28344022655526662243403, 37788755621265952670795, 38969347241983363974219, 40149938862700775277643, 42511122104135597884491, 44872305345570420491339, 47233488587005243098187, 49594671828440065705035, 56678221552744533525579, 61400588035614178739275, 66122954518483823952971, 75567687484223114380363, 76748279104940525683787, 80290053967092759594059, 94457153415701695235147, 99179519898571340448843, 151125551210137437799499, 153486734451572260406347, 155847917693007083013195, 158209100934441905620043, 160570284175876728226891, 162931467417311550833739, 188904483073094599509067, 191265666314529422115915, 193626849555964244722763, 195988032797399067329611, 198349216038833889936459, 200710399280268712543307, 226683414936051761218635, 231405781418921406432331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 148 (v := 9823758308790961227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 121 (v := 1190415379026202264651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 103 (v := 2371006999743613568075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 6 (v := 4732190241178436174923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 26 (v := 7093373482613258781771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 115 (v := 9454556724048081388619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 18 (v := 11815739965482903995467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 126 (v := 14176923206917726602315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 165 (v := 16538106448352549209163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 190 (v := 18899289689787371816011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 8 (v := 20079881310504783119435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 54 (v := 23621656172657017029707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 66 (v := 28344022655526662243403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 109 (v := 37788755621265952670795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 72 (v := 38969347241983363974219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 181 (v := 40149938862700775277643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 106 (v := 42511122104135597884491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 155 (v := 44872305345570420491339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 146 (v := 47233488587005243098187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 177 (v := 49594671828440065705035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 17 (v := 56678221552744533525579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 149 (v := 61400588035614178739275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 151 (v := 66122954518483823952971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 152 (v := 75567687484223114380363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 179 (v := 76748279104940525683787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 171 (v := 80290053967092759594059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 3 (v := 94457153415701695235147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 55 (v := 99179519898571340448843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 55 (v := 151125551210137437799499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 21 (v := 153486734451572260406347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 137 (v := 155847917693007083013195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 162 (v := 158209100934441905620043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 112 (v := 160570284175876728226891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 6 (v := 162931467417311550833739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 89 (v := 188904483073094599509067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 127 (v := 191265666314529422115915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 9 (v := 193626849555964244722763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 139 (v := 195988032797399067329611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 127 (v := 198349216038833889936459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 63 (v := 200710399280268712543307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 53 (v := 226683414936051761218635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 120 (v := 231405781418921406432331) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (784, [(11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2752, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (2784, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9823758308790961227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9823758308790961227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9823758308790961227 keys moves eq walked)
end EmberLeaf6x18
