import Batch002
import Batch012
import Batch014
import Batch019
import Batch025
import Batch026
import Batch030
import Batch041
import Batch044
import Batch045
import Batch048
import Batch055
import Batch057
import Batch058
import Batch061
import Batch063
import Batch068
import Batch070
import Batch095
import Batch100
import Batch102
import Batch104
import Batch106
import Batch108
import Batch109
import Batch111
import Batch119
import Batch121
import Batch122
import Batch125
import Batch127
import Batch133
import Batch135
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch178
import Batch187
import Batch193
import Batch206
import Batch209
import Batch211
import Batch218
import Batch221
import Batch223
import Batch226
import Batch228
import Batch231
import Batch242
import Batch254
import Batch259
import Batch276
import Batch278
import Batch282
import Batch288
import Batch294
import Batch296
import Batch300
import Batch301
import Batch303
import Batch314
import Batch320
import Batch322
import Batch323
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x11
def keys : List Nat := [3172505978121782347, 593468316336827434059, 1183764126695533085771, 2364355747412944389195, 2954651557771650040907, 3544947368130355692619, 7086722230282589602891, 7677018040641295254603, 8267313851000000906315, 9447905471717412209739, 10628497092434823513163, 11809088713152234816587, 12989680333869646120011, 16531455196021880030283, 17712046816739291333707, 28337371403195993064523, 29517963023913404367947, 30698554644630815671371, 31879146265348226974795, 35420921127500460885067, 36601512748217872188491, 37782104368935283491915, 38372400179293989143627, 40143287610370106098763, 40733583420728811750475, 44865654093239751312459, 45455949903598456964171, 47226837334674573919307, 49588020576109396526155, 54310387058979041739851, 66116303266153154774091, 68477486507587977380939, 73199852990457622594635, 75561036231892445201483, 85005769197631735628875, 103895235129110316483659, 113339968094849606911051, 122784701060588897338443, 141674166992067478193227, 153480083199241591227467, 162924816164980881654859, 181814282096459462509643, 191259015062198752937035, 200703748027938043364427, 219593213959416624219211, 226676763683721092039755, 236121496649460382467147, 255010962580938963321931, 264455695546678253749323, 273900428512417544176715, 292789894443896125031499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 60 (v := 3172505978121782347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 45 (v := 593468316336827434059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 94 (v := 1183764126695533085771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 172 (v := 2364355747412944389195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 114 (v := 2954651557771650040907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 139 (v := 3544947368130355692619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 2 (v := 7086722230282589602891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 120 (v := 7677018040641295254603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 51 (v := 8267313851000000906315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 16 (v := 9447905471717412209739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 22 (v := 10628497092434823513163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 181 (v := 11809088713152234816587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 178 (v := 12989680333869646120011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 78 (v := 16531455196021880030283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 28 (v := 17712046816739291333707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 50 (v := 28337371403195993064523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 65 (v := 29517963023913404367947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 34 (v := 30698554644630815671371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 129 (v := 31879146265348226974795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 139 (v := 35420921127500460885067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 130 (v := 36601512748217872188491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 93 (v := 37782104368935283491915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 13 (v := 38372400179293989143627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 187 (v := 40143287610370106098763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 56 (v := 40733583420728811750475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 50 (v := 44865654093239751312459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 23 (v := 45455949903598456964171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 135 (v := 47226837334674573919307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 70 (v := 49588020576109396526155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 23 (v := 54310387058979041739851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 61 (v := 66116303266153154774091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 172 (v := 68477486507587977380939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 134 (v := 73199852990457622594635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 149 (v := 75561036231892445201483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 61 (v := 85005769197631735628875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 17 (v := 103895235129110316483659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 174 (v := 113339968094849606911051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 36 (v := 122784701060588897338443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 122 (v := 141674166992067478193227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 91 (v := 153480083199241591227467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 157 (v := 162924816164980881654859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 185 (v := 181814282096459462509643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 57 (v := 191259015062198752937035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 43 (v := 200703748027938043364427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 34 (v := 219593213959416624219211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 61 (v := 226676763683721092039755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 64 (v := 236121496649460382467147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 174 (v := 255010962580938963321931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 187 (v := 264455695546678253749323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 125 (v := 273900428512417544176715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 27 (v := 292789894443896125031499) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6), (10, 11)]), (72, [(5, 6), (10, 11)]), (80, [(5, 6), (10, 11)]), (88, [(5, 6), (10, 11)]), (120, [(11, 12)]), (192, [(5, 6), (10, 11)]), (208, [(5, 6), (10, 11)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6), (10, 11)]), (464, [(5, 6), (10, 11)]), (576, [(5, 6), (10, 11)]), (584, [(5, 6), (10, 11)]), (704, [(5, 6), (10, 11)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6), (10, 11)]), (1088, [(5, 6), (10, 11)]), (1216, [(5, 6), (10, 11)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1472, [(5, 6), (10, 11)]), (1600, [(5, 6), (10, 11)]), (1728, [(5, 6), (10, 11)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(5, 6), (10, 11)]), (2048, [(5, 6), (10, 11)]), (2176, [(5, 6), (10, 11)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2432, [(5, 6), (10, 11)]), (2560, [(5, 6), (10, 11)]), (2688, [(5, 6), (10, 11)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2944, [(5, 6), (10, 11)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3172505978121782347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3172505978121782347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3172505978121782347 keys moves eq walked)
end FjordLeaf3x11
namespace FjordLeaf3x12
def keys : List Nat := [3460736354273494091, 2364643977789096100939, 4725827219223918707787, 7087010460658741314635, 9448193702093563921483, 11809376943528386528331, 14170560184963209135179, 28337659633572144776267, 30698842875006967383115, 33060026116441789989963, 37782392599311435203659, 40143575840746257810507, 42504759082181080417355, 47227125565050725631051, 49588308806485548237899, 51949492047920370844747, 66116591496529306485835, 68477774737964129092683, 70838957979398951699531, 75561324462268596913227, 80283690945138242126923, 85006057428007887340619, 89728423910877532554315, 103895523359486468195403, 108617889842356113409099, 113340256325225758622795, 118062622808095403836491, 122784989290965049050187, 127507355773834694263883, 141674455222443629904971, 146396821705313275118667, 151119188188182920332363, 160563921153922210759755, 179453387085400791614539, 188898120051140082041931, 198342853016879372469323, 217232318948357953324107, 226677051914097243751499, 236121784879836534178891, 255011250811315115033675, 264455983777054405461067, 273900716742793695888459, 292790182674272276743243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 77 (v := 3460736354273494091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 189 (v := 2364643977789096100939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 120 (v := 4725827219223918707787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 16 (v := 7087010460658741314635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 31 (v := 9448193702093563921483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 4 (v := 11809376943528386528331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 187 (v := 14170560184963209135179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 64 (v := 28337659633572144776267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 44 (v := 30698842875006967383115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 0 (v := 33060026116441789989963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 103 (v := 37782392599311435203659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 2 (v := 40143575840746257810507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 63 (v := 42504759082181080417355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 144 (v := 47227125565050725631051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 77 (v := 49588308806485548237899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 37 (v := 51949492047920370844747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 68 (v := 66116591496529306485835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 177 (v := 68477774737964129092683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 65 (v := 70838957979398951699531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 162 (v := 75561324462268596913227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 135 (v := 80283690945138242126923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 73 (v := 85006057428007887340619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 32 (v := 89728423910877532554315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 28 (v := 103895523359486468195403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 125 (v := 108617889842356113409099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 182 (v := 113340256325225758622795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 35 (v := 118062622808095403836491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 42 (v := 122784989290965049050187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 139 (v := 127507355773834694263883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 127 (v := 141674455222443629904971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 9 (v := 146396821705313275118667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 4 (v := 151119188188182920332363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 184 (v := 160563921153922210759755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 88 (v := 179453387085400791614539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 97 (v := 188898120051140082041931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 41 (v := 198342853016879372469323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 122 (v := 217232318948357953324107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 74 (v := 226677051914097243751499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 76 (v := 236121784879836534178891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 185 (v := 255011250811315115033675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 3 (v := 264455983777054405461067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 131 (v := 273900716742793695888459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 32 (v := 292790182674272276743243) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3460736354273494091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3460736354273494091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3460736354273494091 keys moves eq walked)
end FjordLeaf3x12
