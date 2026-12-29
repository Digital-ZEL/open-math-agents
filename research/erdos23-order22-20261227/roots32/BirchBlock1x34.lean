import Batch007
import Batch008
import Batch009
import Batch010
import Batch011
import Batch017
import Batch023
import Batch024
import Batch034
import Batch043
import Batch051
import Batch052
import Batch053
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
import Batch116
import Batch117
import Batch124
import Batch130
import Batch134
import Batch168
import Batch169
import Batch170
import Batch171
import Batch173
import Batch182
import Batch188
import Batch189
import Batch190
import Batch194
import Batch215
import Batch219
import Batch235
import Batch237
import Batch238
import Batch239
import Batch244
import Batch249
import Batch252
import Batch257
import Batch258
import Batch262
import Batch267
import Batch268
import Batch269
import Batch271
import Batch273
import Batch274
import Batch277
import Batch278
import Batch286
import Batch288
import Batch291
import Batch292
import Batch307
import Batch315
import Group00
import Group01
import Group02
import Group03
import Group05
import Group08
import Group09
import Group10
import Group13
import Group14
import Group15
import Group17
import Group18
import Group19
import Group21
import Group22
import Group23
import Group24
import Group25
import Group27
import Group28
import Group29
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf1x26
def keys : List Nat := [21915951200906183755, 2383099192635728790603, 9466648916940196611147, 18911381882679487038539, 21272565124114309645387, 28356114848418777465931, 75579779677115229602891, 85024512642854520030283, 151137643403029553022027, 160582376368768843449419, 170027109334508133876811, 226695507128943876441163, 236140240094683166868555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 125 (v := 21915951200906183755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 62 (v := 2383099192635728790603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 113 (v := 9466648916940196611147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 110 (v := 18911381882679487038539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 23 (v := 21272565124114309645387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 156 (v := 28356114848418777465931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 42 (v := 75579779677115229602891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 188 (v := 85024512642854520030283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 189 (v := 151137643403029553022027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 0 (v := 160582376368768843449419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 164 (v := 170027109334508133876811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 108 (v := 226695507128943876441163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 54 (v := 236140240094683166868555) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(2432, [(0, 7), (3, 9), (4, 12), (6, 8), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 21915951200906183755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21915951200906183755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21915951200906183755 keys moves eq walked)
end BirchLeaf1x26
namespace BirchLeaf1x27
def keys : List Nat := [36903930760795194443, 75594767656675118613579, 151152631382589442032715]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 183 (v := 36903930760795194443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 66 (v := 75594767656675118613579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 36 (v := 151152631382589442032715) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36903930760795194443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36903930760795194443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36903930760795194443 keys moves eq walked)
end BirchLeaf1x27
namespace BirchLeaf1x28
def keys : List Nat := [37480391513098617931, 1218072012230509921355, 2398663632947921224779, 4759846874382743831627, 7121030115817566438475, 9482213357252389045323, 14204579840122034259019, 18926946322991679472715, 21288129564426502079563, 23649312805861324686411, 26010496047296147293259, 28371679288730969900107, 37816412254470260327499, 40177595495905082934347, 42538778737339905541195, 44899961978774728148043, 75595344117427422037067, 76775935738144833340491, 80317710600297067250763, 85040077083166712464459, 89762443566036357678155, 113374275980384583746635, 118096642463254228960331, 151153207843341745456203, 153514391084776568063051, 155875574326211390669899, 158236757567646213276747, 160597940809081035883595, 165320307291950681097291, 170042673774820326310987, 172403857016255148917835, 174765040257689971524683, 177126223499124794131531, 179487406740559616738379, 188932139706298907165771, 191293322947733729772619, 193654506189168552379467, 196015689430603374986315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 37 (v := 37480391513098617931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 40 (v := 1218072012230509921355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 20 (v := 2398663632947921224779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 130 (v := 4759846874382743831627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 132 (v := 7121030115817566438475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 96 (v := 9482213357252389045323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 170 (v := 14204579840122034259019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 122 (v := 18926946322991679472715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 118 (v := 21288129564426502079563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 106 (v := 23649312805861324686411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 48 (v := 26010496047296147293259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 104 (v := 28371679288730969900107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 188 (v := 37816412254470260327499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 131 (v := 40177595495905082934347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 119 (v := 42538778737339905541195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 139 (v := 44899961978774728148043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 94 (v := 75595344117427422037067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 155 (v := 76775935738144833340491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 30 (v := 80317710600297067250763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 107 (v := 85040077083166712464459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 22 (v := 89762443566036357678155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 21 (v := 113374275980384583746635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 161 (v := 118096642463254228960331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 82 (v := 151153207843341745456203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 12 (v := 153514391084776568063051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 35 (v := 155875574326211390669899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 68 (v := 158236757567646213276747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 76 (v := 160597940809081035883595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 136 (v := 165320307291950681097291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 97 (v := 170042673774820326310987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 78 (v := 172403857016255148917835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 119 (v := 174765040257689971524683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 160 (v := 177126223499124794131531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 102 (v := 179487406740559616738379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 4 (v := 188932139706298907165771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 178 (v := 191293322947733729772619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 122 (v := 193654506189168552379467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 156 (v := 196015689430603374986315) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (400, [(11, 12)]), (448, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1168, [(11, 12)]), (2496, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37480391513098617931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37480391513098617931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37480391513098617931 keys moves eq walked)
end BirchLeaf1x28
namespace BirchLeaf1x29
def keys : List Nat := [39209773770008888395, 9483942739509299315787, 18928675705248589743179, 28373408670987880170571, 37818141636727170597963, 75597073499684332307531, 85041806465423622734923, 113376005362641494017099, 151154937225598655726667, 160599670191337946154059, 170044403157077236581451, 179489136122816527008843, 188933869088555817436235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 114 (v := 39209773770008888395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 150 (v := 9483942739509299315787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 179 (v := 18928675705248589743179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 149 (v := 28373408670987880170571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 52 (v := 37818141636727170597963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 148 (v := 75597073499684332307531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 139 (v := 85041806465423622734923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 59 (v := 113376005362641494017099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 157 (v := 151154937225598655726667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 126 (v := 160599670191337946154059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 153 (v := 170044403157077236581451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 142 (v := 179489136122816527008843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 57 (v := 188933869088555817436235) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 39209773770008888395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39209773770008888395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39209773770008888395 keys moves eq walked)
end BirchLeaf1x29
namespace BirchLeaf1x30
def keys : List Nat := [41515616779222582347, 18930981548257803437131, 37820447479736384291915, 75599379342693546001483, 113378311205650707711051, 151157243068607869420619, 170046709000086450275403, 188936174931565031130187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 12 (v := 41515616779222582347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 58 (v := 18930981548257803437131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 122 (v := 37820447479736384291915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 15 (v := 75599379342693546001483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 100 (v := 113378311205650707711051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 52 (v := 151157243068607869420619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 29 (v := 170046709000086450275403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 123 (v := 188936174931565031130187) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 41515616779222582347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41515616779222582347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41515616779222582347 keys moves eq walked)
end BirchLeaf1x30
namespace BirchLeaf1x31
def keys : List Nat := [42092077531526005835, 1222683698248937309259, 2403275318966348612683, 4764458560401171219531, 7125641801835993826379, 18931558009010106860619, 20112149629727518164043, 21292741250444929467467, 23653924491879752074315, 26015107733314574681163, 37821023940488687715403, 40182207181923510322251, 42543390423358332929099, 44904573664793155535947, 75599955803445849424971, 76780547424163260728395, 80322322286315494638667, 113378887666403011134539, 118101254149272656348235, 151157819529360172844107, 153519002770794995450955, 155880186012229818057803, 158241369253664640664651, 170047285460838753698891, 172408468702273576305739, 174769651943708398912587, 188936751392317334553675, 191297934633752157160523, 193659117875186979767371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 63 (v := 42092077531526005835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 67 (v := 1222683698248937309259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 49 (v := 2403275318966348612683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 92 (v := 4764458560401171219531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 16 (v := 7125641801835993826379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 80 (v := 18931558009010106860619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 23 (v := 20112149629727518164043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 61 (v := 21292741250444929467467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 28 (v := 23653924491879752074315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 79 (v := 26015107733314574681163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 12 (v := 37821023940488687715403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 89 (v := 40182207181923510322251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 53 (v := 42543390423358332929099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 7 (v := 44904573664793155535947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 88 (v := 75599955803445849424971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 36 (v := 76780547424163260728395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 26 (v := 80322322286315494638667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 78 (v := 113378887666403011134539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 31 (v := 118101254149272656348235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 49 (v := 151157819529360172844107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 30 (v := 153519002770794995450955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 1 (v := 155880186012229818057803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 57 (v := 158241369253664640664651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 17 (v := 170047285460838753698891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 47 (v := 172408468702273576305739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 73 (v := 174769651943708398912587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 84 (v := 188936751392317334553675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 11 (v := 191297934633752157160523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 42 (v := 193659117875186979767371) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (304, [(11, 12)])]
theorem walked : RowMask.check 42092077531526005835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42092077531526005835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42092077531526005835 keys moves eq walked)
end BirchLeaf1x31
namespace BirchLeaf1x32
def keys : List Nat := [43821459788436276299, 18933287391267017131083, 37822753322745597985867, 75601685185702759695435, 113380617048659921405003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 46 (v := 43821459788436276299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 90 (v := 18933287391267017131083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 151 (v := 37822753322745597985867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 48 (v := 75601685185702759695435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 122 (v := 113380617048659921405003) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(2048, [(0, 6), (5, 11)]), (2304, [(0, 6), (5, 11)]), (2560, [(0, 6), (5, 11)])]
theorem walked : RowMask.check 43821459788436276299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43821459788436276299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43821459788436276299 keys moves eq walked)
end BirchLeaf1x32
namespace BirchLeaf1x33
def keys : List Nat := [55350674834504746059, 75613214400748828165195, 151171078126663151584331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 19 (v := 55350674834504746059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 170 (v := 75613214400748828165195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 47 (v := 151171078126663151584331) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55350674834504746059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55350674834504746059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55350674834504746059 keys moves eq walked)
end BirchLeaf1x33
namespace BirchLeaf1x34
def keys : List Nat := [57656517843718440011, 9502389483583008867403, 18947122449322299294795, 28391855415061589722187, 75615520243758041859147, 85060253209497332286539, 151173383969672365278283, 160618116935411655705675, 170062849901150946133067, 179507582866890236560459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 63 (v := 57656517843718440011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 171 (v := 9502389483583008867403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 21 (v := 18947122449322299294795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 125 (v := 28391855415061589722187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 2 (v := 75615520243758041859147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 70 (v := 85060253209497332286539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 90 (v := 151173383969672365278283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 65 (v := 160618116935411655705675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 91 (v := 170062849901150946133067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 13 (v := 179507582866890236560459) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 57656517843718440011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57656517843718440011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57656517843718440011 keys moves eq walked)
end BirchLeaf1x34
