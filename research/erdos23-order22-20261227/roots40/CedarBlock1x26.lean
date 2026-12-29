import Batch007
import Batch016
import Batch023
import Batch033
import Batch043
import Batch051
import Batch056
import Batch060
import Batch075
import Batch084
import Batch115
import Batch116
import Batch120
import Batch124
import Batch139
import Batch141
import Batch143
import Batch149
import Batch152
import Batch168
import Batch173
import Batch181
import Batch188
import Batch189
import Batch191
import Batch235
import Batch236
import Batch243
import Batch256
import Batch257
import Batch260
import Batch267
import Batch271
import Batch307
import Batch315
import Group00
import Group01
import Group02
import Group03
import Group13
import Group14
import Group17
import Group18
import Group30
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x23
def keys : List Nat := [20780875460383278155, 4743147358330028491851, 9465513841199673705547, 18910246806938964132939, 37799712738417544987723, 47244445704156835415115, 56689178669896125842507, 75578644601374706697291, 80301011084244351910987, 85023377567113997124683, 151136508327289030116427, 160581241293028320543819, 170025974258767610971211, 226694372053203353535563, 236139105018942643962955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 99 (v := 20780875460383278155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 148 (v := 4743147358330028491851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 91 (v := 9465513841199673705547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 94 (v := 18910246806938964132939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 164 (v := 37799712738417544987723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 47 (v := 47244445704156835415115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 125 (v := 56689178669896125842507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 16 (v := 75578644601374706697291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 70 (v := 80301011084244351910987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 170 (v := 85023377567113997124683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 165 (v := 151136508327289030116427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 172 (v := 160581241293028320543819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 149 (v := 170025974258767610971211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 84 (v := 226694372053203353535563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 36 (v := 236139105018942643962955) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(6, 7), (11, 12)]), (448, [(11, 12)]), (576, [(0, 1), (1, 6), (2, 6), (3, 7), (4, 9), (5, 8), (8, 11), (9, 12), (10, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (896, [(6, 7), (11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (2432, [(6, 7), (11, 12)])]
theorem walked : RowMask.check 20780875460383278155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20780875460383278155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20780875460383278155 keys moves eq walked)
end CedarLeaf1x23
namespace CedarLeaf1x24
def keys : List Nat := [21357336212686701643, 1201948956930098005067, 2382540577647509308491, 4743723819082331915339, 7104907060517154522187, 9466090301951977129035, 10646681922669388432459, 11827273543386799735883, 18910823267691267556427, 21272006509126090163275, 37800289199169848411211, 38980880819887259714635, 40161472440604671018059, 47245022164909138838603, 48425613785626550142027, 49606205406343961445451, 56689755130648429265995, 59050938372083251872843, 75579221062127010120779, 76759812682844421424203, 80301587544996655334475, 85023954027866300548171, 86204545648583711851595, 151137084788041333539915, 153498268029476156146763, 160581817753780623967307, 162943000995215446574155, 170026550719519914394699, 172387733960954737001547, 226694948513955656959051, 236139681479694947386443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 115 (v := 21357336212686701643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 145 (v := 1201948956930098005067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 52 (v := 2382540577647509308491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 164 (v := 4743723819082331915339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 31 (v := 7104907060517154522187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 104 (v := 9466090301951977129035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 52 (v := 10646681922669388432459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 31 (v := 11827273543386799735883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 104 (v := 18910823267691267556427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 18 (v := 21272006509126090163275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 178 (v := 37800289199169848411211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 158 (v := 38980880819887259714635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 17 (v := 40161472440604671018059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 59 (v := 47245022164909138838603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 113 (v := 48425613785626550142027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 117 (v := 49606205406343961445451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 131 (v := 56689755130648429265995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 100 (v := 59050938372083251872843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 32 (v := 75579221062127010120779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 112 (v := 76759812682844421424203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 86 (v := 80301587544996655334475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 179 (v := 85023954027866300548171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 50 (v := 86204545648583711851595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 181 (v := 151137084788041333539915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 145 (v := 153498268029476156146763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 185 (v := 160581817753780623967307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 76 (v := 162943000995215446574155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 159 (v := 170026550719519914394699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 57 (v := 172387733960954737001547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 98 (v := 226694948513955656959051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 45 (v := 236139681479694947386443) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(0, 1), (1, 6), (2, 6), (3, 7), (4, 9), (5, 8), (8, 11), (9, 12), (10, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (416, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (1, 6), (2, 6), (3, 7), (4, 9), (5, 8), (8, 11), (9, 12), (10, 12)]), (592, [(0, 1), (1, 6), (2, 6), (3, 7), (4, 9), (5, 8), (8, 11), (9, 12), (10, 12)]), (608, [(0, 1), (1, 6), (2, 6), (3, 7), (4, 9), (5, 8), (8, 11), (9, 12), (10, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (928, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1104, [(0, 1), (1, 6), (2, 6), (3, 7), (4, 9), (5, 8), (8, 11), (9, 12), (10, 12)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(11, 12)]), (2432, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (2464, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)])]
theorem walked : RowMask.check 21357336212686701643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21357336212686701643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21357336212686701643 keys moves eq walked)
end CedarLeaf1x24
namespace CedarLeaf1x25
def keys : List Nat := [21933796964990125131, 2383117038399812731979, 4744300279834635338827, 7105483521269457945675, 9466666762704280552523, 11827850004139103159371, 18911399728443570979915, 21272582969878393586763, 37800865659922151834699, 40162048901356974441547, 47245598625661442262091, 49606781867096264868939, 56690331591400732689483, 59051514832835555296331, 75579797522879313544267, 85024530488618603971659, 151137661248793636963403, 160582394214532927390795, 170027127180272217818187, 226695524974707960382539, 236140257940447250809931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 138 (v := 21933796964990125131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 75 (v := 2383117038399812731979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 180 (v := 4744300279834635338827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 51 (v := 7105483521269457945675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 126 (v := 9466666762704280552523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 52 (v := 11827850004139103159371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 121 (v := 18911399728443570979915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 32 (v := 21272582969878393586763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 5 (v := 37800865659922151834699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 35 (v := 40162048901356974441547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 77 (v := 47245598625661442262091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 134 (v := 49606781867096264868939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 138 (v := 56690331591400732689483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 106 (v := 59051514832835555296331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 55 (v := 75579797522879313544267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 0 (v := 85024530488618603971659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 10 (v := 151137661248793636963403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 13 (v := 160582394214532927390795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 175 (v := 170027127180272217818187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 121 (v := 226695524974707960382539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 58 (v := 236140257940447250809931) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (384, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (416, [(6, 7), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 1), (1, 6), (2, 6), (3, 7), (4, 9), (5, 8), (8, 11), (9, 12), (10, 12)]), (608, [(0, 1), (1, 6), (2, 6), (3, 7), (4, 9), (5, 8), (8, 11), (9, 12), (10, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (896, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (928, [(6, 7), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 9), (11, 12)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)])]
theorem walked : RowMask.check 21933796964990125131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21933796964990125131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21933796964990125131 keys moves eq walked)
end CedarLeaf1x25
namespace CedarLeaf1x26
def keys : List Nat := [22510257717293548619, 1203101878434704852043, 2383693499152116155467, 3564285119869527458891, 38982033741391866561611, 40162625362109277865035, 41343216982826689168459, 75580373983631616967755, 76760965604349028271179, 226696101435460263806027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 49 (v := 22510257717293548619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 54 (v := 1203101878434704852043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 36 (v := 2383693499152116155467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 23 (v := 3564285119869527458891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 50 (v := 38982033741391866561611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 80 (v := 40162625362109277865035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 10 (v := 41343216982826689168459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 78 (v := 75580373983631616967755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 29 (v := 76760965604349028271179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 33 (v := 226696101435460263806027) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (80, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (128, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (160, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (176, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (240, [(11, 12)]), (256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (288, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (384, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (416, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (512, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (592, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (640, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (656, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (672, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (688, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (752, [(11, 12)]), (768, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (800, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (896, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (928, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (1088, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (1104, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (1152, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (1168, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (2048, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (2176, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (2304, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (2432, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (3200, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)])]
theorem walked : RowMask.check 22510257717293548619 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22510257717293548619) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22510257717293548619 keys moves eq walked)
end CedarLeaf1x26
