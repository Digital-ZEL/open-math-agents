import Batch009
import Batch011
import Batch017
import Batch024
import Batch035
import Batch036
import Batch039
import Batch043
import Batch052
import Batch053
import Batch056
import Batch060
import Batch077
import Batch078
import Batch084
import Batch089
import Batch093
import Batch098
import Batch099
import Batch117
import Batch118
import Batch124
import Batch130
import Batch134
import Batch140
import Batch144
import Batch150
import Batch152
import Batch154
import Batch155
import Batch158
import Batch238
import Batch239
import Batch244
import Batch257
import Batch258
import Batch260
import Batch268
import Batch269
import Batch278
import Batch286
import Batch289
import Batch295
import Batch296
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x49
def keys : List Nat := [39790711736814208075, 1220382332454225511499, 2400973953171636814923, 4762157194606459421771, 5942748815323870725195, 7123340436041282028619, 9484523677476104635467, 10665115298193515938891, 11845706918910927242315, 18929256643215395062859, 21290439884650217669707, 23651623126085040276555, 26012806367519862883403, 28373989608954685490251, 37818722574693975917643, 40179905816128798524491, 42541089057563621131339, 44902272298998443738187, 47263455540433266345035, 49624638781868088951883, 56708188506172556772427, 59069371747607379379275, 61430554989042201986123, 63791738230477024592971, 66152921471911847199819, 151155518163565461046347, 153516701405000283653195, 160600251129304751473739, 162961434370739574080587, 170044984095044041901131, 188934450026522622755915, 191295633267957445362763, 198379182992261913183307, 200740366233696735790155, 207823915958001203610699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 154 (v := 39790711736814208075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 95 (v := 1220382332454225511499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 91 (v := 2400973953171636814923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 44 (v := 4762157194606459421771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 75 (v := 5942748815323870725195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 181 (v := 7123340436041282028619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 185 (v := 9484523677476104635467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 113 (v := 10665115298193515938891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 184 (v := 11845706918910927242315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 18 (v := 18929256643215395062859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 146 (v := 21290439884650217669707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 151 (v := 23651623126085040276555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 64 (v := 26012806367519862883403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 177 (v := 28373989608954685490251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 87 (v := 37818722574693975917643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 160 (v := 40179905816128798524491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 171 (v := 42541089057563621131339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 165 (v := 44902272298998443738187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 54 (v := 47263455540433266345035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 25 (v := 49624638781868088951883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 90 (v := 56708188506172556772427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 154 (v := 59069371747607379379275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 78 (v := 61430554989042201986123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 118 (v := 63791738230477024592971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 4 (v := 66152921471911847199819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 4 (v := 151155518163565461046347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 54 (v := 153516701405000283653195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 159 (v := 160600251129304751473739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 135 (v := 162961434370739574080587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 183 (v := 170044984095044041901131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 91 (v := 188934450026522622755915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 12 (v := 191295633267957445362763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 95 (v := 198379182992261913183307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 101 (v := 200740366233696735790155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 137 (v := 207823915958001203610699) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (416, [(0, 10), (1, 8), (2, 7), (3, 5), (4, 11), (6, 12), (7, 8), (8, 11), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (928, [(0, 10), (1, 8), (2, 7), (3, 5), (4, 11), (6, 12), (7, 8), (8, 11), (9, 11), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2336, [(0, 10), (1, 8), (2, 11), (3, 5), (4, 7), (6, 12), (9, 12)]), (2432, [(0, 10), (1, 8), (2, 7), (3, 11), (4, 11), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (2464, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 11), (6, 12), (7, 10), (8, 11), (9, 10), (10, 11), (11, 12)]), (2848, [(0, 10), (1, 8), (2, 11), (3, 5), (4, 7), (6, 12), (9, 12)]), (2944, [(0, 10), (1, 8), (2, 7), (3, 11), (4, 11), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (2976, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 11), (6, 12), (7, 10), (8, 11), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 39790711736814208075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39790711736814208075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39790711736814208075 keys moves eq walked)
end EmberLeaf3x49
namespace EmberLeaf3x50
def keys : List Nat := [55355152049006642251, 37834287015006168351819, 151171082603877653480523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 23 (v := 55355152049006642251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 90 (v := 37834287015006168351819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 51 (v := 151171082603877653480523) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55355152049006642251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55355152049006642251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55355152049006642251 keys moves eq walked)
end EmberLeaf3x50
namespace EmberLeaf3x51
def keys : List Nat := [57660995058220336203, 4780027477927865549899, 9502393960797510763595, 18947126926536801190987, 28391859892276091618379, 37836592858015382045771, 47281325823754672473163, 56726058789493962900555, 66170791755233253327947, 151173388446886867174475, 160618121412626157601867, 170062854378365448029259, 179507587344104738456651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 65 (v := 57660995058220336203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 4 (v := 4780027477927865549899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 173 (v := 9502393960797510763595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 23 (v := 18947126926536801190987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 126 (v := 28391859892276091618379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 116 (v := 37836592858015382045771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 174 (v := 47281325823754672473163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 136 (v := 56726058789493962900555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 45 (v := 66170791755233253327947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 92 (v := 151173388446886867174475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 67 (v := 160618121412626157601867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 93 (v := 170062854378365448029259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 14 (v := 179507587344104738456651) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (1, 3), (2, 11), (3, 12), (4, 12), (5, 11), (6, 9), (7, 10), (8, 9), (9, 12), (10, 11)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)])]
theorem walked : RowMask.check 57660995058220336203 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57660995058220336203) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57660995058220336203 keys moves eq walked)
end EmberLeaf3x51
