import Batch006
import Batch007
import Batch008
import Batch022
import Batch023
import Batch033
import Batch034
import Batch042
import Batch043
import Batch051
import Batch052
import Batch060
import Batch065
import Batch075
import Batch076
import Batch084
import Batch089
import Batch093
import Batch098
import Batch103
import Batch115
import Batch123
import Batch129
import Batch134
import Batch198
import Batch201
import Batch203
import Batch205
import Batch214
import Batch217
import Batch219
import Batch220
import Batch236
import Batch248
import Batch267
import Batch268
import Batch273
import Batch318
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf4x21
def keys : List Nat := [17299048277844624459, 2378482289712667231307, 4739665531147489838155, 7100848772582312445003, 37796230911235006334027, 40157414152669828940875, 42518597394104651547723, 44879780635539474154571, 113354094637149329753163, 115715277878584152360011, 118076461120018974966859, 120437644361453797573707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 93 (v := 17299048277844624459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 129 (v := 2378482289712667231307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 25 (v := 4739665531147489838155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 144 (v := 7100848772582312445003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 18 (v := 37796230911235006334027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 126 (v := 40157414152669828940875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 94 (v := 42518597394104651547723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 29 (v := 44879780635539474154571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 59 (v := 113354094637149329753163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 40 (v := 115715277878584152360011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 80 (v := 118076461120018974966859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 120 (v := 120437644361453797573707) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (9, 11), (11, 12)]), (160, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (9, 11), (11, 12)]), (192, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (224, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (256, [(3, 4), (7, 8), (9, 10)]), (288, [(3, 4), (7, 8), (9, 10)]), (320, [(3, 4), (7, 8), (9, 10)]), (352, [(3, 4), (7, 8), (9, 10)]), (384, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (9, 11), (11, 12)]), (416, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (9, 11), (11, 12)]), (448, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (480, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (640, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (9, 11), (11, 12)]), (672, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (9, 11), (11, 12)]), (704, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (736, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1056, [(3, 4), (7, 8), (9, 10)]), (1088, [(3, 4), (7, 8), (9, 10)]), (1120, [(3, 4), (7, 8), (9, 10)]), (1280, [(3, 4), (7, 8), (9, 10)]), (1312, [(3, 4), (7, 8), (9, 10)]), (1344, [(3, 4), (7, 8), (9, 10)]), (1376, [(3, 4), (7, 8), (9, 10)]), (2048, [(0, 11), (1, 6), (2, 7), (3, 5), (4, 8), (5, 12), (7, 11), (8, 11), (9, 12), (10, 11), (11, 12)]), (2560, [(0, 11), (1, 6), (2, 7), (3, 5), (4, 8), (5, 12), (7, 11), (8, 11), (9, 12), (10, 11), (11, 12)]), (3072, [(3, 4), (7, 8), (9, 10)]), (3584, [(0, 11), (1, 6), (2, 7), (3, 5), (4, 8), (5, 12), (7, 11), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 17299048277844624459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17299048277844624459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17299048277844624459 keys moves eq walked)
end BirchLeaf4x21
namespace BirchLeaf4x22
def keys : List Nat := [23063655800878859339, 9467796621540169286731, 18912529587279459714123, 94470393313193783133259, 151138791107629525697611, 170028257039108106552395, 245586120765022429971531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 159 (v := 23063655800878859339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 145 (v := 9467796621540169286731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 138 (v := 18912529587279459714123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 29 (v := 94470393313193783133259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 28 (v := 151138791107629525697611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 188 (v := 170028257039108106552395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 131 (v := 245586120765022429971531) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (640, [(0, 7), (1, 3), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1536, [(1, 2), (7, 9), (8, 10)]), (3072, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 23063655800878859339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23063655800878859339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23063655800878859339 keys moves eq walked)
end BirchLeaf4x22
namespace BirchLeaf4x23
def keys : List Nat := [24216577305485706315, 2385399818740308313163, 4746583060175130920011, 9468949543044776133707, 11830132784479598740555, 14191316025914421347403, 18913682508784066561099, 21274865750218889167947, 23636048991653711774795, 28358415474523356988491, 94471546234698389980235, 96832729476133212587083, 99193912717568035193931, 151139944029134132544587, 155862310512003777758283, 170029409960612713399371, 174751776443482358613067, 245587273686527036818507, 250309640169396682032203]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 11 (v := 24216577305485706315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 106 (v := 2385399818740308313163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 14 (v := 4746583060175130920011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 175 (v := 9468949543044776133707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 77 (v := 11830132784479598740555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 110 (v := 14191316025914421347403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 181 (v := 18913682508784066561099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 54 (v := 21274865750218889167947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 35 (v := 23636048991653711774795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 1 (v := 28358415474523356988491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 53 (v := 94471546234698389980235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 134 (v := 96832729476133212587083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 164 (v := 99193912717568035193931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 70 (v := 151139944029134132544587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 166 (v := 155862310512003777758283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 37 (v := 170029409960612713399371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 93 (v := 174751776443482358613067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 149 (v := 245587273686527036818507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 16 (v := 250309640169396682032203) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (2, 3), (3, 12), (4, 10), (5, 11), (6, 7), (9, 12)]), (480, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (576, [(1, 2), (7, 9), (8, 10)]), (608, [(11, 12)]), (640, [(0, 7), (1, 3), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (672, [(0, 7), (1, 3), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (704, [(0, 7), (1, 3), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1056, [(1, 2), (7, 9), (8, 10)]), (1088, [(1, 2), (7, 9), (8, 10)]), (1120, [(11, 12)]), (1376, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(11, 12)]), (3072, [(1, 2), (7, 9), (8, 10)]), (3136, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 24216577305485706315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24216577305485706315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24216577305485706315 keys moves eq walked)
end BirchLeaf4x23
namespace BirchLeaf4x24
def keys : List Nat := [25369498810092553291, 4747735981679737766987, 9470102464549382980683, 18914835430288673408075, 23637201913158318621771, 28359568396027963835467, 94472699156202996827211, 99195065639072642040907, 151141096950638739391563, 170030562882117320246347, 245588426608031643665483]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 36 (v := 25369498810092553291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 37 (v := 4747735981679737766987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 191 (v := 9470102464549382980683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 14 (v := 18914835430288673408075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 55 (v := 23637201913158318621771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 17 (v := 28359568396027963835467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 66 (v := 94472699156202996827211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 174 (v := 99195065639072642040907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 91 (v := 151141096950638739391563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 58 (v := 170030562882117320246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 159 (v := 245588426608031643665483) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (448, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (576, [(1, 2), (7, 9), (8, 10)]), (640, [(0, 7), (1, 3), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (704, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1088, [(1, 2), (7, 9), (8, 10)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (3072, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 25369498810092553291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25369498810092553291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25369498810092553291 keys moves eq walked)
end BirchLeaf4x24
namespace BirchLeaf4x25
def keys : List Nat := [26522420314699400267, 2387705661749522007115, 4748888903184344613963, 7110072144619167220811, 9471255386053989827659, 11832438627488812434507, 18915988351793280255051, 21277171593228102861899, 23638354834662925468747, 25999538076097748075595, 28360721317532570682443, 30721904558967393289291, 94473852077707603674187, 96835035319142426281035, 99196218560577248887883, 101557401802012071494731, 151142249872143346238539, 170031715803621927093323, 245589579529536250512459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 53 (v := 26522420314699400267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 130 (v := 2387705661749522007115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 47 (v := 4748888903184344613963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 81 (v := 7110072144619167220811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 6 (v := 9471255386053989827659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 92 (v := 11832438627488812434507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 31 (v := 18915988351793280255051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 75 (v := 21277171593228102861899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 62 (v := 23638354834662925468747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 30 (v := 25999538076097748075595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 23 (v := 28360721317532570682443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 145 (v := 30721904558967393289291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 78 (v := 94473852077707603674187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 138 (v := 96835035319142426281035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 181 (v := 99196218560577248887883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 80 (v := 101557401802012071494731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 105 (v := 151142249872143346238539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 72 (v := 170031715803621927093323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 168 (v := 245589579529536250512459) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (224, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (448, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (480, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (576, [(1, 2), (7, 9), (8, 10)]), (608, [(1, 2), (7, 9), (8, 10)]), (640, [(0, 7), (1, 3), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (672, [(0, 7), (1, 3), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (704, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (736, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1056, [(1, 2), (7, 9), (8, 10)]), (1088, [(1, 2), (7, 9), (8, 10)]), (1120, [(1, 2), (7, 9), (8, 10)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)]), (3072, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 26522420314699400267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 26522420314699400267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 26522420314699400267 keys moves eq walked)
end BirchLeaf4x25
