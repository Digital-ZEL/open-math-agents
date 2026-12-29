import Batch001
import Batch002
import Batch014
import Batch019
import Batch026
import Batch030
import Batch037
import Batch040
import Batch047
import Batch048
import Batch055
import Batch057
import Batch071
import Batch081
import Batch110
import Batch111
import Batch119
import Batch120
import Batch121
import Batch127
import Batch131
import Batch133
import Batch136
import Batch142
import Batch148
import Batch151
import Batch163
import Batch172
import Batch178
import Batch183
import Batch187
import Batch230
import Batch242
import Batch246
import Batch254
import Batch259
import Batch265
import Batch270
import Batch281
import Batch282
import Batch288
import Batch290
import Batch294
import Batch296
import Batch297
import Batch299
import Batch302
import Batch303
import Batch310
import Batch314
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x6
def keys : List Nat := [1757670634370303051, 1182349291351781606475, 2362940912069192909899, 3543532532786604213323, 4724124153504015516747, 5904715774221426820171, 7085307394938838123595, 18891223602112951157835, 21252406843547773764683, 37780689533591532012619, 38961281154308943316043, 40141872775026354619467, 42503056016461177226315, 43683647637178588529739, 44864239257895999833163, 56670155465070112867403, 59031338706504935474251, 75559621396548693722187, 76740213017266105025611, 80281987879418338935883, 81462579500135750239307, 151117485122463017141323, 155839851605332662355019, 170006951053941597996107, 188896416985420178850891, 193618783468289824064587, 207785882916898759705675, 226675348848377340560459, 231397715331246985774155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 130 (v := 1757670634370303051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 26 (v := 1182349291351781606475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 107 (v := 2362940912069192909899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 114 (v := 3543532532786604213323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 2 (v := 4724124153504015516747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 62 (v := 5904715774221426820171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 134 (v := 7085307394938838123595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 98 (v := 18891223602112951157835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 160 (v := 21252406843547773764683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 187 (v := 37780689533591532012619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 184 (v := 38961281154308943316043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 146 (v := 40141872775026354619467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 5 (v := 42503056016461177226315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 188 (v := 43683647637178588529739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 19 (v := 44864239257895999833163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 44 (v := 56670155465070112867403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 172 (v := 59031338706504935474251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 49 (v := 75559621396548693722187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 0 (v := 76740213017266105025611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 67 (v := 80281987879418338935883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 116 (v := 81462579500135750239307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 64 (v := 151117485122463017141323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 167 (v := 155839851605332662355019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 27 (v := 170006951053941597996107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 186 (v := 188896416985420178850891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 64 (v := 193618783468289824064587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 146 (v := 207785882916898759705675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 154 (v := 226675348848377340560459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 181 (v := 231397715331246985774155) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2944, [(6, 7)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1757670634370303051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1757670634370303051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1757670634370303051 keys moves eq walked)
end CedarLeaf1x6
namespace CedarLeaf1x7
def keys : List Nat := [2334131386673726539, 4724700614256318940235, 9447067097125964153931, 18891800062865254581323, 37781265994343835436107, 56670731925822416290891, 75560197857300997145675, 151118061583215320564811, 160562794548954610992203, 170007527514693901419595, 188896993446172482274379, 207786459377651063129163, 226675925309129643983947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 1 (v := 2334131386673726539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 55 (v := 4724700614256318940235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 155 (v := 9447067097125964153931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 140 (v := 18891800062865254581323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 46 (v := 37781265994343835436107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 60 (v := 56670731925822416290891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 95 (v := 75560197857300997145675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 125 (v := 151118061583215320564811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 119 (v := 160562794548954610992203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 69 (v := 170007527514693901419595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 43 (v := 188896993446172482274379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 162 (v := 207786459377651063129163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 8 (v := 226675925309129643983947) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(6, 7), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (640, [(6, 7), (11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (896, [(6, 7), (11, 12)]), (960, [(11, 12)]), (1088, [(11, 12)]), (1152, [(6, 7), (11, 12)]), (1216, [(11, 12)]), (2432, [(6, 7), (11, 12)]), (2688, [(6, 7), (11, 12)]), (2944, [(6, 7), (11, 12)]), (3200, [(6, 7), (11, 12)])]
theorem walked : RowMask.check 2334131386673726539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2334131386673726539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2334131386673726539 keys moves eq walked)
end CedarLeaf1x7
namespace CedarLeaf1x8
def keys : List Nat := [2910592138977150027, 1183502212856388453451, 2364093833573799756875, 4725277075008622363723, 5905868695726033667147, 7086460316443444970571, 9447643557878267577419, 10628235178595678880843, 11808826799313090184267, 18892376523617558004811, 21253559765052380611659, 37781842455096138859595, 38962434075813550163019, 40143025696530961466443, 42504208937965784073291, 44865392179400606680139, 47226575420835429286987, 49587758662270251893835, 56671308386574719714379, 59032491628009542321227, 75560774318053300569163, 76741365938770711872587, 80283140800922945782859, 85005507283792590996555, 151118638043967623988299, 153479821285402446595147, 160563371009706914415691, 162924554251141737022539, 170008103975446204843083, 172369287216881027449931, 188897569906924785697867, 191258753148359608304715, 198342302872664076125259, 200703486114098898732107, 207787035838403366552651, 210148219079838189159499, 226676501769881947407435, 236121234735621237834827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 54 (v := 2910592138977150027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 88 (v := 1183502212856388453451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 166 (v := 2364093833573799756875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 104 (v := 4725277075008622363723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 120 (v := 5905868695726033667147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 188 (v := 7086460316443444970571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 10 (v := 9447643557878267577419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 17 (v := 10628235178595678880843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 175 (v := 11808826799313090184267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 175 (v := 18892376523617558004811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 189 (v := 21253559765052380611659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 88 (v := 37781842455096138859595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 9 (v := 38962434075813550163019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 182 (v := 40143025696530961466443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 52 (v := 42504208937965784073291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 45 (v := 44865392179400606680139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 130 (v := 47226575420835429286987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 65 (v := 49587758662270251893835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 75 (v := 56671308386574719714379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 181 (v := 59032491628009542321227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 143 (v := 75560774318053300569163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 37 (v := 76741365938770711872587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 120 (v := 80283140800922945782859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 55 (v := 85005507283792590996555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 177 (v := 151118638043967623988299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 85 (v := 153479821285402446595147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 165 (v := 160563371009706914415691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 151 (v := 162924554251141737022539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 104 (v := 170008103975446204843083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 153 (v := 172369287216881027449931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 84 (v := 188897569906924785697867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 52 (v := 191258753148359608304715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 29 (v := 198342302872664076125259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 38 (v := 200703486114098898732107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 177 (v := 207787035838403366552651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 35 (v := 210148219079838189159499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 55 (v := 226676501769881947407435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 58 (v := 236121234735621237834827) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (416, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (656, [(6, 7), (11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (928, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1104, [(11, 12)]), (1168, [(6, 7), (11, 12)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(11, 12)]), (2432, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (2464, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (2944, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (2976, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2910592138977150027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2910592138977150027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2910592138977150027 keys moves eq walked)
end CedarLeaf1x8
