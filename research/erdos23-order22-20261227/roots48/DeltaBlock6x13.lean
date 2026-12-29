import Batch003
import Batch004
import Batch015
import Batch020
import Batch021
import Batch027
import Batch049
import Batch055
import Batch058
import Batch059
import Batch062
import Batch072
import Batch073
import Batch079
import Batch082
import Batch083
import Batch085
import Batch095
import Batch096
import Batch100
import Batch102
import Batch104
import Batch112
import Batch113
import Batch120
import Batch122
import Batch125
import Batch137
import Batch141
import Batch142
import Batch144
import Batch148
import Batch149
import Batch151
import Batch152
import Batch156
import Batch158
import Batch159
import Batch232
import Batch233
import Batch240
import Batch242
import Batch245
import Batch255
import Batch258
import Batch259
import Batch261
import Batch266
import Batch283
import Batch284
import Batch287
import Batch288
import Batch289
import Batch294
import Batch295
import Batch296
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x10
def keys : List Nat := [5793599584715342923, 2366976841019537949771, 9450526565324005770315, 11811709806758828377163, 18895259531063296197707, 21256442772498118804555, 28339992496802586625099, 37784725462541877052491, 40145908703976699659339, 47229458428281167479883, 56674191394020457907275, 59035374635455280514123, 66118924359759748334667, 151121521051413362181195, 170010986982891943035979, 188900452914370523890763, 207789918845849104745547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 110 (v := 5793599584715342923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 159 (v := 2366976841019537949771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 4 (v := 9450526565324005770315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 126 (v := 11811709806758828377163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 189 (v := 18895259531063296197707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 129 (v := 21256442772498118804555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 178 (v := 28339992496802586625099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 105 (v := 37784725462541877052491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 99 (v := 40145908703976699659339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 58 (v := 47229458428281167479883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 144 (v := 56674191394020457907275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 18 (v := 59035374635455280514123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 112 (v := 66118924359759748334667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 31 (v := 151121521051413362181195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 115 (v := 170010986982891943035979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 91 (v := 188900452914370523890763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 49 (v := 207789918845849104745547) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 5793599584715342923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5793599584715342923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5793599584715342923 keys moves eq walked)
end DeltaLeaf6x10
namespace DeltaLeaf6x11
def keys : List Nat := [6370060337018766411, 1186961681054430069835, 2367553301771841373259, 3548144922489252676683, 9451103026076309193803, 10631694646793720497227, 11812286267511131800651, 12992877888228543104075, 18895835991815599621195, 20076427612533010924619, 21257019233250422228043, 22437610853967833531467, 28340568957554890048587, 29521160578272301352011, 30701752198989712655435, 37785301923294180475979, 38965893544011591779403, 40146485164729003082827, 41327076785446414386251, 47230034889033470903371, 48410626509750882206795, 49591218130468293510219, 56674767854772761330763, 57855359475490172634187, 59035951096207583937611, 60216542716924995241035, 66119500820512051758155, 67300092441229463061579, 68480684061946874365003, 151122097512165665604683, 170011563443644246459467, 188901029375122827314251, 207790495306601408169035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 144 (v := 6370060337018766411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 38 (v := 1186961681054430069835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 186 (v := 2367553301771841373259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 51 (v := 3548144922489252676683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 30 (v := 9451103026076309193803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 107 (v := 10631694646793720497227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 147 (v := 11812286267511131800651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 46 (v := 12992877888228543104075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 31 (v := 18895835991815599621195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 152 (v := 20076427612533010924619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 154 (v := 21257019233250422228043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 147 (v := 22437610853967833531467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 10 (v := 28340568957554890048587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 108 (v := 29521160578272301352011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 128 (v := 30701752198989712655435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 136 (v := 37785301923294180475979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 47 (v := 38965893544011591779403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 120 (v := 40146485164729003082827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 132 (v := 41327076785446414386251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 82 (v := 47230034889033470903371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 77 (v := 48410626509750882206795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 143 (v := 49591218130468293510219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 155 (v := 56674767854772761330763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 50 (v := 57855359475490172634187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 25 (v := 59035951096207583937611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 182 (v := 60216542716924995241035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 121 (v := 66119500820512051758155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 80 (v := 67300092441229463061579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 13 (v := 68480684061946874365003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 65 (v := 151122097512165665604683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 149 (v := 170011563443644246459467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 120 (v := 188901029375122827314251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 59 (v := 207790495306601408169035) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 6370060337018766411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6370060337018766411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6370060337018766411 keys moves eq walked)
end DeltaLeaf6x11
namespace DeltaLeaf6x12
def keys : List Nat := [9252364098535883851, 18898718295577116738635, 37788184227055697593419, 151124979815927182722123, 188903911678884344431691]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 98 (v := 9252364098535883851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 159 (v := 18898718295577116738635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 63 (v := 37788184227055697593419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 8 (v := 151124979815927182722123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 45 (v := 188903911678884344431691) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(768, [(11, 12)])]
theorem walked : RowMask.check 9252364098535883851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9252364098535883851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9252364098535883851 keys moves eq walked)
end DeltaLeaf6x12
namespace DeltaLeaf6x13
def keys : List Nat := [9540594474687595595, 1190132215192098899019, 2370723835909510202443, 3551315456626921505867, 9454273560213978022987, 10634865180931389326411, 11815456801648800629835, 12996048422366211933259, 18899006525953268450379, 20079598146670679753803, 21260189767388091057227, 22440781388105502360651, 28343739491692558877771, 29524331112409970181195, 30704922733127381484619, 31885514353844792788043, 37788472457431849305163, 38969064078149260608587, 40149655698866671912011, 41330247319584083215435, 47233205423171139732555, 48413797043888551035979, 49594388664605962339403, 50774980285323373642827, 56677938388910430159947, 57858530009627841463371, 59039121630345252766795, 60219713251062664070219, 66122671354649720587339, 67303262975367131890763, 68483854596084543194187, 69664446216801954497611, 151125268046303334433867, 152305859667020745737291, 153486451287738157040715, 154667042908455568344139, 160570001012042624861259, 161750592632760036164683, 162931184253477447468107, 164111775874194858771531, 188904199909260496143435, 190084791529977907446859, 191265383150695318750283, 192445974771412730053707, 198348932874999786570827, 199529524495717197874251, 200710116116434609177675, 201890707737152020481099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 122 (v := 9540594474687595595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 98 (v := 1190132215192098899019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 77 (v := 2370723835909510202443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 86 (v := 3551315456626921505867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 93 (v := 9454273560213978022987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 133 (v := 10634865180931389326411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 0 (v := 11815456801648800629835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 58 (v := 12996048422366211933259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 176 (v := 18899006525953268450379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 187 (v := 20079598146670679753803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 29 (v := 21260189767388091057227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 164 (v := 22440781388105502360651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 56 (v := 28343739491692558877771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 124 (v := 29524331112409970181195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 155 (v := 30704922733127381484619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 163 (v := 31885514353844792788043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 85 (v := 37788472457431849305163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 66 (v := 38969064078149260608587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 168 (v := 40149655698866671912011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 140 (v := 41330247319584083215435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 129 (v := 47233205423171139732555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 81 (v := 48413797043888551035979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 169 (v := 49594388664605962339403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 95 (v := 50774980285323373642827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 12 (v := 56677938388910430159947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 55 (v := 57858530009627841463371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 51 (v := 59039121630345252766795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 184 (v := 60219713251062664070219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 148 (v := 66122671354649720587339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 83 (v := 67303262975367131890763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 28 (v := 68483854596084543194187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 161 (v := 69664446216801954497611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 30 (v := 151125268046303334433867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 160 (v := 152305859667020745737291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 188 (v := 153486451287738157040715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 45 (v := 154667042908455568344139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 90 (v := 160570001012042624861259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 152 (v := 161750592632760036164683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 180 (v := 162931184253477447468107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 8 (v := 164111775874194858771531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 66 (v := 188904199909260496143435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 139 (v := 190084791529977907446859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 114 (v := 191265383150695318750283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 72 (v := 192445974771412730053707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 110 (v := 198348932874999786570827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 150 (v := 199529524495717197874251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 55 (v := 200710116116434609177675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 113 (v := 201890707737152020481099) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2656, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9540594474687595595 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9540594474687595595) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9540594474687595595 keys moves eq walked)
end DeltaLeaf6x13
