import Batch005
import Batch006
import Batch016
import Batch022
import Batch032
import Batch033
import Batch038
import Batch050
import Batch055
import Batch059
import Batch064
import Batch065
import Batch067
import Batch114
import Batch129
import Batch138
import Batch166
import Batch173
import Batch175
import Batch180
import Batch184
import Batch188
import Batch191
import Batch192
import Batch213
import Batch214
import Batch219
import Batch221
import Batch234
import Batch243
import Batch248
import Batch256
import Batch285
import Batch291
import Batch306
import Batch309
import Batch311
import Batch312
import Batch314
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x21
def keys : List Nat := [13267766408018068555, 1193859387125429371979, 9458000732147308495947, 10638592352864719799371, 75571131492322341487691, 76751723113039752791115, 85015864458061631915083, 86196456078779043218507, 151128995218236664906827, 160573728183975955334219, 226686858944150988325963, 236131591909890278753355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 127 (v := 13267766408018068555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 0 (v := 1193859387125429371979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 68 (v := 9458000732147308495947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 161 (v := 10638592352864719799371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 101 (v := 75571131492322341487691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 37 (v := 76751723113039752791115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 45 (v := 85015864458061631915083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 14 (v := 86196456078779043218507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 27 (v := 151128995218236664906827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 60 (v := 160573728183975955334219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 0 (v := 226686858944150988325963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 167 (v := 236131591909890278753355) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (160, [(4, 5)]), (176, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (224, [(4, 5)]), (240, [(11, 12)]), (512, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (640, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(4, 5)]), (1136, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1184, [(4, 5)]), (1200, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1536, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1664, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2688, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3712, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 13267766408018068555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13267766408018068555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13267766408018068555 keys moves eq walked)
end EmberLeaf4x21
namespace EmberLeaf4x22
def keys : List Nat := [13844227160321492043, 9458577192899611919435, 37792776090117483201611, 47237509055856773629003, 75571707953074644911179, 85016440918813935338571, 113350639816031806620747, 122795372781771097048139, 151129571678988968330315, 188908503541946130039883, 226687435404903291749451, 264466367267860453459019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 154 (v := 13844227160321492043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 84 (v := 9458577192899611919435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 91 (v := 37792776090117483201611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 72 (v := 47237509055856773629003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 118 (v := 75571707953074644911179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 54 (v := 85016440918813935338571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 175 (v := 113350639816031806620747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 179 (v := 122795372781771097048139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 49 (v := 151129571678988968330315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 57 (v := 188908503541946130039883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 17 (v := 226687435404903291749451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 133 (v := 264466367267860453459019) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13844227160321492043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13844227160321492043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13844227160321492043 keys moves eq walked)
end EmberLeaf4x22
namespace EmberLeaf4x23
def keys : List Nat := [14420687912624915531, 1195012308630036218955, 2375603929347447522379, 4736787170782270129227, 9459153653651915342923, 10639745274369326646347, 11820336895086737949771, 14181520136521560556619, 37793352550869786625099, 42515719033739431838795, 47238085516609077052491, 75572284413826948334667, 76752876034544359638091, 77933467655261770941515, 80294650896696593548363, 85017017379566238762059, 86197609000283650065483, 87378200621001061368907, 113351216276784110044235, 118073582759653755257931, 122795949242523400471627, 151130148139741271753803, 153491331381176094360651, 155852514622610916967499, 188909080002698433463371, 193631446485568078677067, 226688011865655595172939, 229049195107090417779787, 231410378348525240386635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 4 (v := 14420687912624915531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 23 (v := 1195012308630036218955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 66 (v := 2375603929347447522379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 158 (v := 4736787170782270129227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 108 (v := 9459153653651915342923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 174 (v := 10639745274369326646347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 120 (v := 11820336895086737949771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 181 (v := 14181520136521560556619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 131 (v := 37793352550869786625099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 43 (v := 42515719033739431838795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 96 (v := 47238085516609077052491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 153 (v := 75572284413826948334667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 50 (v := 76752876034544359638091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 144 (v := 77933467655261770941515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 107 (v := 80294650896696593548363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 67 (v := 85017017379566238762059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 22 (v := 86197609000283650065483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 11 (v := 87378200621001061368907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 6 (v := 113351216276784110044235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 47 (v := 118073582759653755257931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 191 (v := 122795949242523400471627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 90 (v := 151130148139741271753803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 73 (v := 153491331381176094360651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 29 (v := 155852514622610916967499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 95 (v := 188909080002698433463371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 72 (v := 193631446485568078677067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 48 (v := 226688011865655595172939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 147 (v := 229049195107090417779787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 188 (v := 231410378348525240386635) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (11, 12)]), (3168, [(4, 5), (11, 12)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3648, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 14420687912624915531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14420687912624915531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14420687912624915531 keys moves eq walked)
end EmberLeaf4x23
namespace EmberLeaf4x24
def keys : List Nat := [15573609417231762507, 1196165230134643065931, 4737940092286876976203, 5918531713004288279627, 9460306575156522189899, 10640898195873933493323, 14182673058026167403595, 15363264678743578707019, 75573437335331555181643, 76754028956048966485067, 80295803818201200395339, 81476395438918611698763, 85018170301070845609035, 86198761921788256912459, 151131301061245878600779, 155853667544115523814475, 226689164787160202019915, 231411531270029847233611]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 49 (v := 15573609417231762507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 42 (v := 1196165230134643065931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 6 (v := 4737940092286876976203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 123 (v := 5918531713004288279627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 138 (v := 9460306575156522189899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 188 (v := 10640898195873933493323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 5 (v := 14182673058026167403595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 53 (v := 15363264678743578707019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 187 (v := 75573437335331555181643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 61 (v := 76754028956048966485067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 137 (v := 80295803818201200395339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 52 (v := 81476395438918611698763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 84 (v := 85018170301070845609035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 30 (v := 86198761921788256912459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 133 (v := 151131301061245878600779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 67 (v := 155853667544115523814475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 79 (v := 226689164787160202019915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 22 (v := 231411531270029847233611) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (512, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (576, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (640, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1184, [(4, 5)]), (1200, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1536, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1600, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1664, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3648, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 15573609417231762507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15573609417231762507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15573609417231762507 keys moves eq walked)
end EmberLeaf4x24
