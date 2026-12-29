import Batch001
import Batch002
import Batch014
import Batch019
import Batch026
import Batch030
import Batch037
import Batch040
import Batch045
import Batch047
import Batch048
import Batch055
import Batch057
import Batch062
import Batch071
import Batch072
import Batch079
import Batch081
import Batch085
import Batch094
import Batch095
import Batch100
import Batch102
import Batch104
import Batch111
import Batch121
import Batch127
import Batch136
import Batch142
import Batch163
import Batch172
import Batch178
import Batch183
import Batch187
import Batch190
import Batch211
import Batch212
import Batch221
import Batch230
import Batch231
import Batch242
import Batch254
import Batch255
import Batch259
import Batch265
import Batch270
import Batch276
import Batch278
import Batch282
import Batch288
import Batch293
import Batch294
import Batch296
import Batch303
import Batch314
import Batch322
import Batch323
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x5
def keys : List Nat := [2316135815136609355, 4724682618684781823051, 9447049101554427036747, 18891782067293717464139, 28336515033033007891531, 37781247998772298318923, 47225980964511588746315, 113339111724686621738059, 122783844690425912165451, 151118043587643783447627, 160562776553383073875019, 170007509519122364302411, 179452242484861654729803, 188896975450600945157195, 198341708416340235584587, 264454839176515268576331, 273899572142254559003723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 171 (v := 2316135815136609355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 37 (v := 4724682618684781823051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 134 (v := 9447049101554427036747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 122 (v := 18891782067293717464139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 182 (v := 28336515033033007891531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 26 (v := 37781247998772298318923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 84 (v := 47225980964511588746315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 130 (v := 113339111724686621738059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 15 (v := 122783844690425912165451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 103 (v := 151118043587643783447627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 98 (v := 160562776553383073875019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 51 (v := 170007509519122364302411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 17 (v := 179452242484861654729803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 23 (v := 188896975450600945157195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 176 (v := 198341708416340235584587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 144 (v := 264454839176515268576331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 104 (v := 273899572142254559003723) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1088, [(11, 12)]), (1152, [(4, 5), (9, 10)]), (1216, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (3072, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 2316135815136609355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2316135815136609355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2316135815136609355 keys moves eq walked)
end EmberLeaf1x5
namespace EmberLeaf1x6
def keys : List Nat := [2892596567440032843, 1183484217284851336267, 2364075838002262639691, 4725259079437085246539, 5905850700154496549963, 7086442320871907853387, 9447625562306730460235, 10628217183024141763659, 11808808803741553067083, 18892358528046020887627, 20072950148763432191051, 21253541769480843494475, 28337091493785311315019, 29517683114502722618443, 30698274735220133921867, 37781824459524601742411, 40143007700959424349259, 42504190942394246956107, 47226557425263892169803, 49587740666698714776651, 75560756322481763451979, 76741347943199174755403, 80283122805351408665675, 85005489288221053879371, 86186080908938465182795, 113339688185438925161547, 122784421151178215588939, 151118620048396086871115, 153479803289830909477963, 160563353014135377298507, 162924536255570199905355, 170008085979874667725899, 172369269221309490332747, 179452818945613958153291, 181814002187048780760139, 188897551911353248580683, 191258735152788071187531, 198342284877092539008075, 200703468118527361614923, 226676483774310410290251, 236121216740049700717643, 264455415637267571999819, 273900148603006862427211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 34 (v := 2892596567440032843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 69 (v := 1183484217284851336267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 146 (v := 2364075838002262639691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 86 (v := 4725259079437085246539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 101 (v := 5905850700154496549963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 170 (v := 7086442320871907853387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 184 (v := 9447625562306730460235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 8 (v := 10628217183024141763659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 156 (v := 11808808803741553067083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 159 (v := 18892358528046020887627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 54 (v := 20072950148763432191051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 176 (v := 21253541769480843494475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 31 (v := 28337091493785311315019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 59 (v := 29517683114502722618443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 20 (v := 30698274735220133921867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 71 (v := 37781824459524601742411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 168 (v := 40143007700959424349259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 35 (v := 42504190942394246956107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 117 (v := 47226557425263892169803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 55 (v := 49587740666698714776651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 124 (v := 75560756322481763451979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 22 (v := 76741347943199174755403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 102 (v := 80283122805351408665675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 51 (v := 85005489288221053879371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 155 (v := 86186080908938465182795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 162 (v := 113339688185438925161547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 30 (v := 122784421151178215588939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 157 (v := 151118620048396086871115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 65 (v := 153479803289830909477963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 147 (v := 160563353014135377298507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 132 (v := 162924536255570199905355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 88 (v := 170008085979874667725899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 140 (v := 172369269221309490332747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 57 (v := 179452818945613958153291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 172 (v := 181814002187048780760139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 67 (v := 188897551911353248580683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 38 (v := 191258735152788071187531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 16 (v := 198342284877092539008075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 28 (v := 200703468118527361614923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 36 (v := 226676483774310410290251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 54 (v := 236121216740049700717643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 175 (v := 264455415637267571999819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 119 (v := 273900148603006862427211) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1600, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 2892596567440032843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2892596567440032843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2892596567440032843 keys moves eq walked)
end EmberLeaf1x6
namespace EmberLeaf1x7
def keys : List Nat := [4045518072046879819, 1184637138789458183243, 3545820380224280790091, 4726412000941692093515, 5907003621659103396939, 8268186863093926003787, 9448778483811337307211, 10629370104528748610635, 12990553345963571217483, 18893511449550627734603, 20074103070268039038027, 22435286311702861644875, 28338244415289918161995, 29518836036007329465419, 31880019277442152072267, 37782977381029208589387, 42505343863898853803083, 47227710346768499016779, 76742500864703781602379, 81464867347573426816075, 86187233830443072029771, 113340841106943532008523, 122785574072682822435915, 151119772969900693718091, 160564505935639984145483, 170009238901379274572875, 179453971867118565000267, 188898704832857855427659, 198343437798597145855051, 264456568558772178846795, 273901301524511469274187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 145 (v := 4045518072046879819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 124 (v := 1184637138789458183243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 167 (v := 3545820380224280790091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 173 (v := 4726412000941692093515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 150 (v := 5907003621659103396939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 76 (v := 8268186863093926003787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 90 (v := 9448778483811337307211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 42 (v := 10629370104528748610635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 5 (v := 12990553345963571217483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 42 (v := 18893511449550627734603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 79 (v := 20074103070268039038027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 106 (v := 22435286311702861644875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 113 (v := 28338244415289918161995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 82 (v := 29518836036007329465419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 144 (v := 31880019277442152072267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 155 (v := 37782977381029208589387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 105 (v := 42505343863898853803083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 184 (v := 47227710346768499016779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 57 (v := 76742500864703781602379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 142 (v := 81464867347573426816075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 165 (v := 86187233830443072029771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 27 (v := 113340841106943532008523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 59 (v := 122785574072682822435915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 69 (v := 151119772969900693718091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 50 (v := 160564505935639984145483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 161 (v := 170009238901379274572875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 137 (v := 179453971867118565000267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 144 (v := 188898704832857855427659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 80 (v := 198343437798597145855051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 37 (v := 264456568558772178846795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 147 (v := 273901301524511469274187) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (160, [(4, 5), (9, 10)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (10, 11)]), (224, [(4, 5), (9, 10)]), (240, [(11, 12)]), (288, [(4, 5), (9, 10)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(4, 5), (9, 10)]), (368, [(11, 12)]), (416, [(4, 5), (9, 10)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (10, 11)]), (480, [(4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1600, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3072, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 4045518072046879819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4045518072046879819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4045518072046879819 keys moves eq walked)
end EmberLeaf1x7
