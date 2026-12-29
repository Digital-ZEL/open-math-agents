import Batch008
import Batch011
import Batch023
import Batch025
import Batch036
import Batch043
import Batch044
import Batch054
import Batch061
import Batch069
import Batch076
import Batch078
import Batch084
import Batch085
import Batch090
import Batch093
import Batch099
import Batch104
import Batch150
import Batch152
import Batch154
import Batch158
import Batch169
import Batch176
import Batch185
import Batch198
import Batch201
import Batch225
import Batch226
import Batch237
import Batch239
import Batch249
import Batch258
import Batch308
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x21
def keys : List Nat := [35741624243614417995, 2396924865678437024843, 7119291348548082238539, 16564024314287372665931, 18925207555722195272779, 21286390797157017879627, 26008757280026663093323, 56704139418679356982347, 59065322660114179589195, 75593605350157937837131, 77954788591592760443979, 82677155074462405657675, 94483071281636518691915, 96844254523071341298763, 132262003144593680401483, 151151469076072261256267, 226709332801986584675403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 152 (v := 35741624243614417995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 182 (v := 2396924865678437024843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 110 (v := 7119291348548082238539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 96 (v := 16564024314287372665931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 102 (v := 18925207555722195272779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 107 (v := 21286390797157017879627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 41 (v := 26008757280026663093323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 47 (v := 56704139418679356982347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 146 (v := 59065322660114179589195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 37 (v := 75593605350157937837131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 38 (v := 77954788591592760443979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 179 (v := 82677155074462405657675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 119 (v := 94483071281636518691915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 145 (v := 96844254523071341298763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 5 (v := 132262003144593680401483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 7 (v := 151151469076072261256267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 84 (v := 226709332801986584675403) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (128, [(6, 7)]), (160, [(6, 7)]), (192, [(5, 6)]), (320, [(5, 6)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (832, [(5, 6)]), (896, [(6, 7)]), (1088, [(5, 6)]), (1152, [(6, 7)]), (1184, [(6, 7)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1408, [(6, 7)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)])]
theorem walked : RowMask.check 35741624243614417995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 35741624243614417995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 35741624243614417995 keys moves eq walked)
end BirchLeaf0x21
namespace BirchLeaf0x22
def keys : List Nat := [64564661858785592395, 18954030593337366447179, 56732962456294528156747, 132290826182208851575883, 151180292113687432430667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 102 (v := 64564661858785592395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 56 (v := 18954030593337366447179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 148 (v := 56732962456294528156747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 52 (v := 132290826182208851575883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 124 (v := 151180292113687432430667) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(512, [(8, 9)]), (1024, [(9, 10)]), (1280, [(9, 10)]), (1536, [(8, 9)])]
theorem walked : RowMask.check 64564661858785592395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 64564661858785592395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 64564661858785592395 keys moves eq walked)
end BirchLeaf0x22
namespace BirchLeaf0x23
def keys : List Nat := [65717583363392439371, 2426900824798215046219, 4788084066233037653067, 18955183514841973294155, 21316366756276795901003, 23677549997711618507851, 56734115377799135003723, 59095298619233957610571, 61456481860668780217419, 132291979103713458422859, 134653162345148281029707, 137014345586583103636555, 151181445035192039277643, 155903811518061684491339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 105 (v := 65717583363392439371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 46 (v := 2426900824798215046219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 24 (v := 4788084066233037653067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 59 (v := 18955183514841973294155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 42 (v := 21316366756276795901003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 50 (v := 23677549997711618507851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 150 (v := 56734115377799135003723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 163 (v := 59095298619233957610571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 107 (v := 61456481860668780217419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 54 (v := 132291979103713458422859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 108 (v := 134653162345148281029707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 16 (v := 137014345586583103636555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 127 (v := 151181445035192039277643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 153 (v := 155903811518061684491339) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(6, 7)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(6, 7)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(11, 12)]), (640, [(8, 9)]), (672, [(11, 12)]), (704, [(8, 9)]), (736, [(11, 12)]), (864, [(11, 12)]), (896, [(6, 7)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(11, 12)]), (1152, [(9, 10)]), (1184, [(11, 12)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(11, 12)]), (1472, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(11, 12)]), (1664, [(8, 9)]), (1696, [(11, 12)]), (1728, [(8, 9)]), (1920, [(6, 7)]), (2176, [(6, 7)]), (2240, [(5, 6), (11, 12)])]
theorem walked : RowMask.check 65717583363392439371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 65717583363392439371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 65717583363392439371 keys moves eq walked)
end BirchLeaf0x23
namespace BirchLeaf0x24
def keys : List Nat := [68023426372606133323, 2429206667807428740171, 7151573150677073953867, 9512756392111896560715, 11873939633546719167563, 18957489357851186988107, 21318672599286009594955, 26041039082155654808651, 28402222323590477415499, 30763405565025300022347, 56736421220808348697675, 59097604462243171304523, 66181154186547639125067, 132294284946722672116811, 151183750878201252971595, 160628483843940543398987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 109 (v := 68023426372606133323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 48 (v := 2429206667807428740171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 81 (v := 7151573150677073953867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 15 (v := 9512756392111896560715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 97 (v := 11873939633546719167563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 63 (v := 18957489357851186988107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 43 (v := 21318672599286009594955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 87 (v := 26041039082155654808651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 145 (v := 28402222323590477415499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 72 (v := 30763405565025300022347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 153 (v := 56736421220808348697675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 164 (v := 59097604462243171304523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 54 (v := 66181154186547639125067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 57 (v := 132294284946722672116811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 131 (v := 151183750878201252971595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 77 (v := 160628483843940543398987) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (320, [(5, 6)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (832, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1408, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)])]
theorem walked : RowMask.check 68023426372606133323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 68023426372606133323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 68023426372606133323 keys moves eq walked)
end BirchLeaf0x24
