import Batch010
import Batch024
import Batch025
import Batch035
import Batch044
import Batch053
import Batch061
import Batch066
import Batch077
import Batch090
import Batch099
import Batch107
import Batch117
import Batch118
import Batch131
import Batch140
import Batch238
import Batch249
import Batch258
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x47
def keys : List Nat := [46140242678272951371, 18935606174156853806155, 37825072105635434660939, 151161867694506919789643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 79 (v := 46140242678272951371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 117 (v := 18935606174156853806155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 178 (v := 37825072105635434660939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 117 (v := 151161867694506919789643) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := [(2560, [(0, 9), (1, 10), (2, 8), (3, 12), (4, 8), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 46140242678272951371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46140242678272951371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46140242678272951371 keys moves eq walked)
end EmberLeaf2x47
namespace EmberLeaf2x48
def keys : List Nat := [47293164182879798347, 2408476405617702405195, 4769659647052525012043, 9492026129922170225739, 14214392612791815439435, 18936759095661460653131, 23659125578531105866827, 28381492061400751080523, 33103858544270396294219, 151163020616011526636619, 155885387098881171850315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 109 (v := 47293164182879798347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 176 (v := 2408476405617702405195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 127 (v := 4769659647052525012043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 83 (v := 9492026129922170225739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 57 (v := 14214392612791815439435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 144 (v := 18936759095661460653131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 16 (v := 23659125578531105866827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 51 (v := 28381492061400751080523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 69 (v := 33103858544270396294219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 145 (v := 151163020616011526636619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 122 (v := 155885387098881171850315) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(0, 8), (1, 9), (2, 11), (3, 4), (4, 9), (5, 12), (6, 10), (7, 12), (9, 11), (10, 11)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 12), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (576, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 12), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (640, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 12), (6, 11), (7, 8), (11, 12)]), (704, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 12), (6, 11), (7, 8), (11, 12)]), (2176, [(0, 10), (1, 9), (2, 11), (3, 4), (4, 7), (5, 7), (6, 8), (8, 11), (9, 12), (11, 12)]), (2240, [(0, 10), (1, 9), (2, 11), (3, 4), (4, 7), (5, 7), (6, 8), (8, 11), (9, 12), (11, 12)]), (2560, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (8, 12), (9, 10), (10, 12)]), (2624, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (8, 12), (9, 10), (10, 12)]), (2688, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (8, 12), (9, 10), (10, 12)]), (2752, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 47293164182879798347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47293164182879798347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47293164182879798347 keys moves eq walked)
end EmberLeaf2x48
namespace EmberLeaf2x49
def keys : List Nat := [48446085687486645323, 4770812568557131859019, 9493179051426777072715, 18937912017166067500107, 28382644982905357927499, 37827377948644648354891, 42549744431514293568587, 47272110914383938782283, 151164173537516133483595, 160608906503255423910987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 129 (v := 48446085687486645323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 139 (v := 4770812568557131859019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 100 (v := 9493179051426777072715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 161 (v := 18937912017166067500107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 65 (v := 28382644982905357927499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 26 (v := 37827377948644648354891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 50 (v := 42549744431514293568587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 118 (v := 47272110914383938782283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 163 (v := 151164173537516133483595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 24 (v := 160608906503255423910987) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (2560, [(0, 9), (1, 10), (2, 8), (3, 12), (4, 8), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (2688, [(0, 9), (1, 10), (2, 8), (3, 12), (4, 8), (6, 11), (7, 8), (11, 12)])]
theorem walked : RowMask.check 48446085687486645323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48446085687486645323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48446085687486645323 keys moves eq walked)
end EmberLeaf2x49
namespace EmberLeaf2x50
def keys : List Nat := [49599007192093492299, 2410782248626916099147, 4771965490061738705995, 7133148731496561312843, 11855515214366206526539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 149 (v := 49599007192093492299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 5 (v := 2410782248626916099147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 151 (v := 4771965490061738705995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 55 (v := 7133148731496561312843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 69 (v := 11855515214366206526539) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(128, [(0, 10), (1, 11), (2, 9), (3, 4), (5, 7), (6, 8)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (256, [(0, 10), (1, 11), (2, 9), (3, 4), (5, 7), (6, 8)]), (288, [(0, 8), (1, 9), (2, 11), (3, 4), (4, 9), (5, 12), (6, 10), (7, 12), (9, 11), (10, 11)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(0, 10), (1, 11), (2, 9), (3, 4), (5, 7), (6, 8)]), (416, [(0, 8), (1, 9), (2, 11), (3, 4), (4, 9), (5, 12), (6, 10), (7, 12), (9, 11), (10, 11)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 12), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (11, 12)]), (640, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 12), (6, 11), (7, 8), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2048, [(0, 10), (1, 9), (2, 11), (3, 4), (4, 7), (5, 7), (6, 8), (8, 11), (9, 11), (10, 12), (11, 12)]), (2176, [(0, 10), (1, 9), (2, 11), (3, 4), (4, 7), (5, 7), (6, 8), (8, 11), (9, 11), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (8, 12), (9, 10), (10, 12)]), (2688, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (8, 12), (9, 10), (10, 12)])]
theorem walked : RowMask.check 49599007192093492299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49599007192093492299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49599007192093492299 keys moves eq walked)
end EmberLeaf2x50
