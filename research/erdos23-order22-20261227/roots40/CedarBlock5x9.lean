import Batch002
import Batch003
import Batch012
import Batch014
import Batch020
import Batch025
import Batch026
import Batch031
import Batch041
import Batch044
import Batch045
import Batch048
import Batch055
import Batch058
import Batch061
import Batch064
import Batch068
import Batch072
import Batch082
import Batch087
import Batch095
import Batch100
import Batch102
import Batch104
import Batch108
import Batch111
import Batch112
import Batch119
import Batch122
import Batch125
import Batch127
import Batch133
import Batch136
import Batch137
import Batch142
import Batch147
import Batch148
import Batch156
import Batch158
import Batch161
import Batch212
import Batch216
import Batch217
import Batch220
import Batch221
import Batch223
import Batch224
import Batch226
import Batch227
import Batch231
import Batch232
import Batch240
import Batch247
import Batch255
import Batch258
import Batch265
import Batch266
import Batch272
import Batch276
import Batch278
import Batch282
import Batch283
import Batch290
import Batch294
import Batch298
import Batch300
import Batch323
import Batch326
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x7
def keys : List Nat := [3747770461774185547, 594043580820479837259, 1184339391179185488971, 2364931011896596792395, 2955226822255302444107, 3545522632614008095819, 7087297494766242006091, 7677593305124947657803, 8267889115483653309515, 9448480736201064612939, 10629072356918475916363, 11809663977635887219787, 12990255598353298523211, 16532030460505532433483, 28337946667679645467723, 29518538288397056771147, 30699129909114468074571, 31879721529831879377995, 35421496391984113288267, 37782679633418935895115, 38372975443777641546827, 40143862874853758501963, 40734158685212464153675, 44866229357723403715659, 47227412599158226322507, 49588595840593048929355, 54310962323462694143051, 66116878530636807177291, 68478061772071629784139, 73200428254941274997835, 113340543359333259314251, 113930839169691964965963, 115701726600768081921099, 116292022411126787572811, 120424093083637727134795, 122785276325072549741643, 125146459566507372348491, 129868826049377017562187, 141674742256551130596427, 144035925497985953203275, 151119475222290421023819, 152300066843007832327243, 160564208188029711451211, 161744799808747122754635, 179453674119508292305995, 180634265740225703609419, 188898407085247582733387, 198343140050986873160779, 217232605982465454015563, 264456270811161906152523, 273901003776901196579915, 292790469708379777434699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 118 (v := 3747770461774185547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 53 (v := 594043580820479837259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 101 (v := 1184339391179185488971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 37 (v := 2364931011896596792395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 121 (v := 2955226822255302444107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 146 (v := 3545522632614008095819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 51 (v := 7087297494766242006091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 127 (v := 7677593305124947657803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 58 (v := 8267889115483653309515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 68 (v := 9448480736201064612939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 26 (v := 10629072356918475916363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 38 (v := 11809663977635887219787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 182 (v := 12990255598353298523211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 88 (v := 16532030460505532433483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 94 (v := 28337946667679645467723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 69 (v := 29518538288397056771147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 65 (v := 30699129909114468074571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 133 (v := 31879721529831879377995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 147 (v := 35421496391984113288267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 134 (v := 37782679633418935895115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 18 (v := 38372975443777641546827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 23 (v := 40143862874853758501963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 60 (v := 40734158685212464153675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 55 (v := 44866229357723403715659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 169 (v := 47227412599158226322507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 92 (v := 49588595840593048929355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 29 (v := 54310962323462694143051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 80 (v := 66116878530636807177291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 186 (v := 68478061772071629784139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 140 (v := 73200428254941274997835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 9 (v := 113340543359333259314251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 78 (v := 113930839169691964965963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 182 (v := 115701726600768081921099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 80 (v := 116292022411126787572811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 103 (v := 120424093083637727134795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 49 (v := 122785276325072549741643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 56 (v := 125146459566507372348491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 81 (v := 129868826049377017562187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 134 (v := 141674742256551130596427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 130 (v := 144035925497985953203275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 44 (v := 151119475222290421023819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 92 (v := 152300066843007832327243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 28 (v := 160564208188029711451211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 137 (v := 161744799808747122754635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 118 (v := 179453674119508292305995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 55 (v := 180634265740225703609419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 127 (v := 188898407085247582733387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 66 (v := 198343140050986873160779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 134 (v := 217232605982465454015563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 22 (v := 264456270811161906152523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 138 (v := 273901003776901196579915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 38 (v := 292790469708379777434699) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 9), (8, 10), (11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6)]), (464, [(5, 6)]), (496, [(3, 4), (7, 9), (8, 10), (11, 12)]), (576, [(5, 6)]), (584, [(5, 6)]), (616, [(11, 12)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1056, [(9, 10)]), (1064, [(9, 10)]), (1088, [(9, 10)]), (1096, [(9, 10)]), (1120, [(9, 10)]), (1128, [(11, 12)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1600, [(5, 6)]), (1608, [(5, 6)]), (1640, [(11, 12)]), (1728, [(5, 6)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (1984, [(5, 6)]), (2016, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 10), (8, 12), (9, 12), (10, 12), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2816, [(7, 8)]), (3072, [(9, 10)]), (3200, [(9, 10)]), (3328, [(9, 10)]), (3456, [(9, 10)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3747770461774185547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3747770461774185547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3747770461774185547 keys moves eq walked)
end CedarLeaf5x7
namespace CedarLeaf5x8
def keys : List Nat := [4612461590229320779, 9449345427329519748171, 18894078393068810175563, 37783544324547391030347, 151120339913418876159051, 170009805844897457013835, 188899271776376037868619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 170 (v := 4612461590229320779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 114 (v := 9449345427329519748171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 62 (v := 18894078393068810175563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 177 (v := 37783544324547391030347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 94 (v := 151120339913418876159051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 181 (v := 170009805844897457013835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 165 (v := 188899271776376037868619) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1024, [(9, 10)]), (1152, [(11, 12)]), (1280, [(9, 10)]), (1408, [(11, 12)]), (1536, [(3, 4), (7, 9), (8, 10), (11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)]), (2816, [(7, 8), (11, 12)]), (3072, [(9, 10)]), (3328, [(9, 10)]), (3584, [(3, 4), (7, 9), (8, 10), (11, 12)]), (3840, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 4612461590229320779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4612461590229320779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4612461590229320779 keys moves eq walked)
end CedarLeaf5x8
namespace CedarLeaf5x9
def keys : List Nat := [5765383094836167755, 2366948624529658774603, 4728131865964481381451, 9450498348834126595147, 11811681590268949201995, 14172864831703771808843, 18895231314573417022539, 21256414556008239629387, 23617597797443062236235, 28339964280312707449931, 37784697246051997877323, 40145880487486820484171, 42507063728921643091019, 47229430211791288304715, 56674163177530578732107, 66118896143269869159499, 113342560971966321296459, 122787293937705611723851, 132232026903444902151243, 141676759869184192578635, 151121492834923483006027, 155843859317793128219723, 170010958766402063860811, 174733325249271709074507, 188900424697880644715595, 193622791180750289929291, 207789890629359225570379, 264458288423794968134731, 283347754355273548989515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 80 (v := 5765383094836167755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 129 (v := 2366948624529658774603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 56 (v := 4728131865964481381451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 179 (v := 9450498348834126595147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 109 (v := 11811681590268949201995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 53 (v := 14172864831703771808843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 160 (v := 18895231314573417022539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 102 (v := 21256414556008239629387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 138 (v := 23617597797443062236235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 165 (v := 28339964280312707449931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 78 (v := 37784697246051997877323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 79 (v := 40145880487486820484171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 172 (v := 42507063728921643091019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 44 (v := 47229430211791288304715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 133 (v := 56674163177530578732107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 106 (v := 66118896143269869159499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 95 (v := 113342560971966321296459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 83 (v := 122787293937705611723851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 132 (v := 132232026903444902151243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 146 (v := 141676759869184192578635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 2 (v := 151121492834923483006027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 37 (v := 155843859317793128219723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 86 (v := 170010958766402063860811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 177 (v := 174733325249271709074507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 64 (v := 188900424697880644715595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 114 (v := 193622791180750289929291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 38 (v := 207789890629359225570379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 95 (v := 264458288423794968134731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 80 (v := 283347754355273548989515) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (800, [(7, 8), (11, 12)]), (832, [(5, 6), (7, 8), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(11, 12)]), (1152, [(9, 10)]), (1184, [(11, 12)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(11, 12)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1568, [(3, 4), (7, 9), (8, 10), (11, 12)]), (1600, [(3, 4), (5, 6), (7, 9), (8, 10), (11, 12)]), (1632, [(11, 12)]), (1696, [(11, 12)]), (1728, [(5, 6), (11, 12)]), (1760, [(11, 12)]), (1824, [(7, 8), (11, 12)]), (1856, [(5, 6), (7, 8), (11, 12)]), (1888, [(11, 12)]), (1952, [(11, 12)]), (1984, [(5, 6), (11, 12)]), (2016, [(11, 12)]), (2880, [(5, 6), (7, 8), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3328, [(9, 10)]), (3392, [(9, 10)]), (3648, [(3, 4), (5, 6), (7, 9), (8, 10), (11, 12)]), (3904, [(5, 6), (7, 8), (11, 12)])]
theorem walked : RowMask.check 5765383094836167755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5765383094836167755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5765383094836167755 keys moves eq walked)
end CedarLeaf5x9
