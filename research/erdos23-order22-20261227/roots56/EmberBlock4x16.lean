import Batch003
import Batch004
import Batch015
import Batch021
import Batch049
import Batch055
import Batch058
import Batch073
import Batch079
import Batch082
import Batch096
import Batch100
import Batch102
import Batch112
import Batch113
import Batch137
import Batch165
import Batch172
import Batch175
import Batch187
import Batch190
import Batch191
import Batch212
import Batch213
import Batch221
import Batch232
import Batch242
import Batch266
import Batch267
import Batch271
import Batch283
import Batch284
import Batch304
import Batch309
import Batch323
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x13
def keys : List Nat := [6926698132680410187, 9451659663871970837579, 18896392629611261264971, 28341125595350551692363, 37785858561089842119755, 47230591526829132547147, 75564790424047003829323, 85009523389786294256715, 113343722287004165538891, 122788455252743455966283, 151122654149961327248459, 170012120081439908103243, 188901586012918488958027, 226680517875875650667595, 264459449738832812377163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 162 (v := 6926698132680410187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 38 (v := 9451659663871970837579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 49 (v := 18896392629611261264971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 18 (v := 28341125595350551692363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 150 (v := 37785858561089842119755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 89 (v := 47230591526829132547147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 9 (v := 75564790424047003829323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 157 (v := 85009523389786294256715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 143 (v := 113343722287004165538891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 107 (v := 122788455252743455966283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 83 (v := 151122654149961327248459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 167 (v := 170012120081439908103243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 134 (v := 188901586012918488958027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 104 (v := 226680517875875650667595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 136 (v := 264459449738832812377163) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (448, [(11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (704, [(11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1216, [(11, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 6926698132680410187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6926698132680410187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6926698132680410187 keys moves eq walked)
end EmberLeaf4x13
namespace EmberLeaf4x14
def keys : List Nat := [7503158884983833675, 1188094779602395137099, 2368686400319806440523, 9452236124624274261067, 10632827745341685564491, 11813419366059096867915, 18896969090363564688459, 20077560711080975991883, 21258152331798387295307, 28341702056102855115851, 29522293676820266419275, 30702885297537677722699, 37786435021842145543243, 47231167987581435970635, 75565366884799307252811, 76745958505516718556235, 77926550126234129859659, 85010099850538597680203, 86190691471256008983627, 87371283091973420287051, 113344298747756468962379, 122789031713495759389771, 151123230610713630671947, 153484413852148453278795, 170012696542192211526731, 172373879783627034133579, 188902162473670792381515, 226681094336627954091083, 229042277578062776697931, 264460026199585115800651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 189 (v := 7503158884983833675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 48 (v := 1188094779602395137099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 5 (v := 2368686400319806440523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 49 (v := 9452236124624274261067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 112 (v := 10632827745341685564491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 152 (v := 11813419366059096867915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 75 (v := 18896969090363564688459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 162 (v := 20077560711080975991883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 165 (v := 21258152331798387295307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 26 (v := 28341702056102855115851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 113 (v := 29522293676820266419275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 133 (v := 30702885297537677722699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 174 (v := 37786435021842145543243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 97 (v := 47231167987581435970635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 31 (v := 75565366884799307252811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 129 (v := 76745958505516718556235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 41 (v := 77926550126234129859659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 164 (v := 85010099850538597680203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 188 (v := 86190691471256008983627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 175 (v := 87371283091973420287051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 158 (v := 113344298747756468962379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 112 (v := 122789031713495759389771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 109 (v := 151123230610713630671947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 157 (v := 153484413852148453278795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 1 (v := 170012696542192211526731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 19 (v := 172373879783627034133579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 158 (v := 188902162473670792381515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 126 (v := 226681094336627954091083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 101 (v := 229042277578062776697931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 147 (v := 264460026199585115800651) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (96, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (336, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (352, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1120, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1136, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 7503158884983833675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7503158884983833675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7503158884983833675 keys moves eq walked)
end EmberLeaf4x14
namespace EmberLeaf4x15
def keys : List Nat := [8656080389590680651, 1189247701107001984075, 9453389046128881108043, 10633980666846292411467, 18898122011868171535435, 20078713632585582838859, 28342854977607461962827, 29523446598324873266251, 37787587943346752390219, 47232320909086042817611, 75566519806303914099787, 76747111427021325403211, 85011252772043204527179, 86191844392760615830603, 113345451669261075809355, 122790184635000366236747, 151124383532218237518923, 170013849463696818373707, 226682247258132560938059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 44 (v := 8656080389590680651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 65 (v := 1189247701107001984075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 70 (v := 9453389046128881108043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 121 (v := 10633980666846292411467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 120 (v := 18898122011868171535435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 173 (v := 20078713632585582838859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 42 (v := 28342854977607461962827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 120 (v := 29523446598324873266251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 17 (v := 37787587943346752390219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 112 (v := 47232320909086042817611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 64 (v := 75566519806303914099787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 139 (v := 76747111427021325403211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 175 (v := 85011252772043204527179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 0 (v := 86191844392760615830603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 183 (v := 113345451669261075809355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 121 (v := 122790184635000366236747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 150 (v := 151124383532218237518923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 41 (v := 170013849463696818373707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 158 (v := 226682247258132560938059) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (160, [(4, 5)]), (176, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (224, [(4, 5)]), (240, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (288, [(4, 5)]), (304, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (336, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (352, [(4, 5)]), (368, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (416, [(4, 5)]), (432, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1120, [(4, 5)]), (1136, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1184, [(4, 5)]), (1200, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 8656080389590680651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8656080389590680651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8656080389590680651 keys moves eq walked)
end EmberLeaf4x15
namespace EmberLeaf4x16
def keys : List Nat := [9232541141894104139, 37788164404099055813707, 75567096267056217523275, 113346028130013379232843, 151124959992970540942411, 188903891855927702651979, 226682823718884864361547, 264461755581842026071115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 75 (v := 9232541141894104139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 40 (v := 37788164404099055813707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 90 (v := 75567096267056217523275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 6 (v := 113346028130013379232843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 177 (v := 151124959992970540942411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 22 (v := 188903891855927702651979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 184 (v := 226682823718884864361547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 181 (v := 264461755581842026071115) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 9232541141894104139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9232541141894104139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9232541141894104139 keys moves eq walked)
end EmberLeaf4x16
