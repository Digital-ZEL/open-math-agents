import Batch002
import Batch012
import Batch014
import Batch019
import Batch025
import Batch026
import Batch030
import Batch036
import Batch037
import Batch040
import Batch041
import Batch044
import Batch045
import Batch048
import Batch055
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch095
import Batch100
import Batch102
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch111
import Batch119
import Batch120
import Batch121
import Batch125
import Batch127
import Batch131
import Batch132
import Batch133
import Batch135
import Batch136
import Batch141
import Batch142
import Batch144
import Batch145
import Batch146
import Batch147
import Batch156
import Batch158
import Batch159
import Batch160
import Batch161
import Batch162
import Batch163
import Batch178
import Batch187
import Batch193
import Batch206
import Batch209
import Batch230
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
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x8
def keys : List Nat := [2902288900967924811, 1183493909618379228235, 2364085530335790531659, 4725268771770613138507, 5905860392488024441931, 7086452013205435745355, 9447635254640258352203, 10628226875357669655627, 11808818496075080959051, 14170001737509903565899, 28337101186118839206987, 29517692806836250510411, 30698284427553661813835, 33059467668988484420683, 37781834151858129634379, 38962425772575540937803, 40143017393292952241227, 42504200634727774848075, 47226567117597420061771, 48407158738314831365195, 49587750359032242668619, 51948933600467065275467, 66116033049076000916555, 67296624669793412219979, 68477216290510823523403, 70838399531945646130251, 75560766014815291343947, 80283132497684936557643, 85005498980554581771339, 89727865463424226985035, 103894964912033162626123, 108617331394902807839819, 151118629740729614763083, 153479812982164437369931, 160563362706468905190475, 162924545947903727797323, 179452828637947486045259, 181814011879382308652107, 188897561603686776472651, 191258744845121599079499, 198342294569426066900043, 200703477810860889506891, 217231760500904647754827, 219592943742339470361675, 226676493466643938182219, 236121226432383228609611, 255010692363861809464395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 44 (v := 2902288900967924811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 79 (v := 1183493909618379228235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 156 (v := 2364085530335790531659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 96 (v := 4725268771770613138507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 111 (v := 5905860392488024441931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 180 (v := 7086452013205435745355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 1 (v := 9447635254640258352203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 13 (v := 10628226875357669655627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 165 (v := 11808818496075080959051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 172 (v := 14170001737509903565899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 37 (v := 28337101186118839206987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 60 (v := 29517692806836250510411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 25 (v := 30698284427553661813835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 181 (v := 33059467668988484420683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 80 (v := 37781834151858129634379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 3 (v := 38962425772575540937803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 175 (v := 40143017393292952241227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 44 (v := 42504200634727774848075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 124 (v := 47226567117597420061771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 60 (v := 48407158738314831365195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 60 (v := 49587750359032242668619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 27 (v := 51948933600467065275467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 53 (v := 66116033049076000916555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 76 (v := 67296624669793412219979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 166 (v := 68477216290510823523403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 55 (v := 70838399531945646130251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 134 (v := 75560766014815291343947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 112 (v := 80283132497684936557643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 53 (v := 85005498980554581771339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 21 (v := 89727865463424226985035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 10 (v := 103894964912033162626123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 115 (v := 108617331394902807839819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 167 (v := 151118629740729614763083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 75 (v := 153479812982164437369931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 156 (v := 160563362706468905190475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 141 (v := 162924545947903727797323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 63 (v := 179452828637947486045259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 176 (v := 181814011879382308652107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 76 (v := 188897561603686776472651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 45 (v := 191258744845121599079499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 23 (v := 198342294569426066900043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 33 (v := 200703477810860889506891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 109 (v := 217231760500904647754827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 28 (v := 219592943742339470361675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 46 (v := 226676493466643938182219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 56 (v := 236121226432383228609611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 167 (v := 255010692363861809464395) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (608, [(4, 5), (11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (736, [(4, 5), (11, 12)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(11, 12)]), (864, [(7, 8)]), (880, [(11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1008, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 2902288900967924811 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2902288900967924811) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2902288900967924811 keys moves eq walked)
end EmberLeaf7x8
namespace EmberLeaf7x9
def keys : List Nat := [3190519277119636555, 593486329635825288267, 1183782139994530939979, 2364373760711942243403, 2954669571070647895115, 3544965381429353546827, 4725557002146764850251, 5315852812505470501963, 5906148622864176153675, 7086740243581587457099, 7677036053940293108811, 8267331864298998760523, 9447923485016410063947, 10628515105733821367371, 11809106726451232670795, 12989698347168643974219, 14170289967886055277643, 15350881588603466581067, 16531473209320877884491, 17712064830038289187915, 28337389416494990918731, 29517981037212402222155, 30698572657929813525579, 31879164278647224829003, 33059755899364636132427, 34240347520082047435851, 35420939140799458739275, 36601530761516870042699, 37782122382234281346123, 38372418192592986997835, 38962714002951692649547, 40143305623669103952971, 40733601434027809604683, 41323897244386515256395, 42504488865103926559819, 43094784675462632211531, 43685080485821337863243, 44865672106538749166667, 46046263727256160470091, 47226855347973571773515, 48407446968690983076939, 49588038589408394380363, 50768630210125805683787, 51949221830843216987211, 53129813451560628290635, 54310405072278039594059, 55490996692995450897483, 66116321279452152628299, 67296912900169563931723, 68477504520886975235147, 69658096141604386538571, 70838687762321797841995, 72019279383039209145419, 73199871003756620448843, 74380462624474031752267, 75561054245191443055691, 80283420728061088269387, 85005787210930733483083, 89728153693800378696779, 103895253142409314337867, 108617619625278959551563, 151118917971105766474827, 153480101212540589081675, 160563650936845056902219, 162924834178279879509067, 179453116868323637757003, 181814300109758460363851, 188897849834062928184395, 191259033075497750791243, 198342582799802218611787, 200703766041237041218635, 217232048731280799466571, 219593231972715622073419, 226676781697020089893963, 236121514662759380321355, 255010980594237961176139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 63 (v := 3190519277119636555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 46 (v := 593486329635825288267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 95 (v := 1183782139994530939979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 175 (v := 2364373760711942243403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 115 (v := 2954669571070647895115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 140 (v := 3544965381429353546827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 110 (v := 4725557002146764850251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 87 (v := 5315852812505470501963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 125 (v := 5906148622864176153675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 4 (v := 7086740243581587457099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 121 (v := 7677036053940293108811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 52 (v := 8267331864298998760523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 18 (v := 9447923485016410063947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 23 (v := 10628515105733821367371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 183 (v := 11809106726451232670795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 179 (v := 12989698347168643974219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 182 (v := 14170289967886055277643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 177 (v := 15350881588603466581067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 80 (v := 16531473209320877884491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 29 (v := 17712064830038289187915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 52 (v := 28337389416494990918731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 66 (v := 29517981037212402222155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 36 (v := 30698572657929813525579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 130 (v := 31879164278647224829003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 188 (v := 33059755899364636132427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 145 (v := 34240347520082047435851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 141 (v := 35420939140799458739275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 131 (v := 36601530761516870042699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 94 (v := 37782122382234281346123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 14 (v := 38372418192592986997835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 10 (v := 38962714002951692649547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 188 (v := 40143305623669103952971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 57 (v := 40733601434027809604683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 114 (v := 41323897244386515256395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 56 (v := 42504488865103926559819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 127 (v := 43094784675462632211531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 1 (v := 43685080485821337863243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 51 (v := 44865672106538749166667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 54 (v := 46046263727256160470091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 136 (v := 47226855347973571773515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 62 (v := 48407446968690983076939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 71 (v := 49588038589408394380363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 88 (v := 50768630210125805683787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 33 (v := 51949221830843216987211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 123 (v := 53129813451560628290635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 25 (v := 54310405072278039594059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 164 (v := 55490996692995450897483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 62 (v := 66116321279452152628299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 77 (v := 67296912900169563931723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 173 (v := 68477504520886975235147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 158 (v := 69658096141604386538571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 61 (v := 70838687762321797841995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 69 (v := 72019279383039209145419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 135 (v := 73199871003756620448843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 26 (v := 74380462624474031752267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 150 (v := 75561054245191443055691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 125 (v := 80283420728061088269387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 62 (v := 85005787210930733483083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 27 (v := 89728153693800378696779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 18 (v := 103895253142409314337867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 121 (v := 108617619625278959551563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 182 (v := 151118917971105766474827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 92 (v := 153480101212540589081675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 171 (v := 160563650936845056902219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 159 (v := 162924834178279879509067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 76 (v := 179453116868323637757003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 187 (v := 181814300109758460363851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 88 (v := 188897849834062928184395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 58 (v := 191259033075497750791243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 33 (v := 198342582799802218611787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 44 (v := 200703766041237041218635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 116 (v := 217232048731280799466571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 35 (v := 219593231972715622073419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 62 (v := 226676781697020089893963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 65 (v := 236121514662759380321355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 175 (v := 255010980594237961176139) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(1, 3), (2, 4), (3, 6), (4, 6), (5, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (536, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(4, 5), (11, 12)]), (632, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 3190519277119636555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3190519277119636555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3190519277119636555 keys moves eq walked)
end EmberLeaf7x9
