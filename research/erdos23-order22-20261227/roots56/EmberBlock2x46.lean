import Batch007
import Batch008
import Batch009
import Batch012
import Batch016
import Batch023
import Batch024
import Batch028
import Batch034
import Batch035
import Batch039
import Batch043
import Batch044
import Batch046
import Batch051
import Batch052
import Batch053
import Batch056
import Batch060
import Batch061
import Batch062
import Batch065
import Batch075
import Batch076
import Batch077
import Batch078
import Batch084
import Batch089
import Batch093
import Batch097
import Batch098
import Batch099
import Batch103
import Batch104
import Batch107
import Batch117
import Batch130
import Batch140
import Batch146
import Batch168
import Batch198
import Batch236
import Batch237
import Batch238
import Batch241
import Batch243
import Batch245
import Batch248
import Batch249
import Batch250
import Batch252
import Batch257
import Batch262
import Batch268
import Batch269
import Batch273
import Batch277
import Batch280
import Batch286
import Batch291
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x40
def keys : List Nat := [23081812586136011851, 9467814778325426439243, 18912547744064716866635, 75580945538500459430987, 94470411469979040285771, 151138809264414782850123, 170028275195893363704907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 177 (v := 23081812586136011851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 155 (v := 9467814778325426439243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 156 (v := 18912547744064716866635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 91 (v := 75580945538500459430987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 38 (v := 94470411469979040285771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 46 (v := 151138809264414782850123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 14 (v := 170028275195893363704907) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (3072, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (6, 7), (7, 12), (9, 11), (10, 11)]), (3328, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 12), (7, 8)])]
theorem walked : RowMask.check 23081812586136011851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23081812586136011851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23081812586136011851 keys moves eq walked)
end EmberLeaf2x40
namespace EmberLeaf2x41
def keys : List Nat := [23370042962287723595, 613665853320993375307, 1203961663679699027019, 2384553284397110330443, 3565144905114521633867, 4745736525831932937291, 5926328146549344240715, 7106919767266755544139, 8287511387984166847563, 9468103008701578150987, 10648694629418989454411, 11829286250136400757835, 13009877870853812061259, 18912835974440868578379, 19503131784799574230091, 21274019215875691185227, 23635202457310513792075, 25996385698745336398923, 28357568940180159005771, 30718752181614981612619, 151139097494790934561867, 152319689115508345865291, 153500280736225757168715, 154680872356943168472139, 155861463977660579775563, 157042055598377991078987, 158222647219095402382411]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 187 (v := 23370042962287723595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 158 (v := 613665853320993375307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 162 (v := 1203961663679699027019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 90 (v := 2384553284397110330443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 33 (v := 3565144905114521633867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 1 (v := 4745736525831932937291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 6 (v := 5926328146549344240715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 65 (v := 7106919767266755544139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 25 (v := 8287511387984166847563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 163 (v := 9468103008701578150987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 66 (v := 10648694629418989454411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 65 (v := 11829286250136400757835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 132 (v := 13009877870853812061259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 166 (v := 18912835974440868578379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 134 (v := 19503131784799574230091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 42 (v := 21274019215875691185227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 24 (v := 23635202457310513792075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 21 (v := 25996385698745336398923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 181 (v := 28357568940180159005771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 132 (v := 30718752181614981612619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 56 (v := 151139097494790934561867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 49 (v := 152319689115508345865291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 152 (v := 153500280736225757168715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 82 (v := 154680872356943168472139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 154 (v := 155861463977660579775563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 144 (v := 157042055598377991078987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 36 (v := 158222647219095402382411) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(0, 7), (1, 10), (2, 11), (3, 11), (4, 10), (5, 12), (6, 9), (7, 11), (8, 11), (9, 10), (10, 12), (11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (208, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (224, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (240, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (1024, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (6, 7), (7, 11), (9, 12), (10, 12), (11, 12)]), (1056, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 5), (5, 8), (6, 7), (7, 11), (8, 12), (9, 12), (10, 12), (11, 12)]), (1088, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (6, 7), (7, 11), (9, 12), (10, 12), (11, 12)]), (1120, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 5), (5, 8), (6, 7), (7, 11), (8, 12), (9, 12), (10, 12), (11, 12)]), (1280, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (6, 7), (7, 11), (9, 12), (10, 12), (11, 12)]), (1312, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 11), (6, 12), (7, 8)]), (1344, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (6, 7), (7, 11), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 11), (6, 12), (7, 8)]), (2160, [(0, 9), (1, 11), (2, 10), (3, 10), (4, 5), (5, 8), (6, 7), (7, 10), (8, 12), (9, 12), (10, 12), (11, 12)]), (2304, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (6, 7), (7, 11), (9, 12), (10, 12), (11, 12)]), (2336, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (6, 7), (7, 11), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (6, 7), (7, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (6, 7), (7, 11), (9, 12), (10, 12), (11, 12)]), (3072, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 5), (5, 8), (6, 7), (7, 11), (8, 12), (11, 12)]), (3104, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 5), (5, 8), (6, 7), (7, 11), (8, 12), (11, 12)]), (3136, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 5), (5, 8), (6, 7), (7, 11), (8, 12), (11, 12)]), (3168, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 5), (5, 8), (6, 7), (7, 11), (8, 12), (11, 12)]), (3328, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 12), (7, 8), (8, 11), (11, 12)]), (3360, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (10, 11), (11, 12)]), (3392, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 12), (7, 8), (8, 11), (11, 12)]), (3424, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 23370042962287723595 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23370042962287723595) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23370042962287723595 keys moves eq walked)
end EmberLeaf2x41
namespace EmberLeaf2x42
def keys : List Nat := [25387655595349705803, 18914853587073930560587, 75583251381509673124939, 94472717312988253979723, 151141115107423996544075, 170030581038902577398859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 46 (v := 25387655595349705803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 24 (v := 18914853587073930560587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 137 (v := 75583251381509673124939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 73 (v := 94472717312988253979723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 100 (v := 151141115107423996544075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 67 (v := 170030581038902577398859) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 12), (5, 10), (10, 11), (11, 12)]), (448, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3072, [(0, 9), (1, 2), (2, 11), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (9, 12), (10, 11)]), (3328, [(0, 9), (1, 2), (2, 11), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (9, 12), (10, 11)])]
theorem walked : RowMask.check 25387655595349705803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25387655595349705803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25387655595349705803 keys moves eq walked)
end EmberLeaf2x42
namespace EmberLeaf2x43
def keys : List Nat := [36916870641418175563, 151152644322470065013835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 4 (v := 36916870641418175563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 49 (v := 151152644322470065013835) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36916870641418175563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36916870641418175563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36916870641418175563 keys moves eq walked)
end EmberLeaf2x43
namespace EmberLeaf2x44
def keys : List Nat := [38069792146025022539, 2399253033580847629387, 4760436275015670236235, 9482802757885315449931, 14205169240754960663627, 18927535723624605877323, 23649902206494251091019, 28372268689363896304715, 33094635172233541518411, 37817001655103186732107, 42539368137972831945803, 47261734620842477159499, 51984101103712122373195, 151153797243974671860811, 155876163726844317074507, 160598530209713962288203, 165320896692583607501899, 170043263175453252715595, 174765629658322897929291, 179487996141192543142987, 184210362624062188356683, 188932729106931833570379, 193655095589801478784075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 78 (v := 38069792146025022539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 60 (v := 2399253033580847629387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 166 (v := 4760436275015670236235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 124 (v := 9482802757885315449931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 191 (v := 14205169240754960663627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 153 (v := 18927535723624605877323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 132 (v := 23649902206494251091019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 129 (v := 28372268689363896304715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 38 (v := 33094635172233541518411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 27 (v := 37817001655103186732107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 145 (v := 42539368137972831945803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 19 (v := 47261734620842477159499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 67 (v := 51984101103712122373195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 122 (v := 151153797243974671860811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 70 (v := 155876163726844317074507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 100 (v := 160598530209713962288203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 154 (v := 165320896692583607501899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 127 (v := 170043263175453252715595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 142 (v := 174765629658322897929291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 122 (v := 179487996141192543142987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 72 (v := 184210362624062188356683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 35 (v := 188932729106931833570379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 148 (v := 193655095589801478784075) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (2688, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 38069792146025022539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38069792146025022539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38069792146025022539 keys moves eq walked)
end EmberLeaf2x44
namespace EmberLeaf2x45
def keys : List Nat := [39222713650631869515, 4761589196520277083211, 9483955679389922296907, 18928688645129212724299, 28373421610868503151691, 37818154576607793579083, 47262887542347084006475, 151154950165479278707787, 160599683131218569135179, 170044416096957859562571, 179489149062697149989963, 188933882028436440417355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 126 (v := 39222713650631869515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 17 (v := 4761589196520277083211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 161 (v := 9483955679389922296907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 189 (v := 18928688645129212724299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 157 (v := 28373421610868503151691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 63 (v := 37818154576607793579083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 38 (v := 47262887542347084006475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 169 (v := 151154950165479278707787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 137 (v := 160599683131218569135179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 163 (v := 170044416096957859562571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 149 (v := 179489149062697149989963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 68 (v := 188933882028436440417355) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (2688, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 8), (6, 7), (7, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39222713650631869515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39222713650631869515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39222713650631869515 keys moves eq walked)
end EmberLeaf2x45
namespace EmberLeaf2x46
def keys : List Nat := [40375635155238716491, 2401558876590061323339, 4762742118024883930187, 7123925359459706537035, 9485108600894529143883, 11846291842329351750731, 18929841566633819571275, 21291024808068642178123, 23652208049503464784971, 28374574532373109998667, 30735757773807932605515, 37819307498112400426059, 42541673980982045639755, 47264040463851690853451, 151156103086983885554763, 160600836052723175982155, 170045569018462466409547, 179490301984201756836939, 188935034949941047264331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 180 (v := 40375635155238716491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 117 (v := 2401558876590061323339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 67 (v := 4762742118024883930187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 13 (v := 7123925359459706537035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 14 (v := 9485108600894529143883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 14 (v := 11846291842329351750731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 38 (v := 18929841566633819571275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 160 (v := 21291024808068642178123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 167 (v := 23652208049503464784971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 3 (v := 28374574532373109998667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 22 (v := 30735757773807932605515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 107 (v := 37819307498112400426059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 188 (v := 42541673980982045639755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 67 (v := 47264040463851690853451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 30 (v := 151156103086983885554763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 178 (v := 160600836052723175982155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 11 (v := 170045569018462466409547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 182 (v := 179490301984201756836939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 111 (v := 188935034949941047264331) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2688, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 40375635155238716491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40375635155238716491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40375635155238716491 keys moves eq walked)
end EmberLeaf2x46
