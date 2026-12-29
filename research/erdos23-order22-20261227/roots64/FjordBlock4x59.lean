import Batch010
import Batch017
import Batch024
import Batch035
import Batch044
import Batch053
import Batch056
import Batch061
import Batch066
import Batch069
import Batch077
import Batch081
import Batch084
import Batch085
import Batch090
import Batch093
import Batch099
import Batch101
import Batch104
import Batch107
import Batch109
import Batch117
import Batch118
import Batch125
import Batch131
import Batch134
import Batch140
import Batch144
import Batch170
import Batch174
import Batch182
import Batch190
import Batch191
import Batch199
import Batch200
import Batch204
import Batch207
import Batch208
import Batch215
import Batch220
import Batch222
import Batch238
import Batch244
import Batch249
import Batch252
import Batch257
import Batch258
import Batch260
import Batch262
import Batch263
import Batch286
import Batch287
import Batch289
import Batch291
import Batch292
import Batch295
import Batch296
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x56
def keys : List Nat := [46118145790942053451, 18935584077269522908235, 37825050008748103763019, 75603981871705265472587, 94493447803183846327371, 113382913734662427182155, 151161845597619588891723, 188940777460576750601291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 65 (v := 46118145790942053451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 106 (v := 18935584077269522908235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 167 (v := 37825050008748103763019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 66 (v := 75603981871705265472587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 47 (v := 94493447803183846327371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 134 (v := 113382913734662427182155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 103 (v := 151161845597619588891723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 166 (v := 188940777460576750601291) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46118145790942053451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46118145790942053451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46118145790942053451 keys moves eq walked)
end FjordLeaf4x56
namespace FjordLeaf4x57
def keys : List Nat := [46694606543245476939, 1227286227260656780363, 2407877847978068083787, 4769061089412890690635, 7130244330847713297483, 9491427572282535904331, 11852610813717358511179, 14213794055152181118027, 16574977296587003724875, 18936160538021826331723, 20116752158739237635147, 21297343779456648938571, 23658527020891471545419, 26019710262326294152267, 28380893503761116759115, 30742076745195939365963, 33103259986630761972811, 35464443228065584579659, 37825626469500407186507, 40186809710935229793355, 42547992952370052400203, 44909176193804875007051, 47270359435239697613899, 49631542676674520220747, 75604558332457568896075, 76785149953174980199499, 80326924815327214109771, 85049291298196859323467, 94494024263936149750859, 95674615884653561054283, 99216390746805794964555, 103938757229675440178251, 113383490195414730605643, 118105856678284375819339, 122828223161154021033035, 151162422058371892315211, 153523605299806714922059, 155884788541241537528907, 158245971782676360135755, 160607155024111182742603, 162968338265546005349451, 165329521506980827956299, 167690704748415650563147, 188941353921329054024779, 191302537162763876631627, 193663720404198699238475, 196024903645633521845323, 198386086887068344452171, 200747270128503167059019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 89 (v := 46694606543245476939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 138 (v := 1227286227260656780363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 157 (v := 2407877847978068083787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 110 (v := 4769061089412890690635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 36 (v := 7130244330847713297483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 69 (v := 9491427572282535904331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 45 (v := 11852610813717358511179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 47 (v := 14213794055152181118027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 140 (v := 16574977296587003724875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 127 (v := 18936160538021826331723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 2 (v := 20116752158739237635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 190 (v := 21297343779456648938571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 4 (v := 23658527020891471545419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 77 (v := 26019710262326294152267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 39 (v := 28380893503761116759115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 37 (v := 30742076745195939365963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 67 (v := 33103259986630761972811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 83 (v := 35464443228065584579659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 187 (v := 37825626469500407186507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 0 (v := 40186809710935229793355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 28 (v := 42547992952370052400203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 182 (v := 44909176193804875007051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 97 (v := 47270359435239697613899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 48 (v := 49631542676674520220747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 80 (v := 75604558332457568896075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 28 (v := 76785149953174980199499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 146 (v := 80326924815327214109771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 16 (v := 85049291298196859323467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 60 (v := 94494024263936149750859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 147 (v := 95674615884653561054283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 70 (v := 99216390746805794964555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 183 (v := 103938757229675440178251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 146 (v := 113383490195414730605643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 18 (v := 118105856678284375819339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 160 (v := 122828223161154021033035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 127 (v := 151162422058371892315211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 84 (v := 153523605299806714922059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 105 (v := 155884788541241537528907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 97 (v := 158245971782676360135755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 191 (v := 160607155024111182742603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 147 (v := 162968338265546005349451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 165 (v := 165329521506980827956299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 180 (v := 167690704748415650563147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 185 (v := 188941353921329054024779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 31 (v := 191302537162763876631627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 168 (v := 193663720404198699238475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 174 (v := 196024903645633521845323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 112 (v := 198386086887068344452171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 107 (v := 200747270128503167059019) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 46694606543245476939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46694606543245476939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46694606543245476939 keys moves eq walked)
end FjordLeaf4x57
namespace FjordLeaf4x58
def keys : List Nat := [48423988800155747403, 9493156954539446174795, 18937889920278736602187, 28382622886018027029579, 37827355851757317456971, 47272088817496607884363, 75606287714714479166539, 85051020680453769593931, 94495753646193060021323, 103940486611932350448715, 113385219577671640876107, 122829952543410931303499, 151164151440628802585675, 160608884406368093013067, 188943083303585964295243, 198387816269325254722635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 118 (v := 48423988800155747403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 91 (v := 9493156954539446174795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 153 (v := 18937889920278736602187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 58 (v := 28382622886018027029579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 17 (v := 37827355851757317456971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 112 (v := 47272088817496607884363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 98 (v := 75606287714714479166539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 24 (v := 85051020680453769593931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 78 (v := 94495753646193060021323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 190 (v := 103940486611932350448715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 163 (v := 113385219577671640876107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 167 (v := 122829952543410931303499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 154 (v := 151164151440628802585675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 17 (v := 160608884406368093013067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 14 (v := 188943083303585964295243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 123 (v := 198387816269325254722635) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1216, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1472, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 48423988800155747403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48423988800155747403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48423988800155747403 keys moves eq walked)
end FjordLeaf4x58
namespace FjordLeaf4x59
def keys : List Nat := [49000449552459170891, 1229592070269870474315, 2410183690987281777739, 9493733415291749598283, 10674325036009160901707, 11854916656726572205131, 18938466381031040025675, 20119058001748451329099, 21299649622465862632523, 28383199346770330453067, 29563790967487741756491, 30744382588205153059915, 37827932312509620880459, 40189115553944443487307, 47272665278248911307851, 49633848519683733914699, 75606864175466782590027, 76787455796184193893451, 85051597141206073017419, 86232188761923484320843, 94496330106945363444811, 95676921727662774748235, 103941063072684653872203, 105121654693402065175627, 113385796038423944299595, 122830529004163234726987, 151164727901381106009163, 153525911142815928616011, 160609460867120396436555, 162970644108555219043403, 188943659764338267718731, 191304843005773090325579, 198388392730077558146123, 200749575971512380752971]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 136 (v := 49000449552459170891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 156 (v := 1229592070269870474315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 184 (v := 2410183690987281777739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 106 (v := 9493733415291749598283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 144 (v := 10674325036009160901707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 59 (v := 11854916656726572205131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 168 (v := 18938466381031040025675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 14 (v := 20119058001748451329099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 18 (v := 21299649622465862632523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 71 (v := 28383199346770330453067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 60 (v := 29563790967487741756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 45 (v := 30744382588205153059915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 32 (v := 37827932312509620880459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 12 (v := 40189115553944443487307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 123 (v := 47272665278248911307851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 55 (v := 49633848519683733914699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 109 (v := 75606864175466782590027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 40 (v := 76787455796184193893451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 29 (v := 85051597141206073017419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 97 (v := 86232188761923484320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 87 (v := 94496330106945363444811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 155 (v := 95676921727662774748235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 1 (v := 103941063072684653872203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 135 (v := 105121654693402065175627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 172 (v := 113385796038423944299595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 170 (v := 122830529004163234726987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 170 (v := 151164727901381106009163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 98 (v := 153525911142815928616011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 29 (v := 160609460867120396436555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 154 (v := 162970644108555219043403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 26 (v := 188943659764338267718731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 35 (v := 191304843005773090325579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 128 (v := 198388392730077558146123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 109 (v := 200749575971512380752971) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 49000449552459170891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49000449552459170891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49000449552459170891 keys moves eq walked)
end FjordLeaf4x59
