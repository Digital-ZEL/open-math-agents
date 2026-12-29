import Batch004
import Batch005
import Batch015
import Batch021
import Batch031
import Batch032
import Batch038
import Batch049
import Batch050
import Batch055
import Batch059
import Batch064
import Batch067
import Batch113
import Batch114
import Batch128
import Batch137
import Batch138
import Batch165
import Batch166
import Batch172
import Batch173
import Batch175
import Batch179
import Batch180
import Batch184
import Batch187
import Batch188
import Batch191
import Batch192
import Batch213
import Batch218
import Batch221
import Batch233
import Batch243
import Batch247
import Batch255
import Batch256
import Batch260
import Batch262
import Batch284
import Batch285
import Batch290
import Batch294
import Batch295
import Batch305
import Batch309
import Batch311
import Batch314
import Batch315
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x17
def keys : List Nat := [9809001894197527627, 1190400622611608831051, 2370992243329020134475, 4732175484763842741323, 9454541967633487955019, 14176908450503133168715, 37788740864851359237195, 42511107347721004450891, 47233473830590649664587, 75567672727808520946763, 76748264348525932250187, 77928855969243343553611, 80290039210678166160459, 85012405693547811374155, 113346604590765682656331, 118068971073635327870027, 122791337556504973083723, 151125536453722844365899, 153486719695157666972747, 155847902936592489579595, 160570269419462134793291, 165292635902331780006987, 188904468316680006075467, 193626834799549651289163, 198349201282419296502859, 226683400179637167785035, 229044583421071990391883, 231405766662506812998731, 236128133145376458212427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 137 (v := 9809001894197527627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 110 (v := 1190400622611608831051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 92 (v := 2370992243329020134475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 188 (v := 4732175484763842741323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 105 (v := 9454541967633487955019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 121 (v := 14176908450503133168715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 98 (v := 37788740864851359237195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 96 (v := 42511107347721004450891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 137 (v := 47233473830590649664587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 143 (v := 75567672727808520946763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 171 (v := 76748264348525932250187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 84 (v := 77928855969243343553611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 162 (v := 80290039210678166160459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 190 (v := 85012405693547811374155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 42 (v := 113346604590765682656331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 161 (v := 118068971073635327870027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 130 (v := 122791337556504973083723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 44 (v := 151125536453722844365899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 10 (v := 153486719695157666972747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 127 (v := 155847902936592489579595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 102 (v := 160570269419462134793291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 26 (v := 165292635902331780006987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 78 (v := 188904468316680006075467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 191 (v := 193626834799549651289163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 118 (v := 198349201282419296502859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 44 (v := 226683400179637167785035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 126 (v := 229044583421071990391883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 111 (v := 231405766662506812998731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 120 (v := 236128133145376458212427) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1168, [(11, 12)]), (1184, [(4, 5), (11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (11, 12)]), (2208, [(4, 5), (11, 12)]), (2272, [(4, 5), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3168, [(4, 5), (11, 12)]), (3232, [(4, 5), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3296, [(4, 5), (11, 12)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3648, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3712, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 9809001894197527627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9809001894197527627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9809001894197527627 keys moves eq walked)
end EmberLeaf4x17
namespace EmberLeaf4x18
def keys : List Nat := [10961923398804374603, 1191553544116215678027, 4733328406268449588299, 5913920026985860891723, 9455694889138094801995, 10636286509855506105419, 14178061372007740015691, 15358652992725151319115, 75568825649313127793739, 76749417270030539097163, 80291192132182773007435, 81471783752900184310859, 85013558615052418221131, 86194150235769829524555, 151126689375227451212875, 155849055858097096426571, 160571422340966741640267, 165293788823836386853963, 226684553101141774632011, 231406919584011419845707, 236129286066881065059403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 21 (v := 10961923398804374603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 150 (v := 1191553544116215678027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 60 (v := 4733328406268449588299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 76 (v := 5913920026985860891723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 167 (v := 9455694889138094801995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 146 (v := 10636286509855506105419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 157 (v := 14178061372007740015691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 43 (v := 15358652992725151319115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 13 (v := 75568825649313127793739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 4 (v := 76749417270030539097163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 25 (v := 80291192132182773007435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 22 (v := 81471783752900184310859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 16 (v := 85013558615052418221131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 7 (v := 86194150235769829524555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 117 (v := 151126689375227451212875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 190 (v := 155849055858097096426571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 161 (v := 160571422340966741640267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 59 (v := 165293788823836386853963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 104 (v := 226684553101141774632011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 164 (v := 231406919584011419845707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 138 (v := 236129286066881065059403) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (512, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (576, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (640, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1184, [(4, 5)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1536, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1600, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1664, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2688, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3648, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3712, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 10961923398804374603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10961923398804374603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10961923398804374603 keys moves eq walked)
end EmberLeaf4x18
namespace EmberLeaf4x19
def keys : List Nat := [11538384151107798091, 9456271349890398225483, 37790470247108269507659, 47235203212847559935051, 75569402110065431217227, 85014135075804721644619, 113348333973022592926795, 122793066938761883354187, 151127265835979754636363, 160571998801719045063755, 188906197698936916345931, 198350930664676206773323, 226685129561894078055499, 236129862527633368482891, 264464061424851239765067, 273908794390590530192459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 50 (v := 11538384151107798091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 190 (v := 9456271349890398225483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 0 (v := 37790470247108269507659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 7 (v := 47235203212847559935051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 34 (v := 75569402110065431217227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 24 (v := 85014135075804721644619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 105 (v := 113348333973022592926795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 152 (v := 122793066938761883354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 144 (v := 151127265835979754636363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 182 (v := 160571998801719045063755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 163 (v := 188906197698936916345931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 175 (v := 198350930664676206773323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 125 (v := 226685129561894078055499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 146 (v := 236129862527633368482891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 74 (v := 264464061424851239765067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 173 (v := 273908794390590530192459) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1216, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 11538384151107798091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11538384151107798091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11538384151107798091 keys moves eq walked)
end EmberLeaf4x19
namespace EmberLeaf4x20
def keys : List Nat := [12114844903411221579, 1192706465620822525003, 2373298086338233828427, 9456847810642701648971, 10637439431360112952395, 11818031052077524255819, 37791046707860572931147, 47235779673599863358539, 75569978570817734640715, 76750570191535145944139, 77931161812252557247563, 85014711536557025068107, 86195303157274436371531, 87375894777991847674955, 113348910433774896350283, 122793643399514186777675, 151127842296732058059851, 153489025538166880666699, 160572575262471348487243, 162933758503906171094091, 188906774159689219769419, 198351507125428510196811, 226685706022646381478987, 229046889264081204085835, 236130438988385671906379, 238491622229820494513227]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 81 (v := 12114844903411221579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 173 (v := 1192706465620822525003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 187 (v := 2373298086338233828427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 27 (v := 9456847810642701648971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 154 (v := 10637439431360112952395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 65 (v := 11818031052077524255819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 29 (v := 37791046707860572931147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 28 (v := 47235779673599863358539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 61 (v := 75569978570817734640715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 21 (v := 76750570191535145944139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 117 (v := 77931161812252557247563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 32 (v := 85014711536557025068107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 10 (v := 86195303157274436371531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 2 (v := 87375894777991847674955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 126 (v := 113348910433774896350283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 159 (v := 122793643399514186777675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 175 (v := 151127842296732058059851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 41 (v := 153489025538166880666699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 19 (v := 160572575262471348487243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 24 (v := 162933758503906171094091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 0 (v := 188906774159689219769419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 4 (v := 198351507125428510196811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 152 (v := 226685706022646381478987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 136 (v := 229046889264081204085835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 154 (v := 236130438988385671906379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 148 (v := 238491622229820494513227) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1072, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1136, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3712, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 12114844903411221579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12114844903411221579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12114844903411221579 keys moves eq walked)
end EmberLeaf4x20
