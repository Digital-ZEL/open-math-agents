import Batch007
import Batch008
import Batch009
import Batch012
import Batch016
import Batch017
import Batch023
import Batch024
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch052
import Batch060
import Batch065
import Batch075
import Batch076
import Batch078
import Batch080
import Batch089
import Batch091
import Batch098
import Batch116
import Batch117
import Batch119
import Batch120
import Batch124
import Batch125
import Batch130
import Batch132
import Batch134
import Batch135
import Batch140
import Batch144
import Batch168
import Batch173
import Batch181
import Batch184
import Batch198
import Batch200
import Batch203
import Batch204
import Batch236
import Batch237
import Batch241
import Batch243
import Batch244
import Batch245
import Batch248
import Batch249
import Batch250
import Batch252
import Batch253
import Batch257
import Batch260
import Batch268
import Batch270
import Batch273
import Batch274
import Batch277
import Batch286
import Batch288
import Batch291
import Batch292
import Batch295
import Batch307
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x33
def keys : List Nat := [23082373341394699339, 18912548304819975554123, 37802014236298556408907, 75580946099255718118475, 94470412030734298973259, 151138809825170041537611, 170028275756648622392395, 226696673551084364956747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 179 (v := 23082373341394699339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 158 (v := 18912548304819975554123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 37 (v := 37802014236298556408907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 93 (v := 75580946099255718118475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 40 (v := 94470412030734298973259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 48 (v := 151138809825170041537611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 16 (v := 170028275756648622392395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 156 (v := 226696673551084364956747) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(3328, [(0, 10), (1, 9), (2, 12), (3, 5), (4, 7), (6, 8), (7, 11), (8, 12), (9, 10)])]
theorem walked : RowMask.check 23082373341394699339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23082373341394699339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23082373341394699339 keys moves eq walked)
end EmberLeaf0x33
namespace EmberLeaf0x34
def keys : List Nat := [23370603717546411083, 613666414076252062795, 1203962224434957714507, 2384553845152369017931, 3565145465869780321355, 4745737086587191624779, 5926328707304602928203, 7106920328022014231627, 8287511948739425535051, 18912836535196127265867, 19503132345554832917579, 20093428155913538569291, 23635203018065772479563, 24815794638783183782987, 37802302466674708120651, 38392598277033413772363, 38982894087392119424075, 40163485708109530727499, 41344077328826942030923, 42524668949544353334347, 43705260570261764637771, 44885852190979175941195, 46066443811696587244619, 75581234329631869830219, 76761825950349281133643, 80303600812501515043915, 81484192433218926347339, 94470700261110450685003, 95651291881827861988427, 99193066743980095898699, 100373658364697507202123, 151139098055546193249355, 152319689676263604552779, 153500281296981015856203, 154680872917698427159627, 155861464538415838463051, 157042056159133249766475, 158222647779850661069899, 159403239400568072373323, 170028563987024774104139, 171209155607742185407563, 174750930469894419317835, 175931522090611830621259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 189 (v := 23370603717546411083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 160 (v := 613666414076252062795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 164 (v := 1203962224434957714507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 92 (v := 2384553845152369017931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 35 (v := 3565145465869780321355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 3 (v := 4745737086587191624779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 8 (v := 5926328707304602928203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 67 (v := 7106920328022014231627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 27 (v := 8287511948739425535051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 168 (v := 18912836535196127265867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 136 (v := 19503132345554832917579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 105 (v := 20093428155913538569291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 26 (v := 23635203018065772479563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 70 (v := 24815794638783183782987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 44 (v := 37802302466674708120651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 111 (v := 38392598277033413772363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 167 (v := 38982894087392119424075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 49 (v := 40163485708109530727499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 187 (v := 41344077328826942030923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 28 (v := 42524668949544353334347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 90 (v := 43705260570261764637771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 107 (v := 44885852190979175941195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 94 (v := 46066443811696587244619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 101 (v := 75581234329631869830219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 119 (v := 76761825950349281133643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 113 (v := 80303600812501515043915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 86 (v := 81484192433218926347339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 44 (v := 94470700261110450685003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 97 (v := 95651291881827861988427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 157 (v := 99193066743980095898699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 177 (v := 100373658364697507202123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 58 (v := 151139098055546193249355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 51 (v := 152319689676263604552779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 154 (v := 153500281296981015856203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 84 (v := 154680872917698427159627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 156 (v := 155861464538415838463051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 146 (v := 157042056159133249766475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 38 (v := 158222647779850661069899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 29 (v := 159403239400568072373323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 25 (v := 170028563987024774104139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 45 (v := 171209155607742185407563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 85 (v := 174750930469894419317835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 48 (v := 175931522090611830621259) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (280, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (3072, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3088, [(0, 7), (1, 10), (2, 11), (3, 11), (5, 10), (6, 9), (7, 12), (8, 11), (9, 12), (11, 12)]), (3136, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3152, [(0, 7), (1, 10), (2, 11), (3, 11), (5, 10), (6, 9), (7, 12), (8, 11), (9, 12), (11, 12)]), (3328, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3344, [(0, 7), (1, 10), (2, 11), (3, 11), (5, 10), (6, 9), (7, 12), (8, 11), (9, 12), (11, 12)]), (3392, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3408, [(0, 7), (1, 10), (2, 11), (3, 11), (5, 10), (6, 9), (7, 12), (8, 11), (9, 12), (11, 12)])]
theorem walked : RowMask.check 23370603717546411083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23370603717546411083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23370603717546411083 keys moves eq walked)
end EmberLeaf0x34
namespace EmberLeaf0x35
def keys : List Nat := [24235294846001546315, 2385418536280824153163, 4746601777715646760011, 18913701226324582401099, 23636067709194227614795, 37803167157803163255883, 42525533640672808469579, 75582099020760324965451, 80304465503629970179147, 151139962746674648384587, 155862329229544293598283, 170029428678153229239371, 174751795161022874453067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 21 (v := 24235294846001546315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 116 (v := 2385418536280824153163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 24 (v := 4746601777715646760011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 191 (v := 18913701226324582401099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 45 (v := 23636067709194227614795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 62 (v := 37803167157803163255883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 44 (v := 42525533640672808469579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 120 (v := 75582099020760324965451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 129 (v := 80304465503629970179147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 80 (v := 151139962746674648384587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 176 (v := 155862329229544293598283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 47 (v := 170029428678153229239371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 103 (v := 174751795161022874453067) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (544, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (608, [(11, 12)]), (1280, [(0, 10), (1, 5), (2, 9), (3, 7), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (11, 12)]), (1344, [(0, 10), (1, 5), (2, 9), (3, 7), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (11, 12)]), (3072, [(0, 10), (1, 5), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10)]), (3136, [(0, 10), (1, 5), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10)]), (3328, [(0, 10), (1, 5), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10)]), (3392, [(0, 10), (1, 5), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10)])]
theorem walked : RowMask.check 24235294846001546315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24235294846001546315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24235294846001546315 keys moves eq walked)
end EmberLeaf0x35
namespace EmberLeaf0x36
def keys : List Nat := [24523525222153258059, 614819335580858909771, 1205115145939564561483, 4746890008091798471755, 5927481628809209775179, 18913989456700734112843, 19504285267059439764555, 20094581077418145416267, 23636355939570379326539, 24816947560287790629963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 26 (v := 24523525222153258059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 163 (v := 614819335580858909771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 173 (v := 1205115145939564561483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 28 (v := 4746890008091798471755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 11 (v := 5927481628809209775179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 4 (v := 18913989456700734112843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 139 (v := 19504285267059439764555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 111 (v := 20094581077418145416267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 48 (v := 23636355939570379326539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 72 (v := 24816947560287790629963) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(0, 5), (1, 10), (2, 11), (3, 5), (4, 8), (5, 12), (6, 12), (7, 9), (8, 9), (9, 10), (10, 11)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (48, [(0, 5), (1, 10), (2, 11), (3, 5), (4, 8), (5, 12), (6, 12), (7, 9), (8, 9), (9, 10), (10, 11)]), (56, [(11, 12)]), (96, [(0, 5), (1, 10), (2, 11), (3, 5), (4, 8), (5, 12), (6, 12), (7, 9), (8, 9), (9, 10), (10, 11)]), (112, [(0, 5), (1, 10), (2, 11), (3, 5), (4, 8), (5, 12), (6, 12), (7, 9), (8, 9), (9, 10), (10, 11)]), (280, [(11, 12)]), (512, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 12), (8, 11)]), (520, [(0, 3), (1, 10), (2, 11), (4, 12), (5, 6), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (528, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 12), (8, 11)]), (536, [(11, 12)]), (544, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (560, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (568, [(11, 12)]), (576, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 12), (8, 11)]), (592, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 12), (8, 11)]), (608, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (624, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (1024, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1040, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1088, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1104, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1280, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1296, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1344, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1360, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (2048, [(10, 11)]), (2064, [(10, 11)]), (2112, [(10, 11)]), (2128, [(10, 11)]), (2304, [(10, 11)]), (2320, [(10, 11)]), (2368, [(10, 11)]), (2384, [(10, 11)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3088, [(0, 7), (1, 10), (2, 11), (3, 11), (5, 10), (6, 9), (7, 12), (8, 11), (9, 12), (11, 12)]), (3136, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3152, [(0, 7), (1, 10), (2, 11), (3, 11), (5, 10), (6, 9), (7, 12), (8, 11), (9, 12), (11, 12)]), (3328, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3344, [(0, 7), (1, 10), (2, 11), (3, 11), (5, 10), (6, 9), (7, 12), (8, 11), (9, 12), (11, 12)]), (3392, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)])]
theorem walked : RowMask.check 24523525222153258059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24523525222153258059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24523525222153258059 keys moves eq walked)
end EmberLeaf0x36
namespace EmberLeaf0x37
def keys : List Nat := [36917431396676863051, 151152644883225323701323]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 6 (v := 36917431396676863051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 51 (v := 151152644883225323701323) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36917431396676863051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36917431396676863051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36917431396676863051 keys moves eq walked)
end EmberLeaf0x37
namespace EmberLeaf0x38
def keys : List Nat := [37493892148980286539, 1218085512866391589963, 2398677133583802893387, 4759860375018625500235, 7121043616453448107083, 9482226857888270713931, 11843410099323093320779, 14204593340757915927627, 18926959823627561141323, 23649326306497206355019, 28371692789366851568715, 37816425755106141996107, 40177608996540964602955, 42538792237975787209803, 44899975479410609816651, 47261158720845432423499, 49622341962280255030347, 151153221343977627124811, 153514404585412449731659, 155875587826847272338507, 158236771068282094945355, 160597954309716917552203, 162959137551151740159051, 170042687275456207979595, 174765053758325853193291, 179487420241195498406987, 188932153206934788834379, 191293336448369611441227, 193654519689804434048075, 196015702931239256654923, 198376886172674079261771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 47 (v := 37493892148980286539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 50 (v := 1218085512866391589963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 30 (v := 2398677133583802893387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 139 (v := 4759860375018625500235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 142 (v := 7121043616453448107083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 106 (v := 9482226857888270713931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 152 (v := 11843410099323093320779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 175 (v := 14204593340757915927627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 131 (v := 18926959823627561141323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 115 (v := 23649326306497206355019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 111 (v := 28371692789366851568715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 6 (v := 37816425755106141996107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 139 (v := 40177608996540964602955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 128 (v := 42538792237975787209803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 147 (v := 44899975479410609816651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 8 (v := 47261158720845432423499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 9 (v := 49622341962280255030347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 92 (v := 151153221343977627124811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 22 (v := 153514404585412449731659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 44 (v := 155875587826847272338507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 78 (v := 158236771068282094945355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 84 (v := 160597954309716917552203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 111 (v := 162959137551151740159051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 106 (v := 170042687275456207979595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 128 (v := 174765053758325853193291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 106 (v := 179487420241195498406987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 14 (v := 188932153206934788834379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 186 (v := 191293336448369611441227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 131 (v := 193654519689804434048075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 164 (v := 196015702931239256654923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 53 (v := 198376886172674079261771) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (1, 2), (3, 12), (5, 10), (8, 9)]), (272, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (528, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2720, [(0, 7), (1, 10), (2, 12), (3, 12), (5, 10), (6, 9), (7, 11), (8, 10), (9, 11), (10, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 37493892148980286539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37493892148980286539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37493892148980286539 keys moves eq walked)
end EmberLeaf0x38
