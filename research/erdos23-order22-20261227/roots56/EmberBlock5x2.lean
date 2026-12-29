import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch039
import Batch040
import Batch044
import Batch046
import Batch057
import Batch067
import Batch068
import Batch070
import Batch078
import Batch081
import Batch085
import Batch091
import Batch093
import Batch094
import Batch101
import Batch108
import Batch110
import Batch118
import Batch121
import Batch125
import Batch132
import Batch135
import Batch141
import Batch146
import Batch147
import Batch150
import Batch151
import Batch152
import Batch155
import Batch158
import Batch161
import Batch162
import Batch174
import Batch184
import Batch186
import Batch191
import Batch194
import Batch195
import Batch200
import Batch205
import Batch208
import Batch210
import Batch228
import Batch229
import Batch240
import Batch241
import Batch242
import Batch251
import Batch253
import Batch259
import Batch263
import Batch264
import Batch270
import Batch274
import Batch275
import Batch278
import Batch280
import Batch281
import Batch287
import Batch288
import Batch292
import Batch293
import Batch295
import Batch296
import Batch297
import Batch299
import Batch300
import Batch301
import Batch302
import Batch309
import Batch313
import Batch315
import Batch316
import Batch319
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x0
def keys : List Nat := [151115746311070338286667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch228.checked 174 (v := 151115746311070338286667) (by decide +kernel))
ExactSlot.empty)
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18859241691448395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18859241691448395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18859241691448395 keys moves eq walked)
end EmberLeaf5x0
namespace EmberLeaf5x1
def keys : List Nat := [307089617843160139, 590602899976548811851, 1180898710335254463563, 2361490331052665766987, 7083856813922310980683, 9445040055357133587531, 11806223296791956194379, 16528589779661601408075, 18889773021096424014923, 21250956262531246621771, 25973322745400891835467, 28334505986835714442315, 30695689228270537049163, 35418055711140182262859, 37779238952575004869707, 40140422194009827476555, 44862788676879472690251, 47223971918314295297099, 49585155159749117903947, 54307521642618763117643, 56668704884053585724491, 59029888125488408331339, 63752254608358053545035, 66113437849792876151883, 68474621091227698758731, 73196987574097343972427, 75558170815532166579275, 77919354056966989186123, 82641720539836634399819, 85002903781271457006667, 87364087022706279613515, 92086453505575924827211, 94447636747010747434059, 96808819988445570040907, 101531186471315215254603, 103892369712750037861451, 106253552954184860468299, 110975919437054505681995, 151116034541446489998411, 152296626162163901301835, 153477217782881312605259, 158199584265750957818955, 160560767507185780425803, 162921950748620603032651, 167644317231490248246347, 170005500472925070853195, 172366683714359893460043, 177089050197229538673739, 179450233438664361280587, 181811416680099183887435, 186533783162968829101131, 188894966404403651707979, 191256149645838474314827, 195978516128708119528523, 198339699370142942135371, 200700882611577764742219, 205423249094447409955915, 207784432335882232562763, 210145615577317055169611, 214867982060186700383307, 217229165301621522990155, 219590348543056345597003, 226673898267360813417547, 229035081508795636024395, 233757447991665281238091, 236118631233100103844939, 238479814474534926451787, 243202180957404571665483, 245563364198839394272331, 247924547440274216879179, 252646913923143862092875, 255008097164578684699723, 257369280406013507306571, 262091646888883152520267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 95 (v := 307089617843160139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 163 (v := 590602899976548811851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 59 (v := 1180898710335254463563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 94 (v := 2361490331052665766987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 191 (v := 7083856813922310980683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 107 (v := 9445040055357133587531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 3 (v := 11806223296791956194379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 154 (v := 16528589779661601408075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 126 (v := 18889773021096424014923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 69 (v := 21250956262531246621771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 147 (v := 25973322745400891835467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 188 (v := 28334505986835714442315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 98 (v := 30695689228270537049163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 59 (v := 35418055711140182262859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 2 (v := 37779238952575004869707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 57 (v := 40140422194009827476555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 132 (v := 44862788676879472690251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 121 (v := 47223971918314295297099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 154 (v := 49585155159749117903947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 156 (v := 54307521642618763117643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 176 (v := 56668704884053585724491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 146 (v := 59029888125488408331339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 24 (v := 63752254608358053545035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 145 (v := 66113437849792876151883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 113 (v := 68474621091227698758731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 86 (v := 73196987574097343972427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 54 (v := 75558170815532166579275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 83 (v := 77919354056966989186123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 167 (v := 82641720539836634399819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 120 (v := 85002903781271457006667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 118 (v := 87364087022706279613515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 128 (v := 92086453505575924827211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 35 (v := 94447636747010747434059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 172 (v := 96808819988445570040907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 17 (v := 101531186471315215254603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 103 (v := 103892369712750037861451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 149 (v := 106253552954184860468299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 146 (v := 110975919437054505681995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 33 (v := 151116034541446489998411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 26 (v := 152296626162163901301835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 144 (v := 153477217782881312605259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 15 (v := 158199584265750957818955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 78 (v := 160560767507185780425803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 49 (v := 162921950748620603032651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 77 (v := 167644317231490248246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 58 (v := 170005500472925070853195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 84 (v := 172366683714359893460043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 75 (v := 177089050197229538673739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 29 (v := 179450233438664361280587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 111 (v := 181811416680099183887435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 108 (v := 186533783162968829101131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 5 (v := 188894966404403651707979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 172 (v := 191256149645838474314827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 60 (v := 195978516128708119528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 25 (v := 198339699370142942135371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 170 (v := 200700882611577764742219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 53 (v := 205423249094447409955915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 90 (v := 207784432335882232562763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 18 (v := 210145615577317055169611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 181 (v := 214867982060186700383307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 14 (v := 217229165301621522990155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 0 (v := 219590348543056345597003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 161 (v := 226673898267360813417547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 28 (v := 229035081508795636024395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 19 (v := 233757447991665281238091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 123 (v := 236118631233100103844939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 118 (v := 238479814474534926451787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 97 (v := 243202180957404571665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 131 (v := 245563364198839394272331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 20 (v := 247924547440274216879179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 46 (v := 252646913923143862092875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 68 (v := 255008097164578684699723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 100 (v := 257369280406013507306571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 182 (v := 262091646888883152520267) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 8), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(11, 12)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (11, 12)]), (120, [(11, 12)]), (144, [(3, 4), (7, 8), (11, 12)]), (176, [(3, 4), (7, 8), (11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 8), (11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (320, [(5, 6)]), (328, [(11, 12)]), (360, [(11, 12)]), (448, [(5, 6)]), (520, [(11, 12)]), (528, [(3, 4), (7, 8), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (560, [(3, 4), (7, 8), (11, 12)]), (568, [(11, 12)]), (576, [(5, 6)]), (584, [(11, 12)]), (592, [(5, 6)]), (600, [(11, 12)]), (616, [(11, 12)]), (624, [(3, 4), (7, 8), (11, 12)]), (632, [(11, 12)]), (656, [(3, 4), (7, 8), (11, 12)]), (688, [(3, 4), (7, 8), (11, 12)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8), (11, 12)]), (776, [(11, 12)]), (808, [(11, 12)]), (832, [(5, 6)]), (840, [(11, 12)]), (872, [(11, 12)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)]), (2096, [(3, 4), (7, 8), (11, 12)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2160, [(3, 4), (7, 8), (11, 12)]), (2192, [(3, 4), (7, 8), (11, 12)]), (2224, [(3, 4), (7, 8), (11, 12)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2288, [(3, 4), (7, 8), (11, 12)]), (2368, [(5, 6)]), (2496, [(5, 6)]), (2576, [(3, 4), (7, 8), (11, 12)]), (2608, [(3, 4), (7, 8), (11, 12)]), (2624, [(5, 6)]), (2640, [(5, 6)]), (2672, [(3, 4), (7, 8), (11, 12)]), (2704, [(3, 4), (7, 8), (11, 12)]), (2736, [(3, 4), (7, 8), (11, 12)]), (2752, [(5, 6)]), (2768, [(5, 6)]), (2800, [(3, 4), (7, 8), (11, 12)]), (2880, [(5, 6)]), (3008, [(5, 6)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (9, 12), (10, 12)]), (3136, [(5, 6)]), (3264, [(5, 6)]), (3392, [(5, 6)]), (3520, [(5, 6)])]
theorem walked : RowMask.check 307089617843160139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 307089617843160139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 307089617843160139 keys moves eq walked)
end EmberLeaf5x1
namespace EmberLeaf5x2
def keys : List Nat := [883550370146583627, 591179360728852235339, 1771770981446263538763, 2362066791804969190475, 2952362602163674842187, 7084433274674614404171, 7674729085033320055883, 9445616516109437011019, 11806799757544259617867, 16529166240413904831563, 19480645292207433090123, 21841828533642255696971, 26564195016511900910667, 28335082447588017865803, 30696265689022840472651, 35418632171892485686347, 37779815413327308293195, 38370111223686013944907, 40140998654762130900043, 40731294465120836551755, 44863365137631776113739, 45453660947990481765451, 47224548379066598720587, 49585731620501421327435, 54308098103371066541131, 57259577155164594799691, 59620760396599417406539, 64343126879469062620235, 66114014310545179575371, 68475197551980002182219, 73197564034849647395915, 75558747276284470002763, 77919930517719292609611, 82642297000588937823307, 85003480242023760430155, 87364663483458583037003, 92087029966328228250699, 103892946173502341284939, 106254129414937163891787, 110976495897806809105483, 151116611002198793421899, 153477794243633616028747, 158200160726503261242443, 160561343967938083849291, 162922527209372906456139, 167644893692242551669835, 179450809899416664704075, 181811993140851487310923, 186534359623721132524619, 188895542865155955131467, 191256726106590777738315, 195979092589460422952011, 198340275830895245558859, 200701459072330068165707, 205423825555199713379403, 217229741762373826413643, 219590925003808649020491, 226674474728113116841035, 229035657969547939447883, 233758024452417584661579, 236119207693852407268427, 238480390935287229875275, 243202757418156875088971, 255008673625330988123211, 257369856866765810730059, 262092223349635455943755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 177 (v := 883550370146583627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 186 (v := 591179360728852235339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 22 (v := 1771770981446263538763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 174 (v := 2362066791804969190475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 84 (v := 2952362602163674842187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 61 (v := 7084433274674614404171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 103 (v := 7674729085033320055883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 175 (v := 9445616516109437011019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 58 (v := 11806799757544259617867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 2 (v := 16529166240413904831563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 77 (v := 19480645292207433090123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 46 (v := 21841828533642255696971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 88 (v := 26564195016511900910667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 55 (v := 28335082447588017865803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 137 (v := 30696265689022840472651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 85 (v := 35418632171892485686347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 69 (v := 37779815413327308293195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 162 (v := 38370111223686013944907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 96 (v := 40140998654762130900043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 43 (v := 40731294465120836551755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 166 (v := 44863365137631776113739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 13 (v := 45453660947990481765451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 169 (v := 47224548379066598720587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 186 (v := 49585731620501421327435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 173 (v := 54308098103371066541131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 162 (v := 57259577155164594799691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 165 (v := 59620760396599417406539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 123 (v := 64343126879469062620235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 172 (v := 66114014310545179575371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 129 (v := 68475197551980002182219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 99 (v := 73197564034849647395915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 125 (v := 75558747276284470002763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 110 (v := 77919930517719292609611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 190 (v := 82642297000588937823307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 154 (v := 85003480242023760430155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 129 (v := 87364663483458583037003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 137 (v := 92087029966328228250699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 130 (v := 103892946173502341284939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 154 (v := 106254129414937163891787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 147 (v := 110976495897806809105483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 112 (v := 151116611002198793421899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 29 (v := 153477794243633616028747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 75 (v := 158200160726503261242443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 143 (v := 160561343967938083849291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 101 (v := 162922527209372906456139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 113 (v := 167644893692242551669835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 85 (v := 179450809899416664704075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 148 (v := 181811993140851487310923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 126 (v := 186534359623721132524619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 72 (v := 188895542865155955131467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 19 (v := 191256726106590777738315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 94 (v := 195979092589460422952011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 73 (v := 198340275830895245558859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 10 (v := 200701459072330068165707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 67 (v := 205423825555199713379403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 39 (v := 217229741762373826413643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 15 (v := 219590925003808649020491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 39 (v := 226674474728113116841035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 54 (v := 229035657969547939447883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 41 (v := 233758024452417584661579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 157 (v := 236119207693852407268427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 129 (v := 238480390935287229875275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 105 (v := 243202757418156875088971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 95 (v := 255008673625330988123211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 105 (v := 257369856866765810730059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 183 (v := 262092223349635455943755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (7, 8)]), (48, [(3, 4), (7, 8)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (112, [(3, 4), (7, 8)]), (120, [(11, 12)]), (144, [(3, 4), (7, 8)]), (176, [(3, 4), (7, 8)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 8)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(5, 6)]), (328, [(5, 6)]), (352, [(3, 4), (7, 8)]), (448, [(5, 6)]), (528, [(3, 4), (7, 8)]), (536, [(11, 12)]), (560, [(3, 4), (7, 8)]), (568, [(11, 12)]), (576, [(5, 6)]), (584, [(5, 6)]), (592, [(5, 6)]), (600, [(11, 12)]), (624, [(3, 4), (7, 8)]), (632, [(11, 12)]), (656, [(3, 4), (7, 8)]), (688, [(3, 4), (7, 8)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(5, 6)]), (840, [(5, 6)]), (864, [(3, 4), (7, 8)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(5, 6)]), (1376, [(3, 4), (7, 8)]), (1472, [(5, 6)]), (2112, [(5, 6)]), (2240, [(5, 6)]), (2304, [(3, 4), (7, 8)]), (2336, [(3, 4), (7, 8)]), (2368, [(5, 6)]), (2400, [(3, 4), (7, 8)]), (2496, [(5, 6)]), (2624, [(5, 6)]), (2752, [(5, 6)]), (2816, [(3, 4), (7, 8)]), (2848, [(3, 4), (7, 8)]), (2880, [(5, 6)]), (2912, [(3, 4), (7, 8)]), (3008, [(5, 6)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (9, 12), (10, 12)]), (3136, [(5, 6)]), (3264, [(5, 6)]), (3328, [(3, 4), (7, 8)]), (3360, [(3, 4), (7, 8)]), (3392, [(5, 6)]), (3424, [(3, 4), (7, 8)]), (3520, [(5, 6)])]
theorem walked : RowMask.check 883550370146583627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 883550370146583627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 883550370146583627 keys moves eq walked)
end EmberLeaf5x2
