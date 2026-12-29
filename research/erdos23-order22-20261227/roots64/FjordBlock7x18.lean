import Batch002
import Batch012
import Batch014
import Batch018
import Batch019
import Batch020
import Batch025
import Batch026
import Batch028
import Batch030
import Batch036
import Batch037
import Batch039
import Batch041
import Batch044
import Batch045
import Batch048
import Batch057
import Batch058
import Batch063
import Batch064
import Batch068
import Batch071
import Batch072
import Batch078
import Batch079
import Batch081
import Batch087
import Batch090
import Batch091
import Batch095
import Batch105
import Batch106
import Batch148
import Batch150
import Batch151
import Batch153
import Batch154
import Batch155
import Batch156
import Batch160
import Batch163
import Batch172
import Batch174
import Batch177
import Batch178
import Batch183
import Batch185
import Batch186
import Batch187
import Batch191
import Batch193
import Batch194
import Batch195
import Batch196
import Batch200
import Batch202
import Batch204
import Batch206
import Batch209
import Batch224
import Batch225
import Batch226
import Batch228
import Batch230
import Batch231
import Batch239
import Batch240
import Batch241
import Batch254
import Batch255
import Batch265
import Batch269
import Batch270
import Batch276
import Batch297
import Batch298
import Batch299
import Batch300
import Batch303
import Batch308
import Batch314
import Batch317
import Batch319
import Batch320
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x17
def keys : List Nat := [3459118979145040971, 2364642360413967647819, 4725825601848790254667, 7087008843283612861515, 9448192084718435468363, 11809375326153258075211, 14170558567588080682059, 18892925050457725895755, 23615291533327371109451, 28337658016197016323147, 33060024499066661536843, 56671856913414887605323, 61394223396284532819019, 66116589879154178032715, 70838956362023823246411, 75561322844893468460107, 77922506086328291066955, 80283689327763113673803, 85006055810632758887499, 87367239052067581494347, 89728422293502404101195, 94450788776372049314891, 99173155259241694528587, 103895521742111339742283, 108617888224980984955979, 132229720639329211024459, 136952087122198856238155, 141674453605068501451851, 146396820087938146665547, 151119186570807791879243, 160563919536547082306635, 170008652502286372734027, 179453385468025663161419, 207787584365243534443595, 217232317330982824870987, 226677050296722115298379, 236121783262461405725771, 245566516228200696153163, 255011249193939986580555, 283345448091157857862731, 292790181056897148290123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 67 (v := 3459118979145040971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 179 (v := 2364642360413967647819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 113 (v := 4725825601848790254667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 7 (v := 7087008843283612861515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 21 (v := 9448192084718435468363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 186 (v := 11809375326153258075211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 184 (v := 14170558567588080682059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 181 (v := 18892925050457725895755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 46 (v := 23615291533327371109451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 55 (v := 28337658016197016323147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 190 (v := 33060024499066661536843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 79 (v := 56671856913414887605323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 74 (v := 61394223396284532819019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 64 (v := 66116589879154178032715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 63 (v := 70838956362023823246411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 154 (v := 75561322844893468460107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 158 (v := 77922506086328291066955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 128 (v := 80283689327763113673803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 65 (v := 85006055810632758887499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 151 (v := 87367239052067581494347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 29 (v := 89728422293502404101195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 180 (v := 94450788776372049314891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 130 (v := 99173155259241694528587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 21 (v := 103895521742111339742283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 123 (v := 108617888224980984955979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 115 (v := 132229720639329211024459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 130 (v := 136952087122198856238155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 123 (v := 141674453605068501451851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 7 (v := 146396820087938146665547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 186 (v := 151119186570807791879243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 174 (v := 160563919536547082306635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 109 (v := 170008652502286372734027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 79 (v := 179453385468025663161419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 181 (v := 207787584365243534443595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 118 (v := 217232317330982824870987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 66 (v := 226677050296722115298379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 68 (v := 236121783262461405725771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 78 (v := 245566516228200696153163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 178 (v := 255011249193939986580555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 66 (v := 283345448091157857862731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 28 (v := 292790181056897148290123) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1120, [(11, 12)]), (1248, [(11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2688, [(8, 9)]), (3584, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 3459118979145040971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3459118979145040971) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3459118979145040971 keys moves eq walked)
end FjordLeaf7x17
namespace FjordLeaf7x18
def keys : List Nat := [3603234167220896843, 593899044525926548555, 1184194854884632200267, 1774490665243337851979, 2364786475602043503691, 2955082285960749155403, 3545378096319454807115, 4135673906678160458827, 4725969717036866110539, 5316265527395571762251, 5906561337754277413963, 6496857148112983065675, 7087152958471688717387, 7677448768830394369099, 8267744579189100020811, 9448336199906511324235, 11809519441341333931083, 14170702682776156537931, 16531885924210979144779, 18893069165645801751627, 19483364976004507403339, 20073660786363213055051, 20663956596721918706763, 23615435648515446965323, 24205731458874152617035, 24796027269232858268747, 25386323079591563920459, 28337802131385092179019, 33060168614254737392715, 56672001028602963461195, 57262296838961669112907, 57852592649320374764619, 58442888459679080416331, 61394367511472608674891, 61984663321831314326603, 62574959132190019978315, 63165254942548725630027, 66116733994342253888587, 70839100477211899102283, 75561466960081544315979, 76742058580798955619403, 77922650201516366922827, 79103241822233778226251, 80283833442951189529675, 81464425063668600833099, 82645016684386012136523, 83825608305103423439947, 85006199925820834743371, 87367383167255657350219, 89728566408690479957067, 92089749650125302563915, 94450932891560125170763, 95631524512277536474187, 99173299374429770384459, 100353890995147181687883, 103895665857299415598155, 108618032340169060811851, 132229864754517286880331, 133410456375234698183755, 136952231237386932094027, 138132822858104343397451, 141674597720256577307723, 146396964203126222521419, 151119330685995867735115, 151709626496354573386827, 152299922306713279038539, 152890218117071984690251, 160564063651735158162507, 170008796617474448589899, 170599092427833154241611, 171189388238191859893323, 171779684048550565545035, 179453529583213739017291, 207787728480431610299467, 208378024290790315951179, 208968320101149021602891, 209558615911507727254603, 217232461446170900726859, 226677194411910191154251, 227857786032627602457675, 236121927377649481581643, 245566660343388772009035, 246747251964106183312459, 255011393309128062436427, 283345592206345933718603, 284526183827063345022027, 292790325172085224145995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 113 (v := 3603234167220896843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 48 (v := 593899044525926548555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 97 (v := 1184194854884632200267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 41 (v := 1774490665243337851979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 32 (v := 2364786475602043503691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 117 (v := 2955082285960749155403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 142 (v := 3545378096319454807115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 136 (v := 4135673906678160458827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 146 (v := 4725969717036866110539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 89 (v := 5316265527395571762251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 127 (v := 5906561337754277413963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 148 (v := 6496857148112983065675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 46 (v := 7087152958471688717387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 123 (v := 7677448768830394369099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 54 (v := 8267744579189100020811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 63 (v := 9448336199906511324235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 33 (v := 11809519441341333931083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 4 (v := 14170702682776156537931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 83 (v := 16531885924210979144779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 24 (v := 18893069165645801751627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 92 (v := 19483364976004507403339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 67 (v := 20073660786363213055051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 41 (v := 20663956596721918706763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 68 (v := 23615435648515446965323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 63 (v := 24205731458874152617035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 144 (v := 24796027269232858268747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 124 (v := 25386323079591563920459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 89 (v := 28337802131385092179019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 3 (v := 33060168614254737392715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 91 (v := 56672001028602963461195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 171 (v := 57262296838961669112907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 39 (v := 57852592649320374764619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 132 (v := 58442888459679080416331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 82 (v := 61394367511472608674891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 120 (v := 61984663321831314326603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 153 (v := 62574959132190019978315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 13 (v := 63165254942548725630027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 75 (v := 66116733994342253888587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 67 (v := 70839100477211899102283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 191 (v := 75561466960081544315979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 41 (v := 76742058580798955619403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 173 (v := 77922650201516366922827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 0 (v := 79103241822233778226251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 157 (v := 80283833442951189529675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 127 (v := 81464425063668600833099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 37 (v := 82645016684386012136523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 71 (v := 83825608305103423439947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 82 (v := 85006199925820834743371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 155 (v := 87367383167255657350219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 35 (v := 89728566408690479957067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 153 (v := 92089749650125302563915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 7 (v := 94450932891560125170763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 1 (v := 95631524512277536474187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 140 (v := 99173299374429770384459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 129 (v := 100353890995147181687883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 32 (v := 103895665857299415598155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 127 (v := 108618032340169060811851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 118 (v := 132229864754517286880331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 72 (v := 133410456375234698183755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 131 (v := 136952231237386932094027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 31 (v := 138132822858104343397451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 129 (v := 141674597720256577307723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 10 (v := 146396964203126222521419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 39 (v := 151119330685995867735115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 165 (v := 151709626496354573386827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 88 (v := 152299922306713279038539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 104 (v := 152890218117071984690251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 23 (v := 160564063651735158162507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 144 (v := 170008796617474448589899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 125 (v := 170599092427833154241611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 179 (v := 171189388238191859893323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 60 (v := 171779684048550565545035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 113 (v := 179453529583213739017291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 1 (v := 207787728480431610299467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 168 (v := 208378024290790315951179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 187 (v := 208968320101149021602891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 7 (v := 209558615911507727254603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 129 (v := 217232461446170900726859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 103 (v := 226677194411910191154251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 148 (v := 227857786032627602457675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 85 (v := 236121927377649481581643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 97 (v := 245566660343388772009035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 1 (v := 246747251964106183312459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 189 (v := 255011393309128062436427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 69 (v := 283345592206345933718603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 114 (v := 284526183827063345022027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 34 (v := 292790325172085224145995) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1028, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1060, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (1076, [(11, 12)]), (1092, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (1108, [(11, 12)]), (1124, [(11, 12)]), (1140, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2568, [(8, 9)]), (2576, [(8, 9)]), (2584, [(8, 9)]), (2688, [(8, 9)]), (3584, [(8, 9)]), (3600, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 3603234167220896843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3603234167220896843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3603234167220896843 keys moves eq walked)
end FjordLeaf7x18
