import Batch008
import Batch009
import Batch017
import Batch023
import Batch028
import Batch034
import Batch035
import Batch039
import Batch043
import Batch052
import Batch056
import Batch060
import Batch065
import Batch067
import Batch069
import Batch098
import Batch101
import Batch103
import Batch107
import Batch108
import Batch109
import Batch116
import Batch117
import Batch121
import Batch124
import Batch130
import Batch132
import Batch134
import Batch139
import Batch140
import Batch141
import Batch143
import Batch146
import Batch147
import Batch157
import Batch158
import Batch159
import Batch161
import Batch169
import Batch182
import Batch189
import Batch194
import Batch207
import Batch210
import Batch237
import Batch243
import Batch257
import Batch277
import Batch286
import Batch295
import Batch300
import Batch308
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x43
def keys : List Nat := [34607630277656216651, 4756974113147301430347, 9479340596016946644043, 14201707078886591857739, 28368806527495527498827, 33091173010365172712523, 37813539493234817926219, 42535905976104463139915, 47258272458974108353611, 51980638941843753567307, 66147738390452689208395, 70870104873322334422091, 75592471356191979635787, 80314837839061624849483, 85037204321931270063179, 89759570804800915276875, 103926670253409850917963, 108649036736279496131659, 151150335082106303054923, 226708198808020626474059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 148 (v := 34607630277656216651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 100 (v := 4756974113147301430347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 70 (v := 9479340596016946644043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 150 (v := 14201707078886591857739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 81 (v := 28368806527495527498827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 9 (v := 33091173010365172712523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 158 (v := 37813539493234817926219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 93 (v := 42535905976104463139915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 174 (v := 47258272458974108353611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 51 (v := 51980638941843753567307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 159 (v := 66147738390452689208395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 16 (v := 70870104873322334422091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 33 (v := 75592471356191979635787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 2 (v := 80314837839061624849483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 85 (v := 85037204321931270063179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 10 (v := 89759570804800915276875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 101 (v := 103926670253409850917963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 64 (v := 108649036736279496131659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 3 (v := 151150335082106303054923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 80 (v := 226708198808020626474059) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)])]
theorem walked : RowMask.check 34607630277656216651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34607630277656216651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34607630277656216651 keys moves eq walked)
end EmberLeaf7x43
namespace EmberLeaf7x44
def keys : List Nat := [35184091029959640139, 1215775711747370943563, 2396367332464782246987, 4757550573899604853835, 5938142194617016157259, 7118733815334427460683, 9479917056769250067531, 10660508677486661370955, 11841100298204072674379, 14202283539638895281227, 15382875160356306584651, 16563466781073717888075, 28369382988247830922315, 29549974608965242225739, 30730566229682653529163, 33091749471117476136011, 34272341091834887439435, 35452932712552298742859, 37814115953987121349707, 38994707574704532653131, 40175299195421943956555, 42536482436856766563403, 43717074057574177866827, 44897665678291589170251, 47258848919726411777099, 48439440540443823080523, 49620032161161234383947, 51981215402596056990795, 53161807023313468294219, 54342398644030879597643, 66148314851204992631883, 67328906471922403935307, 68509498092639815238731, 70870681334074637845579, 75593047816944283059275, 80315414299813928272971, 85037780782683573486667, 89760147265553218700363, 103927246714162154341451, 108649613197031799555147, 151150911542858606478411, 153512094784293429085259, 226708775268772929897547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 150 (v := 35184091029959640139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 14 (v := 1215775711747370943563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 180 (v := 2396367332464782246987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 102 (v := 4757550573899604853835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 29 (v := 5938142194617016157259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 108 (v := 7118733815334427460683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 71 (v := 9479917056769250067531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 85 (v := 10660508677486661370955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 125 (v := 11841100298204072674379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 151 (v := 14202283539638895281227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 98 (v := 15382875160356306584651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 94 (v := 16563466781073717888075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 82 (v := 28369382988247830922315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 22 (v := 29549974608965242225739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 167 (v := 30730566229682653529163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 10 (v := 33091749471117476136011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 20 (v := 34272341091834887439435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 61 (v := 35452932712552298742859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 160 (v := 37814115953987121349707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 4 (v := 38994707574704532653131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 113 (v := 40175299195421943956555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 95 (v := 42536482436856766563403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 105 (v := 43717074057574177866827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 126 (v := 44897665678291589170251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 175 (v := 47258848919726411777099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 133 (v := 48439440540443823080523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 184 (v := 49620032161161234383947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 52 (v := 51981215402596056990795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 144 (v := 53161807023313468294219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 132 (v := 54342398644030879597643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 160 (v := 66148314851204992631883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 106 (v := 67328906471922403935307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 120 (v := 68509498092639815238731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 17 (v := 70870681334074637845579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 35 (v := 75593047816944283059275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 4 (v := 80315414299813928272971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 86 (v := 85037780782683573486667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 11 (v := 89760147265553218700363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 102 (v := 103927246714162154341451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 65 (v := 108649613197031799555147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 5 (v := 151150911542858606478411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 179 (v := 153512094784293429085259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 82 (v := 226708775268772929897547) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)])]
theorem walked : RowMask.check 35184091029959640139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 35184091029959640139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 35184091029959640139 keys moves eq walked)
end EmberLeaf7x44
namespace EmberLeaf7x45
def keys : List Nat := [36337012534566487115, 1216928633251977790539, 3578111874686800397387, 4758703495404211700811, 5939295116121623004235, 75594200738448889906251, 80316567221318535119947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 158 (v := 36337012534566487115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 15 (v := 1216928633251977790539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 59 (v := 3578111874686800397387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 106 (v := 4758703495404211700811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 30 (v := 5939295116121623004235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 43 (v := 75594200738448889906251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 8 (v := 80316567221318535119947) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (128, [(0, 11), (1, 7), (2, 8), (3, 9)]), (144, [(0, 11), (1, 7), (2, 8), (3, 9)]), (160, [(4, 5)]), (176, [(0, 11), (1, 7), (2, 8), (3, 9)]), (192, [(0, 11), (1, 7), (2, 8), (3, 9)]), (208, [(0, 11), (1, 7), (2, 8), (3, 9)]), (224, [(4, 5)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (384, [(0, 11), (1, 7), (2, 8), (3, 9)]), (400, [(0, 11), (1, 7), (2, 8), (3, 9)]), (416, [(4, 5)]), (448, [(0, 11), (1, 7), (2, 8), (3, 9)]), (512, [(0, 11), (1, 7), (2, 8), (3, 9)]), (528, [(0, 11), (1, 7), (2, 8), (3, 9)]), (544, [(4, 5)]), (560, [(0, 11), (1, 4), (2, 5), (3, 9), (4, 6), (5, 7), (6, 8), (7, 10), (8, 12), (9, 11), (10, 12), (11, 12)]), (576, [(0, 11), (1, 7), (2, 8), (3, 9)]), (592, [(0, 11), (1, 7), (2, 8), (3, 9)]), (608, [(4, 5)]), (640, [(0, 11), (1, 7), (2, 8), (3, 9)]), (656, [(0, 11), (1, 7), (2, 8), (3, 9)]), (672, [(4, 5)]), (704, [(0, 11), (1, 7), (2, 8), (3, 9)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (896, [(0, 11), (1, 7), (2, 8), (3, 9)]), (1152, [(0, 11), (1, 7), (2, 8), (3, 9)]), (1216, [(0, 11), (1, 7), (2, 8), (3, 9)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1408, [(0, 11), (1, 7), (2, 8), (3, 9)])]
theorem walked : RowMask.check 36337012534566487115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36337012534566487115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36337012534566487115 keys moves eq walked)
end EmberLeaf7x45
namespace EmberLeaf7x46
def keys : List Nat := [36913473286869910603, 75594777199201193329739, 151152640925115516748875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 0 (v := 36913473286869910603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 69 (v := 75594777199201193329739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 45 (v := 151152640925115516748875) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36913473286869910603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36913473286869910603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36913473286869910603 keys moves eq walked)
end EmberLeaf7x46
namespace EmberLeaf7x47
def keys : List Nat := [39219316296083604555, 4761585799165728818251, 9483952282035374031947, 28373418213513954886731, 37818151179253245314123, 47262884144992535741515, 66152350076471116596299, 75597083042210407023691, 80319449525080052237387, 85041816007949697451083, 103931281939428278305867, 151154946768124730442827, 160599679733864020870219, 179489145665342601725003, 188933878631081892152395, 198378611596821182579787, 217268077528299763434571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 123 (v := 39219316296083604555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 14 (v := 4761585799165728818251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 158 (v := 9483952282035374031947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 154 (v := 28373418213513954886731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 60 (v := 37818151179253245314123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 35 (v := 47262884144992535741515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 186 (v := 66152350076471116596299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 150 (v := 75597083042210407023691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 77 (v := 80319449525080052237387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 140 (v := 85041816007949697451083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 142 (v := 103931281939428278305867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 166 (v := 151154946768124730442827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 134 (v := 160599679733864020870219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 146 (v := 179489145665342601725003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 65 (v := 188933878631081892152395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 78 (v := 198378611596821182579787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 168 (v := 217268077528299763434571) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (2304, [(7, 8)]), (2816, [(7, 8)])]
theorem walked : RowMask.check 39219316296083604555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39219316296083604555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39219316296083604555 keys moves eq walked)
end EmberLeaf7x47
