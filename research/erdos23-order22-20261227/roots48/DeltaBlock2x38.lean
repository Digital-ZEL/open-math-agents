import Batch008
import Batch009
import Batch011
import Batch017
import Batch024
import Batch034
import Batch035
import Batch039
import Batch043
import Batch052
import Batch060
import Batch076
import Batch077
import Batch080
import Batch084
import Batch089
import Batch093
import Batch116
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
import Batch237
import Batch238
import Batch239
import Batch244
import Batch249
import Batch252
import Batch257
import Batch268
import Batch271
import Batch273
import Batch274
import Batch286
import Batch288
import Batch289
import Batch291
import Batch292
import Batch295
import Batch298
import Batch299
import Batch300
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x34
def keys : List Nat := [36908407972109419595, 151152635859800756257867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 185 (v := 36908407972109419595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 38 (v := 151152635859800756257867) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36908407972109419595 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36908407972109419595) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36908407972109419595 keys moves eq walked)
end DeltaLeaf2x34
namespace DeltaLeaf2x35
def keys : List Nat := [37484868724412843083, 1218076489441824146507, 2398668110159235449931, 4759851351594058056779, 7121034593028880663627, 9482217834463703270475, 11843401075898525877323, 18926950800202993697867, 21288134041637816304715, 23649317283072638911563, 26010500524507461518411, 37816416731681574552651, 40177599973116397159499, 42538783214551219766347, 44899966455986042373195, 47261149697420864980043, 49622332938855687586891, 56705882663160155407435, 59067065904594978014283, 61428249146029800621131, 63789432387464623227979, 151153212320553059681355, 153514395561987882288203, 155875578803422704895051, 158236762044857527501899, 170042678252031640536139, 172403861493466463142987, 174765044734901285749835, 177126227976336108356683, 188932144183510221390923, 191293327424945043997771, 193654510666379866604619, 196015693907814689211467, 207821610114988802245707, 210182793356423624852555, 212543976597858447459403, 214905159839293270066251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 39 (v := 37484868724412843083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 42 (v := 1218076489441824146507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 22 (v := 2398668110159235449931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 132 (v := 4759851351594058056779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 134 (v := 7121034593028880663627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 98 (v := 9482217834463703270475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 144 (v := 11843401075898525877323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 124 (v := 18926950800202993697867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 120 (v := 21288134041637816304715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 108 (v := 23649317283072638911563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 50 (v := 26010500524507461518411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 190 (v := 37816416731681574552651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 132 (v := 40177599973116397159499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 121 (v := 42538783214551219766347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 140 (v := 44899966455986042373195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 1 (v := 47261149697420864980043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 3 (v := 49622332938855687586891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 56 (v := 56705882663160155407435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 149 (v := 59067065904594978014283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 63 (v := 61428249146029800621131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 114 (v := 63789432387464623227979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 84 (v := 151153212320553059681355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 14 (v := 153514395561987882288203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 37 (v := 155875578803422704895051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 70 (v := 158236762044857527501899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 99 (v := 170042678252031640536139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 80 (v := 172403861493466463142987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 121 (v := 174765044734901285749835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 162 (v := 177126227976336108356683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 6 (v := 188932144183510221390923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 179 (v := 191293327424945043997771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 124 (v := 193654510666379866604619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 157 (v := 196015693907814689211467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 106 (v := 207821610114988802245707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 52 (v := 210182793356423624852555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 143 (v := 212543976597858447459403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 2 (v := 214905159839293270066251) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2176, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2208, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2688, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2720, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2976, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (3008, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 37484868724412843083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37484868724412843083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37484868724412843083 keys moves eq walked)
end DeltaLeaf2x35
namespace DeltaLeaf2x36
def keys : List Nat := [39214250981323113547, 4761580733850968327243, 9483947216720613540939, 18928680182459903968331, 37818146113938484823115, 47262879079677775250507, 56707612045417065677899, 151154941702809969951819, 160599674668549260379211, 170044407634288550806603, 188933873565767131661387, 198378606531506422088779, 207823339497245712516171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 117 (v := 39214250981323113547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 8 (v := 4761580733850968327243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 152 (v := 9483947216720613540939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 181 (v := 18928680182459903968331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 54 (v := 37818146113938484823115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 30 (v := 47262879079677775250507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 77 (v := 56707612045417065677899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 160 (v := 151154941702809969951819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 128 (v := 160599674668549260379211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 155 (v := 170044407634288550806603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 59 (v := 188933873565767131661387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 73 (v := 198378606531506422088779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 124 (v := 207823339497245712516171) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 39214250981323113547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39214250981323113547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39214250981323113547 keys moves eq walked)
end DeltaLeaf2x36
namespace DeltaLeaf2x37
def keys : List Nat := [39790711733626537035, 1220382332451037840459, 2400973953168449143883, 4762157194603271750731, 5942748815320683054155, 7123340436038094357579, 18929256643212207391819, 20109848263929618695243, 21290439884647029998667, 23651623126081852605515, 26012806367516675212363, 37818722574690788246603, 40179905816125610853451, 42541089057560433460299, 44902272298995256067147, 56708188506169369101387, 59069371747604191708235, 61430554989039014315083, 63791738230473836921931, 151155518163562273375307, 153516701404997095982155, 170044984095040854230091, 172406167336475676836939, 188934450026519435084875, 191295633267954257691723, 207823915957998015939659, 210185099199432838546507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 153 (v := 39790711733626537035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 94 (v := 1220382332451037840459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 90 (v := 2400973953168449143883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 43 (v := 4762157194603271750731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 74 (v := 5942748815320683054155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 180 (v := 7123340436038094357579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 17 (v := 18929256643212207391819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 161 (v := 20109848263929618695243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 145 (v := 21290439884647029998667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 150 (v := 23651623126081852605515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 63 (v := 26012806367516675212363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 86 (v := 37818722574690788246603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 159 (v := 40179905816125610853451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 170 (v := 42541089057560433460299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 164 (v := 44902272298995256067147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 89 (v := 56708188506169369101387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 153 (v := 59069371747604191708235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 77 (v := 61430554989039014315083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 117 (v := 63791738230473836921931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 3 (v := 151155518163562273375307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 53 (v := 153516701404997095982155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 182 (v := 170044984095040854230091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 101 (v := 172406167336475676836939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 90 (v := 188934450026519435084875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 11 (v := 191295633267954257691723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 136 (v := 207823915957998015939659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 55 (v := 210185099199432838546507) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (128, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (160, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (672, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (992, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (2176, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2208, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2688, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2720, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2976, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 39790711733626537035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39790711733626537035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39790711733626537035 keys moves eq walked)
end DeltaLeaf2x37
namespace DeltaLeaf2x38
def keys : List Nat := [55355152045818971211, 37834287015002980680779, 151171082603874465809483]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 22 (v := 55355152045818971211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 89 (v := 37834287015002980680779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 50 (v := 151171082603874465809483) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55355152045818971211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55355152045818971211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55355152045818971211 keys moves eq walked)
end DeltaLeaf2x38
