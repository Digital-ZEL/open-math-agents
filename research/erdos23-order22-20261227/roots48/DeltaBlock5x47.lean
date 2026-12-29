import Batch010
import Batch011
import Batch025
import Batch035
import Batch053
import Batch061
import Batch066
import Batch099
import Batch104
import Batch107
import Batch118
import Batch125
import Batch131
import Batch170
import Batch171
import Batch176
import Batch182
import Batch190
import Batch192
import Batch194
import Batch208
import Batch209
import Batch210
import Batch215
import Batch216
import Batch217
import Batch220
import Batch238
import Batch239
import Batch249
import Batch258
import Batch262
import Batch287
import Batch291
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x41
def keys : List Nat := [50729418666801562699, 37829661281623963272267, 75608593144581124981835, 113387525007538286691403, 151166456870495448400971, 188945388733452610110539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 154 (v := 50729418666801562699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 46 (v := 37829661281623963272267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 121 (v := 75608593144581124981835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 183 (v := 113387525007538286691403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 185 (v := 151166456870495448400971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 38 (v := 188945388733452610110539) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (256, [(7, 8)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1280, [(7, 8)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)])]
theorem walked : RowMask.check 50729418666801562699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50729418666801562699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50729418666801562699 keys moves eq walked)
end DeltaLeaf5x41
namespace DeltaLeaf5x42
def keys : List Nat := [51882340171408409675, 2413065581606231016523, 4774248823041053623371, 37830814203128570119243, 40191997444563392726091, 42553180685998215332939, 75609746066085731828811, 77970929307520554435659, 80332112548955377042507, 113388677929042893538379, 115749861170477716145227, 118111044411912538752075, 151167609792000055247947, 155889976274869700461643, 188946541654957216957515, 193668908137826862171211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 172 (v := 51882340171408409675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 14 (v := 2413065581606231016523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 157 (v := 4774248823041053623371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 63 (v := 37830814203128570119243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 25 (v := 40191997444563392726091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 65 (v := 42553180685998215332939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 139 (v := 75609746066085731828811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 151 (v := 77970929307520554435659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 174 (v := 80332112548955377042507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 3 (v := 113388677929042893538379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 73 (v := 115749861170477716145227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 37 (v := 118111044411912538752075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 11 (v := 151167609792000055247947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 132 (v := 155889976274869700461643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 55 (v := 188946541654957216957515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 187 (v := 193668908137826862171211) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (160, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1184, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(11, 12)]), (1632, [(11, 12)])]
theorem walked : RowMask.check 51882340171408409675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51882340171408409675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51882340171408409675 keys moves eq walked)
end DeltaLeaf5x42
namespace DeltaLeaf5x43
def keys : List Nat := [53035261676015256651, 37831967124633176966219, 75610898987590338675787, 113389830850547500385355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 177 (v := 53035261676015256651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 67 (v := 37831967124633176966219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 144 (v := 75610898987590338675787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 6 (v := 113389830850547500385355) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (256, [(7, 8)]), (320, [(7, 8)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2048, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 10), (5, 12), (8, 11), (9, 11), (11, 12)]), (2560, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 10), (5, 12), (8, 11), (9, 11), (11, 12)])]
theorem walked : RowMask.check 53035261676015256651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 53035261676015256651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 53035261676015256651 keys moves eq walked)
end DeltaLeaf5x43
namespace DeltaLeaf5x44
def keys : List Nat := [55341104685228950603, 75613204830599552369739, 151171068556513875788875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 189 (v := 55341104685228950603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 156 (v := 75613204830599552369739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 25 (v := 151171068556513875788875) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55341104685228950603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55341104685228950603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55341104685228950603 keys moves eq walked)
end DeltaLeaf5x44
namespace DeltaLeaf5x45
def keys : List Nat := [56494026189835797579, 2417677267624658404427, 4778860509059481011275, 9501226991929126224971, 14223593474798771438667, 28390692923407707079755, 33113059406277352293451, 75614357752104159216715, 77975540993538981823563, 80336724234973804430411, 85059090717843449644107, 89781457200713094857803, 103948556649322030498891, 108670923132191675712587, 151172221478018482635851, 155894587960888127849547, 160616954443757773063243, 165339320926627418276939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 40 (v := 56494026189835797579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 30 (v := 2417677267624658404427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 178 (v := 4778860509059481011275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 152 (v := 9501226991929126224971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 81 (v := 14223593474798771438667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 111 (v := 28390692923407707079755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 83 (v := 33113059406277352293451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 179 (v := 75614357752104159216715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 158 (v := 77975540993538981823563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 190 (v := 80336724234973804430411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 60 (v := 85059090717843449644107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 69 (v := 89781457200713094857803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 29 (v := 103948556649322030498891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 110 (v := 108670923132191675712587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 68 (v := 151172221478018482635851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 146 (v := 155894587960888127849547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 47 (v := 160616954443757773063243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 180 (v := 165339320926627418276939) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(11, 12)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1504, [(11, 12)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2432, [(0, 9), (1, 7), (2, 8), (3, 11), (4, 11), (5, 11), (6, 12), (9, 10)]), (2496, [(0, 9), (1, 7), (2, 8), (3, 11), (4, 11), (5, 11), (6, 12), (9, 10)])]
theorem walked : RowMask.check 56494026189835797579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 56494026189835797579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 56494026189835797579 keys moves eq walked)
end DeltaLeaf5x45
namespace DeltaLeaf5x46
def keys : List Nat := [57646947694442644555, 4780013430564087858251, 9502379913433733071947, 28391845844912313926731, 75615510673608766063691, 85060243639348056491083, 103949709570826637345867, 151173374399523089482827, 160618107365262379910219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 44 (v := 57646947694442644555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 182 (v := 4780013430564087858251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 154 (v := 9502379913433733071947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 112 (v := 28391845844912313926731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 182 (v := 75615510673608766063691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 62 (v := 85060243639348056491083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 30 (v := 103949709570826637345867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 72 (v := 151173374399523089482827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 49 (v := 160618107365262379910219) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (2304, [(7, 8)]), (2432, [(0, 9), (1, 7), (2, 8), (3, 11), (4, 11), (5, 11), (6, 12), (9, 12), (11, 12)])]
theorem walked : RowMask.check 57646947694442644555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57646947694442644555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57646947694442644555 keys moves eq walked)
end DeltaLeaf5x46
namespace DeltaLeaf5x47
def keys : List Nat := [58799869199049491531, 2419983110633872098379, 9503532834938339918923, 11864716076373162525771, 28392998766416920773707, 30754182007851743380555, 75616663595113372910667, 77977846836548195517515, 85061396560852663338059, 87422579802287485944907, 103950862492331244192843, 106312045733766066799691, 151174527321027696329803, 160619260286766986757195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 72 (v := 58799869199049491531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 36 (v := 2419983110633872098379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 178 (v := 9503532834938339918923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 88 (v := 11864716076373162525771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 129 (v := 28392998766416920773707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 67 (v := 30754182007851743380555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 6 (v := 75616663595113372910667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 162 (v := 77977846836548195517515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 72 (v := 85061396560852663338059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 99 (v := 87422579802287485944907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 35 (v := 103950862492331244192843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 40 (v := 106312045733766066799691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 97 (v := 151174527321027696329803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 71 (v := 160619260286766986757195) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12)]), (1120, [(0, 6), (4, 11), (5, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)]), (2304, [(7, 8)]), (2432, [(0, 9), (1, 7), (2, 8), (3, 11), (4, 11), (5, 11), (6, 12), (9, 12), (11, 12)])]
theorem walked : RowMask.check 58799869199049491531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 58799869199049491531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 58799869199049491531 keys moves eq walked)
end DeltaLeaf5x47
