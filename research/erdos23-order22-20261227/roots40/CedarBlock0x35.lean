import Batch011
import Batch013
import Batch018
import Batch025
import Batch028
import Batch036
import Batch044
import Batch053
import Batch054
import Batch056
import Batch061
import Batch062
import Batch078
import Batch081
import Batch085
import Batch086
import Batch099
import Batch101
import Batch104
import Batch105
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch252
import Batch269
import Batch271
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf0x32
def keys : List Nat := [57656369135777416267, 9502389334875067843659, 18947122300614358271051, 28391855266353648698443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 61 (v := 57656369135777416267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 169 (v := 9502389334875067843659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 19 (v := 18947122300614358271051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 124 (v := 28391855266353648698443) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := [(512, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 10), (10, 12)]), (640, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 10), (10, 12)]), (1024, [(9, 10)]), (1152, [(9, 10)]), (1536, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (2048, [(0, 6), (5, 11)]), (2176, [(0, 6), (5, 11)]), (2304, [(0, 6), (5, 11)]), (2432, [(0, 6), (5, 11)])]
theorem walked : RowMask.check 57656369135777416267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57656369135777416267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57656369135777416267 keys moves eq walked)
end CedarLeaf0x32
namespace CedarLeaf0x33
def keys : List Nat := [59962212144991110219, 9504695177884281537611, 18949428143623571965003, 151175689663973637948491, 170065155595452218803275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 86 (v := 59962212144991110219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 191 (v := 9504695177884281537611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 41 (v := 18949428143623571965003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 111 (v := 151175689663973637948491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 109 (v := 170065155595452218803275) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (512, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 10), (10, 12)]), (640, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 12), (10, 11), (11, 12)]), (1024, [(9, 10)]), (1152, [(9, 10)]), (1536, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)])]
theorem walked : RowMask.check 59962212144991110219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59962212144991110219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59962212144991110219 keys moves eq walked)
end CedarLeaf0x33
namespace CedarLeaf0x34
def keys : List Nat := [60250442521142821963, 650546252879848473675, 1240842063238554125387, 2421433683955965428811, 3602025304673376732235, 4782616925390788035659, 7143800166825610642507, 9504983408260433249355, 10095279218619138901067, 10685575028977844552779, 11866166649695255856203, 13046758270412667159627, 18949716373999723676747, 20130307994717134980171, 21310899615434546283595, 22491491236151957587019, 28394449339739014104139, 29575040960456425407563, 30755632581173836710987, 31936224201891248014411, 151175977894349789660235, 152356569515067200963659, 153537161135784612267083, 154717752756502023570507, 155898344377219434873931, 158259527618654257480779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 91 (v := 60250442521142821963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 21 (v := 650546252879848473675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 0 (v := 1240842063238554125387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 41 (v := 2421433683955965428811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 116 (v := 3602025304673376732235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 15 (v := 4782616925390788035659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 77 (v := 7143800166825610642507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 4 (v := 9504983408260433249355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 93 (v := 10095279218619138901067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 167 (v := 10685575028977844552779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 92 (v := 11866166649695255856203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 175 (v := 13046758270412667159627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 45 (v := 18949716373999723676747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 30 (v := 20130307994717134980171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 38 (v := 21310899615434546283595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 53 (v := 22491491236151957587019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 134 (v := 28394449339739014104139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 80 (v := 29575040960456425407563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 70 (v := 30755632581173836710987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 48 (v := 31936224201891248014411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 114 (v := 151175977894349789660235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 92 (v := 152356569515067200963659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 125 (v := 153537161135784612267083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 113 (v := 154717752756502023570507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 150 (v := 155898344377219434873931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 118 (v := 158259527618654257480779) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (512, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 10), (10, 12)]), (520, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 10), (10, 12)]), (528, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 10), (10, 12)]), (536, [(11, 12)]), (576, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 10), (10, 12)]), (640, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 12), (10, 11), (11, 12)]), (648, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 12), (10, 11), (11, 12)]), (656, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 12), (10, 11), (11, 12)]), (664, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1040, [(9, 10)]), (1048, [(11, 12)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1160, [(9, 10)]), (1168, [(9, 10)]), (1176, [(11, 12)]), (1216, [(9, 10)]), (1536, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1544, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1552, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1560, [(11, 12)]), (1600, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1672, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1680, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2304, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2320, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2336, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2352, [(0, 8), (1, 9), (2, 10), (4, 12), (5, 9), (6, 11), (7, 10), (8, 9), (10, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 60250442521142821963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 60250442521142821963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 60250442521142821963 keys moves eq walked)
end CedarLeaf0x34
namespace CedarLeaf0x35
def keys : List Nat := [60538672897294533707, 1241130293614705837131, 2421721914332117140555, 4782905155766939747403, 7144088397201762354251, 9505271638636584961099, 10685863259353996264523, 11866454880071407567947, 18950004604375875388491, 20130596225093286691915, 21311187845810697995339, 28394737570115165815883, 30755920811549988422731, 151176266124725941371979, 153537449366160763978827, 155898632607595586585675, 158259815849030409192523, 170065732056204522226763, 172426915297639344833611]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 92 (v := 60538672897294533707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 1 (v := 1241130293614705837131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 42 (v := 2421721914332117140555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 16 (v := 4782905155766939747403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 78 (v := 7144088397201762354251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 5 (v := 9505271638636584961099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 168 (v := 10685863259353996264523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 93 (v := 11866454880071407567947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 46 (v := 18950004604375875388491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 31 (v := 20130596225093286691915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 39 (v := 21311187845810697995339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 135 (v := 28394737570115165815883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 71 (v := 30755920811549988422731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 115 (v := 151176266124725941371979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 126 (v := 153537449366160763978827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 151 (v := 155898632607595586585675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 119 (v := 158259815849030409192523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 112 (v := 170065732056204522226763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 124 (v := 172426915297639344833611) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (512, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 10), (10, 12)]), (528, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 10), (10, 12)]), (576, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 10), (10, 12)]), (640, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 12), (10, 11), (11, 12)]), (656, [(0, 9), (1, 2), (2, 5), (3, 11), (4, 8), (5, 12), (6, 10), (7, 9), (8, 9), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(9, 10)]), (1216, [(9, 10)]), (1536, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1552, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1600, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1664, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1680, [(0, 9), (1, 2), (2, 5), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (8, 12), (9, 12), (10, 11)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 60538672897294533707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 60538672897294533707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 60538672897294533707 keys moves eq walked)
end CedarLeaf0x35
