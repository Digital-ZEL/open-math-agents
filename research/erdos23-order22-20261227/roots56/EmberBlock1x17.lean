import Batch003
import Batch004
import Batch015
import Batch021
import Batch027
import Batch031
import Batch049
import Batch055
import Batch058
import Batch064
import Batch073
import Batch079
import Batch082
import Batch085
import Batch096
import Batch100
import Batch102
import Batch112
import Batch113
import Batch122
import Batch128
import Batch137
import Batch142
import Batch165
import Batch172
import Batch179
import Batch187
import Batch190
import Batch212
import Batch213
import Batch218
import Batch221
import Batch232
import Batch233
import Batch242
import Batch243
import Batch247
import Batch255
import Batch262
import Batch267
import Batch271
import Batch283
import Batch284
import Batch288
import Batch291
import Batch294
import Batch304
import Batch305
import Batch311
import Batch314
import Batch323
import Batch324
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x14
def keys : List Nat := [7504282585867420747, 1188095903303278724171, 2368687524020690027595, 9452237248325157848139, 10632828869042569151563, 11813420489759980454987, 18896970214064448275531, 20077561834781859578955, 21258153455499270882379, 28341703179803738702923, 29522294800521150006347, 30702886421238561309771, 37786436145543029130315, 40147619386977851737163, 47231169111282319557707, 49592352352717142164555, 75565368008500190839883, 76745959629217602143307, 85010100974239481267275, 86190692594956892570699, 113344299871457352549451, 151123231734414514259019, 153484414975849336865867, 170012697665893095113803, 172373880907327917720651, 188902163597371675968587, 191263346838806498575435, 226681095460328837678155, 264460027323285999387723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 191 (v := 7504282585867420747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 50 (v := 1188095903303278724171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 7 (v := 2368687524020690027595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 50 (v := 9452237248325157848139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 113 (v := 10632828869042569151563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 153 (v := 11813420489759980454987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 76 (v := 18896970214064448275531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 163 (v := 20077561834781859578955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 166 (v := 21258153455499270882379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 27 (v := 28341703179803738702923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 114 (v := 29522294800521150006347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 134 (v := 30702886421238561309771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 176 (v := 37786436145543029130315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 127 (v := 40147619386977851737163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 98 (v := 47231169111282319557707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 148 (v := 49592352352717142164555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 33 (v := 75565368008500190839883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 131 (v := 76745959629217602143307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 165 (v := 85010100974239481267275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 189 (v := 86190692594956892570699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 160 (v := 113344299871457352549451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 111 (v := 151123231734414514259019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 159 (v := 153484414975849336865867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 2 (v := 170012697665893095113803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 20 (v := 172373880907327917720651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 160 (v := 188902163597371675968587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 97 (v := 191263346838806498575435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 128 (v := 226681095460328837678155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 149 (v := 264460027323285999387723) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (96, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (336, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (352, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (608, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1232, [(11, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 11), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 7504282585867420747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7504282585867420747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7504282585867420747 keys moves eq walked)
end EmberLeaf1x14
namespace EmberLeaf1x15
def keys : List Nat := [8657204090474267723, 1189248824807885571147, 3550432066242708177995, 18898123135569055122507, 20078714756286466425931, 22439897997721289032779, 76747112550722208990283, 170013850587397701960779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 46 (v := 8657204090474267723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 67 (v := 1189248824807885571147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 60 (v := 3550432066242708177995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 121 (v := 18898123135569055122507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 174 (v := 20078714756286466425931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 155 (v := 22439897997721289032779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 141 (v := 76747112550722208990283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 42 (v := 170013850587397701960779) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (96, [(4, 5), (9, 10)]), (112, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (128, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (144, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (160, [(4, 5), (9, 10)]), (176, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (224, [(4, 5), (9, 10)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (288, [(4, 5), (9, 10)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (336, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (352, [(4, 5), (9, 10)]), (368, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (384, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (400, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (416, [(4, 5), (9, 10)]), (432, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (480, [(4, 5), (9, 10)]), (496, [(11, 12)]), (512, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (544, [(4, 5), (9, 10)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (608, [(4, 5), (9, 10)]), (640, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (672, [(4, 5), (9, 10)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1152, [(4, 5), (9, 10)]), (1168, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1536, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1664, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (2048, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (2560, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (3072, [(4, 5), (9, 10)]), (3584, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)])]
theorem walked : RowMask.check 8657204090474267723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8657204090474267723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8657204090474267723 keys moves eq walked)
end EmberLeaf1x15
namespace EmberLeaf1x16
def keys : List Nat := [9233664842777691211, 37788165527799939400779, 113346029253714262819915, 151124961116671424529483, 188903892979628586239051, 264461756705542909658187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 78 (v := 9233664842777691211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 43 (v := 37788165527799939400779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 8 (v := 113346029253714262819915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 180 (v := 151124961116671424529483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 25 (v := 188903892979628586239051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 183 (v := 264461756705542909658187) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(1024, [(4, 5), (9, 10)]), (3072, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 9233664842777691211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9233664842777691211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9233664842777691211 keys moves eq walked)
end EmberLeaf1x16
namespace EmberLeaf1x17
def keys : List Nat := [9810125595081114699, 1190401746312492418123, 2370993367029903721547, 4732176608464726328395, 9454543091334371542091, 14176909574204016755787, 37788741988552242824267, 40149925229987065431115, 42511108471421888037963, 47233474954291533251659, 75567673851509404533835, 76748265472226815837259, 80290040334379049747531, 85012406817248694961227, 113346605714466566243403, 118068972197336211457099, 122791338680205856670795, 151125537577423727952971, 153486720818858550559819, 155847904060293373166667, 160570270543163018380363, 165292637026032663594059, 188904469440380889662539, 191265652681815712269387, 193626835923250534876235, 198349202406120180089931, 226683401303338051372107, 231405767786207696585803, 236128134269077341799499, 264462333166295213081675, 269184699649164858295371, 273907066132034503509067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 138 (v := 9810125595081114699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 111 (v := 1190401746312492418123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 93 (v := 2370993367029903721547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 189 (v := 4732176608464726328395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 106 (v := 9454543091334371542091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 122 (v := 14176909574204016755787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 99 (v := 37788741988552242824267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 174 (v := 40149925229987065431115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 97 (v := 42511108471421888037963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 138 (v := 47233474954291533251659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 144 (v := 75567673851509404533835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 172 (v := 76748265472226815837259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 163 (v := 80290040334379049747531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 191 (v := 85012406817248694961227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 43 (v := 113346605714466566243403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 162 (v := 118068972197336211457099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 131 (v := 122791338680205856670795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 45 (v := 151125537577423727952971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 11 (v := 153486720818858550559819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 128 (v := 155847904060293373166667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 103 (v := 160570270543163018380363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 27 (v := 165292637026032663594059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 79 (v := 188904469440380889662539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 120 (v := 191265652681815712269387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 0 (v := 193626835923250534876235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 119 (v := 198349202406120180089931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 45 (v := 226683401303338051372107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 112 (v := 231405767786207696585803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 121 (v := 236128134269077341799499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 20 (v := 264462333166295213081675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 172 (v := 269184699649164858295371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 156 (v := 273907066132034503509067) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (9, 10), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (672, [(4, 5), (9, 10), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2208, [(4, 5), (9, 10), (11, 12)]), (2272, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)]), (2720, [(4, 5), (9, 10), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(4, 5), (9, 10), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 9810125595081114699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9810125595081114699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9810125595081114699 keys moves eq walked)
end EmberLeaf1x17
