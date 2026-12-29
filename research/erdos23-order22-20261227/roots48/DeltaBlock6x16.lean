import Batch004
import Batch015
import Batch021
import Batch027
import Batch049
import Batch055
import Batch059
import Batch062
import Batch074
import Batch080
import Batch083
import Batch085
import Batch096
import Batch100
import Batch102
import Batch104
import Batch113
import Batch120
import Batch122
import Batch123
import Batch125
import Batch137
import Batch141
import Batch142
import Batch144
import Batch149
import Batch151
import Batch152
import Batch156
import Batch158
import Batch159
import Batch233
import Batch243
import Batch255
import Batch260
import Batch284
import Batch288
import Batch294
import Batch296
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x14
def keys : List Nat := [9828824850839307339, 1190420445568250610763, 2371012066285661914187, 9454561790590129734731, 11815745032024952341579, 18899294756329420162123, 20079886377046831465547, 21260477997764242768971, 28344027722068710589515, 30705210963503533196363, 37788760687808001016907, 38969352308525412320331, 40149943929242823623755, 47233493653547291444299, 49594676894982114051147, 56678226619286581871691, 59039409860721404478539, 66122959585025872299083, 68484142826460694905931, 151125556276679486145611, 153486739518114308752459, 160570289242418776573003, 162931472483853599179851, 188904488139636647855179, 191265671381071470462027, 198349221105375938282571, 200710404346810760889419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 153 (v := 9828824850839307339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 126 (v := 1190420445568250610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 108 (v := 2371012066285661914187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 120 (v := 9454561790590129734731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 23 (v := 11815745032024952341579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 2 (v := 18899294756329420162123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 12 (v := 20079886377046831465547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 43 (v := 21260477997764242768971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 70 (v := 28344027722068710589515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 165 (v := 30705210963503533196363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 114 (v := 37788760687808001016907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 74 (v := 38969352308525412320331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 186 (v := 40149943929242823623755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 149 (v := 47233493653547291444299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 180 (v := 49594676894982114051147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 18 (v := 56678226619286581871691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 54 (v := 59039409860721404478539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 152 (v := 66122959585025872299083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 30 (v := 68484142826460694905931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 60 (v := 151125556276679486145611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 26 (v := 153486739518114308752459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 117 (v := 160570289242418776573003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 11 (v := 162931472483853599179851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 94 (v := 188904488139636647855179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 131 (v := 191265671381071470462027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 130 (v := 198349221105375938282571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 66 (v := 200710404346810760889419) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (656, [(11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (784, [(11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (912, [(11, 12)]), (944, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2656, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9828824850839307339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9828824850839307339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9828824850839307339 keys moves eq walked)
end DeltaLeaf6x14
namespace DeltaLeaf6x15
def keys : List Nat := [10117055226991019083, 1190708675944402322507, 2371300296661813625931, 3551891917379224929355, 9454850020966281446475, 10635441641683692749899, 11816033262401104053323, 12996624883118515356747, 18899582986705571873867, 20080174607422983177291, 21260766228140394480715, 22441357848857805784139, 28344315952444862301259, 29524907573162273604683, 30705499193879684908107, 31886090814597096211531, 37789048918184152728651, 38969640538901564032075, 40150232159618975335499, 41330823780336386638923, 47233781883923443156043, 48414373504640854459467, 49594965125358265762891, 50775556746075677066315, 56678514849662733583435, 57859106470380144886859, 59039698091097556190283, 60220289711814967493707, 66123247815402024010827, 67303839436119435314251, 68484431056836846617675, 151125844507055637857355, 153487027748490460464203, 160570577472794928284747, 162931760714229750891595, 188904776370012799566923, 191265959611447622173771, 198349509335752089994315, 200710692577186912601163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 155 (v := 10117055226991019083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 128 (v := 1190708675944402322507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 110 (v := 2371300296661813625931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 88 (v := 3551891917379224929355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 122 (v := 9454850020966281446475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 134 (v := 10635441641683692749899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 25 (v := 11816033262401104053323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 59 (v := 12996624883118515356747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 4 (v := 18899582986705571873867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 14 (v := 20080174607422983177291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 44 (v := 21260766228140394480715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 165 (v := 22441357848857805784139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 72 (v := 28344315952444862301259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 125 (v := 29524907573162273604683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 166 (v := 30705499193879684908107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 164 (v := 31886090814597096211531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 116 (v := 37789048918184152728651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 76 (v := 38969640538901564032075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 187 (v := 40150232159618975335499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 141 (v := 41330823780336386638923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 151 (v := 47233781883923443156043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 82 (v := 48414373504640854459467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 181 (v := 49594965125358265762891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 96 (v := 50775556746075677066315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 20 (v := 56678514849662733583435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 57 (v := 57859106470380144886859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 55 (v := 59039698091097556190283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 185 (v := 60220289711814967493707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 154 (v := 66123247815402024010827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 84 (v := 67303839436119435314251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 31 (v := 68484431056836846617675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 62 (v := 151125844507055637857355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 28 (v := 153487027748490460464203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 119 (v := 160570577472794928284747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 13 (v := 162931760714229750891595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 96 (v := 188904776370012799566923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 132 (v := 191265959611447622173771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 132 (v := 198349509335752089994315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 67 (v := 200710692577186912601163) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2656, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10117055226991019083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10117055226991019083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10117055226991019083 keys moves eq walked)
end DeltaLeaf6x15
namespace DeltaLeaf6x16
def keys : List Nat := [10405285603142730827, 2371588527037965337675, 9455138251342433158219, 18899871217081723585611, 21261054458516546192459, 28344604182821014013003, 37789337148560304440395, 40150520389995127047243, 47234070114299594867787, 56678803080038885295179, 66123536045778175722571, 151126132737431789569099, 160570865703171079996491, 188905064600388951278667, 198349797566128241706059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 189 (v := 10405285603142730827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 142 (v := 2371588527037965337675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 146 (v := 9455138251342433158219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 29 (v := 18899871217081723585611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 69 (v := 21261054458516546192459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 88 (v := 28344604182821014013003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 147 (v := 37789337148560304440395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 13 (v := 40150520389995127047243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 168 (v := 47234070114299594867787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 29 (v := 56678803080038885295179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 157 (v := 66123536045778175722571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 95 (v := 151126132737431789569099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 142 (v := 160570865703171079996491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 126 (v := 188905064600388951278667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 149 (v := 198349797566128241706059) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10405285603142730827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10405285603142730827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10405285603142730827 keys moves eq walked)
end DeltaLeaf6x16
