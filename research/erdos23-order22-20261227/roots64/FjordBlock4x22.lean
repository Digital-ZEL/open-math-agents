import Batch003
import Batch004
import Batch015
import Batch020
import Batch021
import Batch031
import Batch042
import Batch049
import Batch059
import Batch064
import Batch068
import Batch073
import Batch079
import Batch080
import Batch082
import Batch083
import Batch088
import Batch092
import Batch096
import Batch102
import Batch106
import Batch108
import Batch112
import Batch113
import Batch122
import Batch128
import Batch133
import Batch137
import Batch142
import Batch164
import Batch165
import Batch172
import Batch179
import Batch187
import Batch196
import Batch200
import Batch203
import Batch206
import Batch212
import Batch213
import Batch218
import Batch221
import Batch232
import Batch233
import Batch242
import Batch243
import Batch247
import Batch251
import Batch255
import Batch259
import Batch262
import Batch263
import Batch266
import Batch267
import Batch271
import Batch283
import Batch284
import Batch288
import Batch290
import Batch292
import Batch294
import Batch296
import Batch304
import Batch305
import Batch311
import Batch314
import Batch318
import Batch323
import Batch324
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x18
def keys : List Nat := [6918814634309256267, 9451651780373599683659, 18896384746112890111051, 28341117711852180538443, 37785850677591470965835, 47230583643330761393227, 75564782540548632675403, 85009515506287923102795, 94454248472027213530187, 103898981437766503957579, 113343714403505794384971, 151122646266462956094539, 170012112197941536949323, 188901578129420117804107, 226680509992377279513675, 245569975923855860368459, 264459441855334441223243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 149 (v := 6918814634309256267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 32 (v := 9451651780373599683659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 36 (v := 18896384746112890111051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 12 (v := 28341117711852180538443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 139 (v := 37785850677591470965835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 83 (v := 47230583643330761393227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 191 (v := 75564782540548632675403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 154 (v := 85009515506287923102795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 124 (v := 94454248472027213530187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 81 (v := 103898981437766503957579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 132 (v := 113343714403505794384971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 70 (v := 151122646266462956094539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 154 (v := 170012112197941536949323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 123 (v := 188901578129420117804107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 94 (v := 226680509992377279513675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 13 (v := 245569975923855860368459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 125 (v := 264459441855334441223243) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (448, [(11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (704, [(11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1216, [(11, 12)]), (1344, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1472, [(11, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 11), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 6918814634309256267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6918814634309256267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6918814634309256267 keys moves eq walked)
end FjordLeaf4x18
namespace FjordLeaf4x19
def keys : List Nat := [7495275386612679755, 1188086896104023983179, 2368678516821435286603, 18896961206865193534539, 20077552827582604837963, 21258144448300016141387, 76745950622018347402315, 95635416553496928257099, 153484405968650082124875, 170012688658693840372811, 172373871900128662979659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 182 (v := 7495275386612679755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 42 (v := 1188086896104023983179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 190 (v := 2368678516821435286603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 68 (v := 18896961206865193534539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 156 (v := 20077552827582604837963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 158 (v := 21258144448300016141387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 125 (v := 76745950622018347402315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 40 (v := 95635416553496928257099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 150 (v := 153484405968650082124875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 186 (v := 170012688658693840372811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 12 (v := 172373871900128662979659) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (96, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (112, [(11, 12)]), (128, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (144, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (160, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (336, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (352, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (368, [(11, 12)]), (384, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (400, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (416, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (464, [(11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (496, [(11, 12)]), (512, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (544, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (608, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (640, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (672, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1024, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1152, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1168, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1232, [(11, 12)]), (1280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1344, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1360, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1408, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1424, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1488, [(11, 12)]), (1536, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1664, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (2048, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (2560, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (2592, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (3072, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (3328, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (3584, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)])]
theorem walked : RowMask.check 7495275386612679755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7495275386612679755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7495275386612679755 keys moves eq walked)
end FjordLeaf4x19
namespace FjordLeaf4x20
def keys : List Nat := [8071736138916103243, 2369254977573738710091, 18897537667617496958027, 21258720909052319564875, 40148186840530900419659, 170013265119446143796299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 14 (v := 8071736138916103243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 22 (v := 2369254977573738710091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 91 (v := 18897537667617496958027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 180 (v := 21258720909052319564875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 135 (v := 40148186840530900419659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 16 (v := 170013265119446143796299) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (96, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (128, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (160, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (352, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (384, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (416, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (512, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (608, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (640, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (672, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (736, [(11, 12)]), (1024, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1152, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1280, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1344, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1408, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1536, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (2048, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (2560, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (3072, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (3328, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (3584, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)])]
theorem walked : RowMask.check 8071736138916103243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8071736138916103243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8071736138916103243 keys moves eq walked)
end FjordLeaf4x20
namespace FjordLeaf4x21
def keys : List Nat := [9224657643522950219, 18898690589122103805003, 37788156520600684659787, 75567088383557846369355, 113346020246515008078923, 151124952109472169788491, 188903883972429331498059, 226682815835386493207627, 264461747698343654917195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 62 (v := 9224657643522950219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 136 (v := 18898690589122103805003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 30 (v := 37788156520600684659787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 78 (v := 75567088383557846369355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 189 (v := 113346020246515008078923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 164 (v := 151124952109472169788491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 12 (v := 188903883972429331498059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 172 (v := 226682815835386493207627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 172 (v := 264461747698343654917195) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9224657643522950219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9224657643522950219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9224657643522950219 keys moves eq walked)
end FjordLeaf4x21
namespace FjordLeaf4x22
def keys : List Nat := [9801118395826373707, 1190392739113237677131, 2370984359830648980555, 4732167601265471587403, 7093350842700294194251, 9454534084135116801099, 11815717325569939407947, 14176900567004762014795, 16538083808439584621643, 18899267049874407228491, 20079858670591818531915, 21260450291309229835339, 23621633532744052442187, 25982816774178875049035, 28344000015613697655883, 30705183257048520262731, 33066366498483342869579, 35427549739918165476427, 37788732981352988083275, 40149916222787810690123, 42511099464222633296971, 44872282705657455903819, 47233465947092278510667, 49594649188527101117515, 75567664844310149792843, 76748256465027561096267, 80290031327179795006539, 85012397810049440220235, 94457130775788730647627, 99179497258658375861323, 103901863741528021075019, 113346596707267311502411, 118068963190136956716107, 122791329673006601929803, 151125528570224473211979, 153486711811659295818827, 155847895053094118425675, 158209078294528941032523, 160570261535963763639371, 162931444777398586246219, 165292628018833408853067, 167653811260268231459915, 188904460433181634921547, 191265643674616457528395, 193626826916051280135243, 195988010157486102742091, 198349193398920925348939, 200710376640355747955787, 226683392296138796631115, 231405758779008441844811, 236128125261878087058507, 264462324159095958340683, 269184690641965603554379, 273907057124835248768075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 127 (v := 9801118395826373707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 103 (v := 1190392739113237677131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 82 (v := 2370984359830648980555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 180 (v := 4732167601265471587403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 12 (v := 7093350842700294194251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 97 (v := 9454534084135116801099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 4 (v := 11815717325569939407947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 116 (v := 14176900567004762014795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 160 (v := 16538083808439584621643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 181 (v := 18899267049874407228491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 0 (v := 20079858670591818531915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 32 (v := 21260450291309229835339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 46 (v := 23621633532744052442187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 141 (v := 25982816774178875049035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 60 (v := 28344000015613697655883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 158 (v := 30705183257048520262731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 62 (v := 33066366498483342869579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 177 (v := 35427549739918165476427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 90 (v := 37788732981352988083275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 170 (v := 40149916222787810690123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 89 (v := 42511099464222633296971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 147 (v := 44872282705657455903819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 133 (v := 47233465947092278510667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 171 (v := 49594649188527101117515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 133 (v := 75567664844310149792843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 165 (v := 76748256465027561096267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 154 (v := 80290031327179795006539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 187 (v := 85012397810049440220235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 188 (v := 94457130775788730647627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 49 (v := 99179497258658375861323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 105 (v := 103901863741528021075019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 34 (v := 113346596707267311502411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 154 (v := 118068963190136956716107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 128 (v := 122791329673006601929803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 35 (v := 151125528570224473211979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 1 (v := 153486711811659295818827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 119 (v := 155847895053094118425675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 148 (v := 158209078294528941032523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 94 (v := 160570261535963763639371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 184 (v := 162931444777398586246219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 21 (v := 165292628018833408853067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 131 (v := 167653811260268231459915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 71 (v := 188904460433181634921547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 116 (v := 191265643674616457528395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 184 (v := 193626826916051280135243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 131 (v := 195988010157486102742091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 114 (v := 198349193398920925348939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 57 (v := 200710376640355747955787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 34 (v := 226683392296138796631115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 103 (v := 231405758779008441844811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 117 (v := 236128125261878087058507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 12 (v := 264462324159095958340683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 165 (v := 269184690641965603554379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 154 (v := 273907057124835248768075) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 9801118395826373707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9801118395826373707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9801118395826373707 keys moves eq walked)
end FjordLeaf4x22
