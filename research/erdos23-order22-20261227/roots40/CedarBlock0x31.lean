import Batch007
import Batch011
import Batch013
import Batch016
import Batch017
import Batch023
import Batch025
import Batch028
import Batch034
import Batch035
import Batch043
import Batch044
import Batch051
import Batch053
import Batch056
import Batch060
import Batch061
import Batch062
import Batch075
import Batch078
import Batch080
import Batch081
import Batch084
import Batch085
import Batch086
import Batch097
import Batch099
import Batch101
import Batch103
import Batch104
import Batch105
import Batch116
import Batch118
import Batch120
import Batch121
import Batch130
import Batch131
import Batch139
import Batch140
import Batch141
import Batch168
import Batch173
import Batch181
import Batch189
import Batch191
import Batch214
import Batch216
import Batch236
import Batch239
import Batch241
import Batch243
import Batch244
import Batch245
import Batch248
import Batch249
import Batch252
import Batch258
import Batch259
import Batch260
import Batch261
import Batch268
import Batch269
import Batch271
import Batch278
import Batch279
import Batch307
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf0x28
def keys : List Nat := [23645184749875430475, 1204236805467286733899, 2384828426184698037323, 4746011667619520644171, 7107194909054343251019, 9468378150489165857867, 10648969771206577161291, 11829561391923988464715, 18913111116228456285259, 20093702736945867588683, 21274294357663278892107, 28357844081967746712651, 30719027323402569319499, 37802577047707037140043, 38983168668424448443467, 42524943530576682353739, 47247310013446327567435, 48427901634163738870859, 75581508910664198849611, 76762100531381610153035, 80303875393533844063307, 85026241876403489277003, 86206833497120900580427, 113360440773621360559179, 114541032394338771862603, 151139372636578522268747, 153500555878013344875595, 155861739119448167482443, 158222922360882990089291, 170028838568057103123531, 172390021809491925730379, 226697236362492845687883, 231419602845362490901579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 191 (v := 23645184749875430475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 166 (v := 1204236805467286733899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 94 (v := 2384828426184698037323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 5 (v := 4746011667619520644171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 69 (v := 7107194909054343251019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 165 (v := 9468378150489165857867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 68 (v := 10648969771206577161291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 67 (v := 11829561391923988464715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 170 (v := 18913111116228456285259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 107 (v := 20093702736945867588683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 44 (v := 21274294357663278892107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 183 (v := 28357844081967746712651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 134 (v := 30719027323402569319499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 45 (v := 37802577047707037140043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 168 (v := 38983168668424448443467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 29 (v := 42524943530576682353739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 104 (v := 47247310013446327567435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 118 (v := 48427901634163738870859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 103 (v := 75581508910664198849611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 121 (v := 76762100531381610153035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 115 (v := 80303875393533844063307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 28 (v := 85026241876403489277003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 56 (v := 86206833497120900580427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 144 (v := 113360440773621360559179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 147 (v := 114541032394338771862603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 60 (v := 151139372636578522268747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 156 (v := 153500555878013344875595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 158 (v := 155861739119448167482443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 40 (v := 158222922360882990089291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 27 (v := 170028838568057103123531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 64 (v := 172390021809491925730379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 162 (v := 226697236362492845687883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 92 (v := 231419602845362490901579) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 10), (10, 11), (11, 12)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 12), (4, 8), (5, 11), (6, 10), (7, 9), (8, 9), (9, 11), (10, 12)]), (1680, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 23645184749875430475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23645184749875430475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23645184749875430475 keys moves eq walked)
end CedarLeaf0x28
namespace CedarLeaf0x29
def keys : List Nat := [55350526126563722315, 37834282389083725431883, 151171077977955210560587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 17 (v := 55350526126563722315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 87 (v := 37834282389083725431883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 45 (v := 151171077977955210560587) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := [(1024, [(9, 10)]), (1536, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)])]
theorem walked : RowMask.check 55350526126563722315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55350526126563722315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55350526126563722315 keys moves eq walked)
end CedarLeaf0x29
namespace CedarLeaf0x30
def keys : List Nat := [55638756502715434059, 645934566861421085771, 1236230377220126737483, 2416821997937538040907, 3597413618654949344331, 4778005239372360647755, 7139188480807183254603, 9500371722242005861451, 10680963342959417164875, 11861554963676828468299, 13042146584394239771723, 18945104687981296288843, 20125696308698707592267, 21306287929416118895691, 22486879550133530199115, 28389837653720586716235, 29570429274437998019659, 30751020895155409323083, 31931612515872820626507, 37834570619459877143627, 39015162240177288447051, 42556937102329522357323, 47279303585199167571019, 48459895205916578874443, 151171366208331362272331, 152351957829048773575755, 153532549449766184879179, 154713141070483596182603, 155893732691201007486027, 158254915932635830092875, 160616099174070652699723, 161796690794788064003147, 162977282415505475306571, 164157874036222886609995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 33 (v := 55638756502715434059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 16 (v := 645934566861421085771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 179 (v := 1236230377220126737483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 23 (v := 2416821997937538040907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 111 (v := 3597413618654949344331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 172 (v := 4778005239372360647755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 65 (v := 7139188480807183254603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 149 (v := 9500371722242005861451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 161 (v := 10680963342959417164875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 85 (v := 11861554963676828468299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 170 (v := 13042146584394239771723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 0 (v := 18945104687981296288843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 26 (v := 20125696308698707592267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 30 (v := 21306287929416118895691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 50 (v := 22486879550133530199115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 108 (v := 28389837653720586716235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 76 (v := 29570429274437998019659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 65 (v := 30751020895155409323083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 44 (v := 31931612515872820626507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 99 (v := 37834570619459877143627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 29 (v := 39015162240177288447051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 78 (v := 42556937102329522357323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 160 (v := 47279303585199167571019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 138 (v := 48459895205916578874443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 61 (v := 151171366208331362272331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 89 (v := 152351957829048773575755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 116 (v := 153532549449766184879179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 111 (v := 154713141070483596182603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 140 (v := 155893732691201007486027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 111 (v := 158254915932635830092875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 44 (v := 160616099174070652699723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 21 (v := 161796690794788064003147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 162 (v := 162977282415505475306571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 37 (v := 164157874036222886609995) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (520, [(0, 9), (1, 8), (2, 11), (3, 11), (4, 5), (5, 12), (6, 10), (7, 11), (8, 9), (10, 12), (11, 12)]), (536, [(11, 12)]), (648, [(11, 12)]), (664, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1040, [(9, 10)]), (1048, [(11, 12)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1160, [(11, 12)]), (1168, [(9, 10)]), (1176, [(11, 12)]), (1216, [(9, 10)]), (1536, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1544, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1552, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1560, [(11, 12)]), (1600, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1672, [(11, 12)]), (1680, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1688, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2304, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2320, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2336, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2352, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2432, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2448, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2464, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2480, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 55638756502715434059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55638756502715434059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55638756502715434059 keys moves eq walked)
end CedarLeaf0x30
namespace CedarLeaf0x31
def keys : List Nat := [55926986878867145803, 1236518607596278449227, 2417110228313689752651, 4778293469748512359499, 7139476711183334966347, 9500659952618157573195, 11861843194052980180043, 18945392918357448000587, 21306576159792270607435, 28390125884096738427979, 30751309125531561034827, 37834858849836028855371, 39015450470553440158795, 42557225332705674069067, 47279591815575319282763, 151171654438707513984075, 153532837680142336590923, 155894020921577159197771, 158255204163011981804619, 160616387404446804411467, 162977570645881627018315, 170061120370186094838859, 172422303611620917445707, 179505853335925385266251, 181867036577360207873099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 38 (v := 55926986878867145803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 184 (v := 1236518607596278449227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 28 (v := 2417110228313689752651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 177 (v := 4778293469748512359499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 70 (v := 7139476711183334966347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 150 (v := 9500659952618157573195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 86 (v := 11861843194052980180043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 4 (v := 18945392918357448000587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 33 (v := 21306576159792270607435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 109 (v := 28390125884096738427979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 66 (v := 30751309125531561034827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 102 (v := 37834858849836028855371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 31 (v := 39015450470553440158795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 81 (v := 42557225332705674069067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 161 (v := 47279591815575319282763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 66 (v := 151171654438707513984075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 121 (v := 153532837680142336590923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 145 (v := 155894020921577159197771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 116 (v := 158255204163011981804619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 45 (v := 160616387404446804411467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 163 (v := 162977570645881627018315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 75 (v := 170061120370186094838859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 121 (v := 172422303611620917445707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 0 (v := 179505853335925385266251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 57 (v := 181867036577360207873099) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (656, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(11, 12)]), (1216, [(9, 10)]), (1536, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1552, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1600, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1680, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 55926986878867145803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55926986878867145803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55926986878867145803 keys moves eq walked)
end CedarLeaf0x31
