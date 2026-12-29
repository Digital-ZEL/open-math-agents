import Batch001
import Batch012
import Batch013
import Batch019
import Batch026
import Batch029
import Batch036
import Batch037
import Batch040
import Batch045
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch118
import Batch121
import Batch126
import Batch132
import Batch136
import Batch142
import Batch144
import Batch146
import Batch155
import Batch156
import Batch158
import Batch160
import Batch161
import Batch162
import Batch163
import Batch171
import Batch186
import Batch190
import Batch205
import Batch208
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch253
import Batch254
import Batch258
import Batch261
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch290
import Batch293
import Batch296
import Batch300
import Batch301
import Batch302
import Batch308
import Batch313
import Batch315
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x3
def keys : List Nat := [1174596593429546059, 2362357838028252152907, 4723541079463074759755, 9445907562332719973451, 28335373493811300828235, 37780106459550591255627, 47224839425289881683019, 66114305356768462537803, 75559038322507752965195, 85003771288247043392587, 103893237219725624247371, 151116902048422076384331, 155839268531291721598027, 160561635014161366811723, 179451100945639947666507, 188895833911379238093899, 198340566877118528521291, 217230032808597109376075, 226674765774336399803467, 236119498740075690230859, 255008964671554271085643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 33 (v := 1174596593429546059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 29 (v := 2362357838028252152907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 101 (v := 4723541079463074759755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 18 (v := 9445907562332719973451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 84 (v := 28335373493811300828235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 105 (v := 37780106459550591255627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 3 (v := 47224839425289881683019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 183 (v := 66114305356768462537803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 164 (v := 75559038322507752965195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 171 (v := 85003771288247043392587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 144 (v := 103893237219725624247371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 160 (v := 151116902048422076384331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 75 (v := 155839268531291721598027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 178 (v := 160561635014161366811723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 114 (v := 179451100945639947666507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 108 (v := 188895833911379238093899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 99 (v := 198340566877118528521291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 50 (v := 217230032808597109376075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 78 (v := 226674765774336399803467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 174 (v := 236119498740075690230859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 109 (v := 255008964671554271085643) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (576, [(5, 6), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(11, 12)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (2240, [(5, 6), (11, 12)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2496, [(5, 6), (11, 12)]), (2624, [(5, 6), (11, 12)]), (2752, [(5, 6), (11, 12)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3008, [(5, 6), (11, 12)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 1174596593429546059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1174596593429546059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1174596593429546059 keys moves eq walked)
end DeltaLeaf7x3
namespace DeltaLeaf7x4
def keys : List Nat := [1462826969581257803, 591758637328286909515, 1182054447686992561227, 2362646068404403864651, 3543237689121815168075, 4723829309839226471499, 5314125120197932123211, 5904420930556637774923, 7085012551274049078347, 8265604171991460381771, 9446195792708871685195, 10626787413426282988619, 11807379034143694292043, 12987970654861105595467, 14168562275578516898891, 15349153896295928202315, 16529745517013339505739, 17710337137730750809163, 28335661724187452539979, 29516253344904863843403, 30696844965622275146827, 31877436586339686450251, 33058028207057097753675, 34238619827774509057099, 35419211448491920360523, 36599803069209331663947, 37780394689926742967371, 38370690500285448619083, 40141577931361565574219, 42502761172796388181067, 44863944414231210787915, 47225127655666033394763, 49586310897100856001611, 51947494138535678608459, 54308677379970501215307, 66114593587144614249547, 68475776828579436856395, 70836960070014259463243, 73198143311449082070091, 75559326552883904676939, 76739918173601315980363, 85004059518623195104331, 86184651139340606407755, 103893525450101775959115, 105074117070819187262539, 151117190278798228096075, 152297781899515639399499, 155839556761667873309771, 157020148382385284613195, 160561923244537518523467, 161742514865254929826891, 165284289727407163737163, 166464881348124575040587, 179451389176016099378251, 180631980796733510681675, 184173755658885744591947, 185354347279603155895371, 188896122141755389805643, 193618488624625035019339, 198340855107494680233035, 203063221590364325446731, 217230321038973261087819, 221952687521842906301515, 226675054004712551515211, 227855645625429962818635, 236119786970451841942603, 237300378591169253246027, 255009252901930422797387, 256189844522647834100811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 70 (v := 1462826969581257803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 14 (v := 591758637328286909515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 164 (v := 1182054447686992561227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 63 (v := 2362646068404403864651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 67 (v := 3543237689121815168075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 137 (v := 4723829309839226471499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 63 (v := 5314125120197932123211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 17 (v := 5904420930556637774923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 92 (v := 7085012551274049078347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 22 (v := 8265604171991460381771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 50 (v := 9446195792708871685195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 147 (v := 10626787413426282988619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 85 (v := 11807379034143694292043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 156 (v := 12987970654861105595467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 109 (v := 14168562275578516898891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 142 (v := 15349153896295928202315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 27 (v := 16529745517013339505739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 9 (v := 17710337137730750809163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 112 (v := 28335661724187452539979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 17 (v := 29516253344904863843403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 160 (v := 30696844965622275146827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 110 (v := 31877436586339686450251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 134 (v := 33058028207057097753675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 119 (v := 34238619827774509057099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 105 (v := 35419211448491920360523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 114 (v := 36599803069209331663947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 136 (v := 37780394689926742967371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 179 (v := 38370690500285448619083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 118 (v := 40141577931361565574219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 151 (v := 42502761172796388181067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 187 (v := 44863944414231210787915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 28 (v := 47225127655666033394763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 13 (v := 49586310897100856001611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 182 (v := 51947494138535678608459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 188 (v := 54308677379970501215307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 4 (v := 66114593587144614249547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 141 (v := 68475776828579436856395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 21 (v := 70836960070014259463243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 111 (v := 73198143311449082070091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 1 (v := 75559326552883904676939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 154 (v := 76739918173601315980363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 186 (v := 85004059518623195104331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 136 (v := 86184651139340606407755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 156 (v := 103893525450101775959115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 57 (v := 105074117070819187262539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 5 (v := 151117190278798228096075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 66 (v := 152297781899515639399499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 111 (v := 155839556761667873309771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 38 (v := 157020148382385284613195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 18 (v := 160561923244537518523467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 121 (v := 161742514865254929826891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 158 (v := 165284289727407163737163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 20 (v := 166464881348124575040587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 142 (v := 179451389176016099378251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 44 (v := 180631980796733510681675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 183 (v := 184173755658885744591947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 90 (v := 185354347279603155895371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 139 (v := 188896122141755389805643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 22 (v := 193618488624625035019339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 124 (v := 198340855107494680233035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 176 (v := 203063221590364325446731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 63 (v := 217230321038973261087819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 89 (v := 221952687521842906301515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 106 (v := 226675054004712551515211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 137 (v := 227855645625429962818635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 189 (v := 236119786970451841942603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 96 (v := 237300378591169253246027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 121 (v := 255009252901930422797387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 86 (v := 256189844522647834100811) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (584, [(5, 6), (11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3344, [(7, 8)])]
theorem walked : RowMask.check 1462826969581257803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1462826969581257803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1462826969581257803 keys moves eq walked)
end DeltaLeaf7x4
