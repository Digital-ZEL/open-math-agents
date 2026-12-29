import Batch002
import Batch012
import Batch014
import Batch018
import Batch019
import Batch025
import Batch026
import Batch030
import Batch036
import Batch037
import Batch039
import Batch040
import Batch041
import Batch044
import Batch045
import Batch047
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
import Batch121
import Batch125
import Batch127
import Batch131
import Batch133
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch171
import Batch172
import Batch174
import Batch178
import Batch183
import Batch187
import Batch190
import Batch193
import Batch194
import Batch206
import Batch208
import Batch209
import Batch210
import Batch211
import Batch216
import Batch218
import Batch220
import Batch221
import Batch223
import Batch226
import Batch227
import Batch228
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
import Batch322
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x8
def keys : List Nat := [2883642283272471627, 1183475263000683775051, 2364066883718095078475, 4725250125152917685323, 5905841745870328988747, 7086433366587740292171, 9447616608022562899019, 10628208228739974202443, 11808799849457385505867, 14169983090892208112715, 28337082539501143753803, 29517674160218555057227, 30698265780935966360651, 33059449022370788967499, 37781815505240434181195, 40142998746675256788043, 42504181988110079394891, 47226548470979724608587, 49587731712414547215435, 51948914953849369822283, 66116014402458305463371, 68477197643893128070219, 70838380885327950677067, 75560747368197595890763, 76741338988915007194187, 80283113851067241104459, 85005480333936886318155, 86186071954654297621579, 89727846816806531531851, 103894946265415467172939, 105075537886132878476363, 108617312748285112386635, 113339679231154757600331, 118062045714024402814027, 122784412196894048027723, 127506778679763693241419, 141673878128372628882507, 146396244611242274096203, 151118611094111919309899, 153479794335546741916747, 160563344059851209737291, 162924527301286032344139, 179452809991329790592075, 181813993232764613198923, 188897542957069081019467, 191258726198503903626315, 198342275922808371446859, 200703459164243194053707, 217231741854286952301643, 219592925095721774908491, 226676474820026242729035, 236121207785765533156427, 255010673717244114011211, 264455406682983404438603, 273900139648722694865995, 292789605580201275720779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 19 (v := 2883642283272471627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 54 (v := 1183475263000683775051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 131 (v := 2364066883718095078475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 71 (v := 4725250125152917685323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 86 (v := 5905841745870328988747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 155 (v := 7086433366587740292171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 172 (v := 9447616608022562899019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 1 (v := 10628208228739974202443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 144 (v := 11808799849457385505867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 166 (v := 14169983090892208112715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 22 (v := 28337082539501143753803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 53 (v := 29517674160218555057227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 12 (v := 30698265780935966360651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 177 (v := 33059449022370788967499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 58 (v := 37781815505240434181195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 162 (v := 40142998746675256788043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 22 (v := 42504181988110079394891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 109 (v := 47226548470979724608587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 50 (v := 49587731712414547215435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 21 (v := 51948914953849369822283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 48 (v := 66116014402458305463371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 161 (v := 68477197643893128070219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 51 (v := 70838380885327950677067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 110 (v := 75560747368197595890763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 12 (v := 76741338988915007194187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 88 (v := 80283113851067241104459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 44 (v := 85005480333936886318155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 152 (v := 86186071954654297621579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 17 (v := 89727846816806531531851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 6 (v := 103894946265415467172939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 70 (v := 105075537886132878476363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 111 (v := 108617312748285112386635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 149 (v := 113339679231154757600331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 12 (v := 118062045714024402814027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 24 (v := 122784412196894048027723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 130 (v := 127506778679763693241419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 113 (v := 141673878128372628882507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 191 (v := 146396244611242274096203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 142 (v := 151118611094111919309899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 50 (v := 153479794335546741916747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 135 (v := 160563344059851209737291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 120 (v := 162924527301286032344139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 48 (v := 179452809991329790592075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 164 (v := 181813993232764613198923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 54 (v := 188897542957069081019467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 32 (v := 191258726198503903626315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 8 (v := 198342275922808371446859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 23 (v := 200703459164243194053707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 104 (v := 217231741854286952301643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 24 (v := 219592925095721774908491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 22 (v := 226676474820026242729035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 47 (v := 236121207785765533156427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 163 (v := 255010673717244114011211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 162 (v := 264455406682983404438603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 113 (v := 273900139648722694865995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 18 (v := 292789605580201275720779) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (992, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2883642283272471627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2883642283272471627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2883642283272471627 keys moves eq walked)
end FjordLeaf1x8
namespace FjordLeaf1x9
def keys : List Nat := [3171872659424183371, 593467683018129835083, 1183763493376835486795, 1774059303735541138507, 2364355114094246790219, 2954650924452952441931, 3544946734811658093643, 4725538355529069397067, 5315834165887775048779, 5906129976246480700491, 6496425786605186352203, 7086721596963892003915, 7677017407322597655627, 8267313217681303307339, 9447904838398714610763, 10628496459116125914187, 11809088079833537217611, 12989679700550948521035, 14170271321268359824459, 15350862941985771127883, 16531454562703182431307, 17712046183420593734731, 28337370769877295465547, 29517962390594706768971, 30698554011312118072395, 31879145632029529375819, 33059737252746940679243, 34240328873464351982667, 35420920494181763286091, 36601512114899174589515, 37782103735616585892939, 38372399545975291544651, 40143286977051408499787, 40733582787410114151499, 42504470218486231106635, 43094766028844936758347, 44865653459921053713483, 47226836701355876320331, 49588019942790698927179, 51949203184225521534027, 54310386425660344140875, 66116302632834457175115, 68477485874269279781963, 70838669115704102388811, 73199852357138924995659, 75561035598573747602507, 76151331408932453254219, 76741627219291158905931, 77331923029649864557643, 80283402081443392816203, 80873697891802098467915, 81463993702160804119627, 85005768564313038029899, 86186360185030449333323, 89728135047182683243595, 90908726667900094547019, 103895234495791618884683, 105075826116509030188107, 108617600978661264098379, 109798192599378675401803, 113339967461530909312075, 113930263271889614963787, 118062333944400554525771, 118652629754759260177483, 122784700427270199739467, 127507066910139844953163, 141674166358748780594251, 146396532841618425807947, 151118899324488071021643, 153480082565922893628491, 160563632290227361449035, 162924815531662184055883, 179453098221705942303819, 181814281463140764910667, 188897831187445232731211, 191259014428880055338059, 198342564153184523158603, 200703747394619345765451, 217232030084663104013387, 219593213326097926620235, 226676763050402394440779, 236121496016141684868171, 255010961947620265722955, 264455694913359556150347, 273900427879098846577739, 292789893810577427432523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 58 (v := 3171872659424183371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 43 (v := 593467683018129835083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 92 (v := 1183763493376835486795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 39 (v := 1774059303735541138507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 170 (v := 2364355114094246790219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 112 (v := 2954650924452952441931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 137 (v := 3544946734811658093643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 107 (v := 4725538355529069397067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 85 (v := 5315834165887775048779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 123 (v := 5906129976246480700491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 146 (v := 6496425786605186352203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 0 (v := 7086721596963892003915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 118 (v := 7677017407322597655627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 49 (v := 8267313217681303307339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 14 (v := 9447904838398714610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 20 (v := 10628496459116125914187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 179 (v := 11809088079833537217611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 176 (v := 12989679700550948521035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 179 (v := 14170271321268359824459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 175 (v := 15350862941985771127883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 76 (v := 16531454562703182431307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 26 (v := 17712046183420593734731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 48 (v := 28337370769877295465547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 63 (v := 29517962390594706768971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 32 (v := 30698554011312118072395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 127 (v := 31879145632029529375819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 185 (v := 33059737252746940679243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 143 (v := 34240328873464351982667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 137 (v := 35420920494181763286091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 128 (v := 36601512114899174589515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 91 (v := 37782103735616585892939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 11 (v := 38372399545975291544651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 185 (v := 40143286977051408499787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 54 (v := 40733582787410114151499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 54 (v := 42504470218486231106635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 125 (v := 43094766028844936758347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 48 (v := 44865653459921053713483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 133 (v := 47226836701355876320331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 68 (v := 49588019942790698927179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 30 (v := 51949203184225521534027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 21 (v := 54310386425660344140875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 59 (v := 66116302632834457175115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 170 (v := 68477485874269279781963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 59 (v := 70838669115704102388811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 132 (v := 73199852357138924995659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 147 (v := 75561035598573747602507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 52 (v := 76151331408932453254219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 40 (v := 76741627219291158905931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 69 (v := 77331923029649864557643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 123 (v := 80283402081443392816203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 30 (v := 80873697891802098467915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 126 (v := 81463993702160804119627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 59 (v := 85005768564313038029899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 157 (v := 86186360185030449333323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 25 (v := 89728135047182683243595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 92 (v := 90908726667900094547019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 15 (v := 103895234495791618884683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 73 (v := 105075826116509030188107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 119 (v := 108617600978661264098379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 128 (v := 109798192599378675401803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 172 (v := 113339967461530909312075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 75 (v := 113930263271889614963787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 29 (v := 118062333944400554525771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 69 (v := 118652629754759260177483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 34 (v := 122784700427270199739467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 135 (v := 127507066910139844953163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 120 (v := 141674166358748780594251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 5 (v := 146396532841618425807947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 180 (v := 151118899324488071021643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 89 (v := 153480082565922893628491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 168 (v := 160563632290227361449035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 155 (v := 162924815531662184055883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 73 (v := 179453098221705942303819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 183 (v := 181814281463140764910667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 86 (v := 188897831187445232731211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 55 (v := 191259014428880055338059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 31 (v := 198342564153184523158603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 41 (v := 200703747394619345765451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 114 (v := 217232030084663104013387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 32 (v := 219593213326097926620235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 59 (v := 226676763050402394440779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 62 (v := 236121496016141684868171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 172 (v := 255010961947620265722955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 185 (v := 264455694913359556150347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 123 (v := 273900427879098846577739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 25 (v := 292789893810577427432523) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (616, [(4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1112, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3171872659424183371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3171872659424183371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3171872659424183371 keys moves eq walked)
end FjordLeaf1x9
