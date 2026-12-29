import Batch005
import Batch006
import Batch012
import Batch016
import Batch022
import Batch032
import Batch042
import Batch050
import Batch059
import Batch064
import Batch069
import Batch074
import Batch083
import Batch092
import Batch096
import Batch097
import Batch103
import Batch106
import Batch109
import Batch114
import Batch115
import Batch119
import Batch120
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch145
import Batch147
import Batch149
import Batch152
import Batch155
import Batch156
import Batch157
import Batch159
import Batch161
import Batch166
import Batch167
import Batch175
import Batch180
import Batch185
import Batch188
import Batch192
import Batch193
import Batch194
import Batch197
import Batch201
import Batch205
import Batch206
import Batch208
import Batch210
import Batch234
import Batch235
import Batch241
import Batch243
import Batch248
import Batch252
import Batch256
import Batch260
import Batch263
import Batch267
import Batch271
import Batch274
import Batch276
import Batch279
import Batch280
import Batch285
import Batch291
import Batch306
import Batch309
import Batch312
import Batch313
import Batch314
import Batch315
import Batch316
import Batch318
import Batch319
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x13
def keys : List Nat := [13853917296973612107, 9458586883036264039499, 28348052814514844894283, 37792785780254135321675, 47237518745993425749067, 75571717643211297031243, 85016450608950587458635, 151129581369125620450379, 188908513232082782159947, 226687445095039943869515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 163 (v := 13853917296973612107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 88 (v := 9458586883036264039499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 169 (v := 28348052814514844894283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 100 (v := 37792785780254135321675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 76 (v := 47237518745993425749067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 124 (v := 75571717643211297031243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 55 (v := 85016450608950587458635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 58 (v := 151129581369125620450379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 66 (v := 188908513232082782159947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 22 (v := 226687445095039943869515) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(256, [(3, 4), (7, 8)]), (768, [(3, 4), (7, 8)]), (896, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 13853917296973612107 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13853917296973612107) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13853917296973612107 keys moves eq walked)
end EmberLeaf5x13
namespace EmberLeaf5x14
def keys : List Nat := [15006838801580459083, 2376190080236403065931, 4737373321671225672779, 9459739804540870886475, 11820923045975693493323, 14182106287410516100171, 28349205736019451741259, 30710388977454274348107, 33071572218889096954955, 37793938701758742168651, 40155121943193564775499, 42516305184628387382347, 47238671667498032596043, 49599854908932855202891, 51961038150367677809739, 66128137598976613450827, 75572870564715903878219, 77934053806150726485067, 80295237047585549091915, 85017603530455194305611, 87378786771890016912459, 89739970013324839519307, 103907069461933775160395, 151130734290630227297355, 155853100773499872511051, 188909666153587389006923, 193632032636457034220619, 226688598016544550716491, 231410964499414195930187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 29 (v := 15006838801580459083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 91 (v := 2376190080236403065931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 180 (v := 4737373321671225672779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 124 (v := 9459739804540870886475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 135 (v := 11820923045975693493323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 189 (v := 14182106287410516100171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 3 (v := 28349205736019451741259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 34 (v := 30710388977454274348107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 91 (v := 33071572218889096954955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 154 (v := 37793938701758742168651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 97 (v := 40155121943193564775499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 61 (v := 42516305184628387382347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 112 (v := 47238671667498032596043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 49 (v := 49599854908932855202891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 142 (v := 51961038150367677809739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 187 (v := 66128137598976613450827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 171 (v := 75572870564715903878219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 151 (v := 77934053806150726485067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 123 (v := 80295237047585549091915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 76 (v := 85017603530455194305611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 14 (v := 87378786771890016912459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 107 (v := 89739970013324839519307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 146 (v := 103907069461933775160395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 114 (v := 151130734290630227297355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 50 (v := 155853100773499872511051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 116 (v := 188909666153587389006923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 88 (v := 193632032636457034220619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 63 (v := 226688598016544550716491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 8 (v := 231410964499414195930187) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(3, 4), (7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(3, 4), (7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1248, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(3, 4), (7, 8)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(5, 6), (11, 12)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 15006838801580459083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15006838801580459083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15006838801580459083 keys moves eq walked)
end EmberLeaf5x14
namespace EmberLeaf5x15
def keys : List Nat := [17312681810794153035, 2378495923245616759883, 7100862406115261973579, 9462045647550084580427, 11823228888984907187275, 16545595371854552400971, 28351511579028665435211, 30712694820463488042059, 35435061303333133255755, 37796244544767955862603, 40157427786202778469451, 44879794269072423683147, 47240977510507246289995, 49602160751942068896843, 54324527234811714110539, 66130443441985827144779, 68491626683420649751627, 75575176407725117572171, 77936359649159940179019, 82658726132029585392715, 85019909373464407999563, 87381092614899230606411, 92103459097768875820107, 103909375304942988854347, 106270558546377811461195, 151133040133639440991307, 188911971996596602700875, 226690903859553764410443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 97 (v := 17312681810794153035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 133 (v := 2378495923245616759883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 146 (v := 7100862406115261973579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 162 (v := 9462045647550084580427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 159 (v := 11823228888984907187275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 18 (v := 16545595371854552400971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 32 (v := 28351511579028665435211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 54 (v := 30712694820463488042059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 10 (v := 35435061303333133255755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 21 (v := 37796244544767955862603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 129 (v := 40157427786202778469451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 30 (v := 44879794269072423683147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 149 (v := 47240977510507246289995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 69 (v := 49602160751942068896843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 84 (v := 54324527234811714110539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 18 (v := 66130443441985827144779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 55 (v := 68491626683420649751627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 27 (v := 75575176407725117572171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 166 (v := 77936359649159940179019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 136 (v := 82658726132029585392715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 102 (v := 85019909373464407999563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 19 (v := 87381092614899230606411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 173 (v := 92103459097768875820107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 165 (v := 103909375304942988854347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 189 (v := 106270558546377811461195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 170 (v := 151133040133639440991307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 164 (v := 188911971996596602700875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 105 (v := 226690903859553764410443) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(5, 6)]), (352, [(3, 4), (7, 8)]), (448, [(5, 6)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(5, 6)]), (864, [(3, 4), (7, 8)]), (960, [(5, 6)]), (992, [(11, 12)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(5, 6)]), (1376, [(3, 4), (7, 8)]), (1472, [(5, 6)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 17312681810794153035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17312681810794153035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17312681810794153035 keys moves eq walked)
end EmberLeaf5x15
namespace EmberLeaf5x16
def keys : List Nat := [18465603315401000011, 37797397466272562709579, 75576329329229724419147, 151134193055144047838283, 226692056781058371257419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 145 (v := 18465603315401000011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 53 (v := 37797397466272562709579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 72 (v := 75576329329229724419147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 24 (v := 151134193055144047838283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 149 (v := 226692056781058371257419) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18465603315401000011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18465603315401000011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18465603315401000011 keys moves eq walked)
end EmberLeaf5x16
namespace EmberLeaf5x17
def keys : List Nat := [18753833691552711755, 609049644050258363467, 1199345454408964015179, 2379937075126375318603, 7102303557996020532299, 9463486799430843139147, 11824670040865665745995, 16547036523735310959691, 18908219765170133566539, 21269403006604956173387, 25991769489474601387083, 28352952730909423993931, 30714135972344246600779, 35436502455213891814475, 37797685696648714421323, 38387981507007420073035, 38978277317366125724747, 40158868938083537028171, 44881235420953182241867, 47242418662388004848715, 49603601903822827455563, 54325968386692472669259, 56687151628127295276107, 59048334869562117882955, 63770701352431763096651, 66131884593866585703499, 68493067835301408310347, 73215434318171053524043, 75576617559605876130891, 77937800801040698737739, 82660167283910343951435, 85021350525345166558283, 87382533766779989165131, 92104900249649634378827, 94466083491084456985675, 96827266732519279592523, 101549633215388924806219, 103910816456823747413067, 106271999698258570019915, 110994366181128215233611, 151134481285520199550027, 152315072906237610853451, 153495664526955022156875, 158218031009824667370571, 160579214251259489977419, 162940397492694312584267, 167662763975563957797963, 170023947216998780404811, 172385130458433603011659, 177107496941303248225355, 179468680182738070832203, 181829863424172893439051, 186552229907042538652747, 226692345011434522969163, 229053528252869345576011, 233775894735738990789707, 236137077977173813396555, 238498261218608636003403, 243220627701478281217099, 245581810942913103823947, 247942994184347926430795, 252665360667217571644491, 255026543908652394251339, 257387727150087216858187, 262110093632956862071883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 169 (v := 18753833691552711755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 114 (v := 609049644050258363467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 76 (v := 1199345454408964015179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 151 (v := 2379937075126375318603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 162 (v := 7102303557996020532299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 179 (v := 9463486799430843139147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 171 (v := 11824670040865665745995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 30 (v := 16547036523735310959691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 191 (v := 18908219765170133566539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 169 (v := 21269403006604956173387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 180 (v := 25991769489474601387083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 48 (v := 28352952730909423993931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 66 (v := 30714135972344246600779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 21 (v := 35436502455213891814475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 72 (v := 37797685696648714421323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 74 (v := 38387981507007420073035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 111 (v := 38978277317366125724747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 144 (v := 40158868938083537028171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 44 (v := 44881235420953182241867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 165 (v := 47242418662388004848715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 80 (v := 49603601903822827455563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 93 (v := 54325968386692472669259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 87 (v := 56687151628127295276107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 80 (v := 59048334869562117882955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 88 (v := 63770701352431763096651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 30 (v := 66131884593866585703499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 63 (v := 68493067835301408310347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 177 (v := 73215434318171053524043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 95 (v := 75576617559605876130891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 172 (v := 77937800801040698737739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 139 (v := 82660167283910343951435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 117 (v := 85021350525345166558283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 21 (v := 87382533766779989165131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 175 (v := 92104900249649634378827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 137 (v := 94466083491084456985675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 123 (v := 96827266732519279592523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 74 (v := 101549633215388924806219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 176 (v := 103910816456823747413067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 191 (v := 106271999698258570019915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 154 (v := 110994366181128215233611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 48 (v := 151134481285520199550027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 7 (v := 152315072906237610853451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 100 (v := 153495664526955022156875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 5 (v := 158218031009824667370571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 73 (v := 160579214251259489977419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 44 (v := 162940397492694312584267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 144 (v := 167662763975563957797963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 57 (v := 170023947216998780404811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 33 (v := 172385130458433603011659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 142 (v := 177107496941303248225355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 161 (v := 179468680182738070832203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 4 (v := 181829863424172893439051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 135 (v := 186552229907042538652747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 172 (v := 226692345011434522969163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 152 (v := 229053528252869345576011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 83 (v := 233775894735738990789707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 178 (v := 236137077977173813396555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 151 (v := 238498261218608636003403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 113 (v := 243220627701478281217099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 60 (v := 245581810942913103823947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 51 (v := 247942994184347926430795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 57 (v := 252665360667217571644491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 20 (v := 255026543908652394251339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 109 (v := 257387727150087216858187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 185 (v := 262110093632956862071883) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 8), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(11, 12)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (11, 12)]), (120, [(11, 12)]), (144, [(3, 4), (7, 8), (11, 12)]), (176, [(3, 4), (7, 8), (11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 8), (11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (320, [(5, 6)]), (328, [(11, 12)]), (360, [(11, 12)]), (448, [(5, 6)]), (536, [(11, 12)]), (552, [(11, 12)]), (560, [(3, 4), (7, 8), (11, 12)]), (568, [(11, 12)]), (576, [(5, 6)]), (584, [(11, 12)]), (592, [(5, 6)]), (600, [(11, 12)]), (616, [(11, 12)]), (624, [(3, 4), (7, 8), (11, 12)]), (632, [(11, 12)]), (656, [(3, 4), (7, 8), (11, 12)]), (688, [(3, 4), (7, 8), (11, 12)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8), (11, 12)]), (776, [(11, 12)]), (808, [(11, 12)]), (832, [(5, 6)]), (840, [(11, 12)]), (872, [(11, 12)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)]), (2096, [(3, 4), (7, 8), (11, 12)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2160, [(3, 4), (7, 8), (11, 12)]), (2192, [(3, 4), (7, 8), (11, 12)]), (2224, [(3, 4), (7, 8), (11, 12)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2288, [(3, 4), (7, 8), (11, 12)]), (2368, [(5, 6)]), (2496, [(5, 6)]), (3136, [(5, 6)]), (3264, [(5, 6)]), (3392, [(5, 6)]), (3520, [(5, 6)])]
theorem walked : RowMask.check 18753833691552711755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18753833691552711755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18753833691552711755 keys moves eq walked)
end EmberLeaf5x17
