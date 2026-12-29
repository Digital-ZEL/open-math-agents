import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch026
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch067
import Batch069
import Batch070
import Batch071
import Batch081
import Batch086
import Batch091
import Batch093
import Batch094
import Batch101
import Batch110
import Batch121
import Batch126
import Batch132
import Batch147
import Batch148
import Batch151
import Batch153
import Batch155
import Batch162
import Batch171
import Batch177
import Batch183
import Batch210
import Batch211
import Batch217
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch246
import Batch250
import Batch251
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch263
import Batch264
import Batch270
import Batch271
import Batch272
import Batch274
import Batch275
import Batch281
import Batch287
import Batch288
import Batch289
import Batch292
import Batch297
import Batch299
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch322
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf6x0
def keys : List Nat := [14928623971009611, 151115742380452617847883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 42 (v := 14928623971009611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 170 (v := 151115742380452617847883) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 14928623971009611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14928623971009611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14928623971009611 keys moves eq walked)
end CedarLeaf6x0
namespace CedarLeaf6x1
def keys : List Nat := [303159000122721355, 1180894779717534024779, 2361486400434945328203, 3542078021152356631627, 4722669641869767935051, 5903261262587179238475, 7083852883304590541899, 8264444504022001845323, 9445036124739413148747, 10625627745456824452171, 11806219366174235755595, 12986810986891647059019, 14167402607609058362443, 15347994228326469665867, 16528585849043880969291, 17709177469761292272715, 18889769090478703576139, 21250952331913526182987, 23612135573348348789835, 25973318814783171396683, 28334502056217994003531, 30695685297652816610379, 37779235021957284430923, 40140418263392107037771, 42501601504826929644619, 44862784746261752251467, 56668700953435865285707, 59029884194870687892555, 61391067436305510499403, 63752250677740333106251, 75558166884914446140491, 76738758505631857443915, 80280533367784091354187, 81461124988501502657611, 113337098747871607850059, 151116030610828769559627, 152296622231546180863051, 153477213852263592166475, 154657805472981003469899, 155838397093698414773323, 157018988714415826076747, 158199580335133237380171, 159380171955850648683595, 160560763576568059987019, 161741355197285471290443, 162921946818002882593867, 164102538438720293897291, 165283130059437705200715, 166463721680155116504139, 167644313300872527807563, 168824904921589939110987, 170005496542307350414411, 172366679783742173021259, 174727863025176995628107, 177089046266611818234955, 179450229508046640841803, 188894962473785931269195, 191256145715220753876043, 193617328956655576482891, 195978512198090399089739, 207784428405264512123979, 210145611646699334730827, 212506794888134157337675, 214867978129568979944523, 226673894336743092978763, 227854485957460504282187, 231396260819612738192459, 232576852440330149495883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 93 (v := 303159000122721355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 57 (v := 1180894779717534024779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 92 (v := 2361486400434945328203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 12 (v := 3542078021152356631627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 176 (v := 4722669641869767935051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 160 (v := 5903261262587179238475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 189 (v := 7083852883304590541899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 173 (v := 8264444504022001845323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 105 (v := 9445036124739413148747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 111 (v := 10625627745456824452171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 1 (v := 11806219366174235755595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 126 (v := 12986810986891647059019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 9 (v := 14167402607609058362443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 115 (v := 15347994228326469665867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 153 (v := 16528585849043880969291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 177 (v := 17709177469761292272715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 124 (v := 18889769090478703576139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 67 (v := 21250952331913526182987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 72 (v := 23612135573348348789835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 145 (v := 25973318814783171396683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 186 (v := 28334502056217994003531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 96 (v := 30695685297652816610379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 0 (v := 37779235021957284430923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 55 (v := 40140418263392107037771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 35 (v := 42501601504826929644619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 130 (v := 44862784746261752251467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 175 (v := 56668700953435865285707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 145 (v := 59029884194870687892555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 15 (v := 61391067436305510499403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 23 (v := 63752250677740333106251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 52 (v := 75558166884914446140491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 127 (v := 76738758505631857443915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 91 (v := 80280533367784091354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 61 (v := 81461124988501502657611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 186 (v := 113337098747871607850059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 31 (v := 151116030610828769559627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 24 (v := 152296622231546180863051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 142 (v := 153477213852263592166475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 175 (v := 154657805472981003469899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 152 (v := 155838397093698414773323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 4 (v := 157018988714415826076747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 13 (v := 158199580335133237380171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 152 (v := 159380171955850648683595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 76 (v := 160560763576568059987019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 99 (v := 161741355197285471290443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 47 (v := 162921946818002882593867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 180 (v := 164102538438720293897291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 62 (v := 165283130059437705200715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 5 (v := 166463721680155116504139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 76 (v := 167644313300872527807563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 7 (v := 168824904921589939110987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 56 (v := 170005496542307350414411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 82 (v := 172366679783742173021259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 190 (v := 174727863025176995628107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 73 (v := 177089046266611818234955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 27 (v := 179450229508046640841803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 3 (v := 188894962473785931269195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 170 (v := 191256145715220753876043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 99 (v := 193617328956655576482891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 58 (v := 195978512198090399089739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 89 (v := 207784428405264512123979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 17 (v := 210145611646699334730827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 69 (v := 212506794888134157337675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 180 (v := 214867978129568979944523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 159 (v := 226673894336743092978763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 118 (v := 227854485957460504282187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 21 (v := 231396260819612738192459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 146 (v := 232576852440330149495883) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 12)]), (2464, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 12), (8, 10), (9, 11), (10, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 12), (8, 11), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 303159000122721355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 303159000122721355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 303159000122721355 keys moves eq walked)
end CedarLeaf6x1
namespace CedarLeaf6x2
def keys : List Nat := [591389376274433099, 1181183010093685736523, 2361774630811097039947, 4722957872245919646795, 7084141113680742253643, 9445324355115564860491, 11806507596550387467339, 14167690837985210074187, 16528874079420032681035, 18890057320854855287883, 21251240562289677894731, 23612423803724500501579, 25973607045159323108427, 28334790286594145715275, 30695973528028968322123, 37779523252333436142667, 40140706493768258749515, 42501889735203081356363, 44863072976637903963211, 56668989183812016997451, 59030172425246839604299, 61391355666681662211147, 63752538908116484817995, 75558455115290597852235, 80280821598160243065931, 113337386978247759561803, 118059753461117404775499, 151116318841204921271371, 153477502082639743878219, 155838685324074566485067, 158199868565509389091915, 160561051806944211698763, 162922235048379034305611, 165283418289813856912459, 167644601531248679519307, 170005784772683502126155, 172366968014118324733003, 174728151255553147339851, 177089334496987969946699, 179450517738422792553547, 188895250704162082980939, 191256433945596905587787, 193617617187031728194635, 195978800428466550801483, 207784716635640663835723, 210145899877075486442571, 212507083118510309049419, 214868266359945131656267, 226674182567119244690507, 231396549049988889904203, 264453114430076406400075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 144 (v := 591389376274433099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 105 (v := 1181183010093685736523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 141 (v := 2361774630811097039947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 29 (v := 4722957872245919646795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 33 (v := 7084141113680742253643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 146 (v := 9445324355115564860491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 32 (v := 11806507596550387467339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 37 (v := 14167690837985210074187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 173 (v := 16528874079420032681035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 161 (v := 18890057320854855287883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 93 (v := 21251240562289677894731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 101 (v := 23612423803724500501579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 163 (v := 25973607045159323108427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 30 (v := 28334790286594145715275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 118 (v := 30695973528028968322123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 43 (v := 37779523252333436142667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 77 (v := 40140706493768258749515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 71 (v := 42501889735203081356363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 149 (v := 44863072976637903963211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 190 (v := 56668989183812016997451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 152 (v := 59030172425246839604299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 25 (v := 61391355666681662211147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 28 (v := 63752538908116484817995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 96 (v := 75558455115290597852235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 131 (v := 80280821598160243065931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 23 (v := 113337386978247759561803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 125 (v := 118059753461117404775499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 81 (v := 151116318841204921271371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 190 (v := 153477502082639743878219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 4 (v := 155838685324074566485067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 48 (v := 158199868565509389091915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 116 (v := 160561051806944211698763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 77 (v := 162922235048379034305611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 89 (v := 165283418289813856912459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 95 (v := 167644601531248679519307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 92 (v := 170005784772683502126155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 108 (v := 172366968014118324733003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 26 (v := 174728151255553147339851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 91 (v := 177089334496987969946699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 62 (v := 179450517738422792553547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 46 (v := 188895250704162082980939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 0 (v := 191256433945596905587787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 134 (v := 193617617187031728194635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 77 (v := 195978800428466550801483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 103 (v := 207784716635640663835723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 24 (v := 210145899877075486442571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 78 (v := 212507083118510309049419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 185 (v := 214868266359945131656267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 11 (v := 226674182567119244690507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 60 (v := 231396549049988889904203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 44 (v := 264453114430076406400075) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (2464, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 12), (8, 10), (9, 11), (10, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 10), (1, 3), (2, 12), (3, 7), (4, 5), (5, 8), (6, 9), (7, 9), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 591389376274433099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 591389376274433099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 591389376274433099 keys moves eq walked)
end CedarLeaf6x2
namespace CedarLeaf6x3
def keys : List Nat := [1167850128577856587, 2362351091563400463435, 4723534332998223070283, 9445900815867868283979, 14168267298737513497675, 18890633781607158711371, 23613000264476803925067, 28335366747346449138763, 37780099713085739566155, 42502466195955384779851, 56669565644564320420939, 61391932127433965634635, 75559031576042901275723, 80281398058912546489419, 113337963439000062985291, 118060329921869708198987, 151116895301957224694859, 155839261784826869908555, 160561628267696515122251, 165283994750566160335947, 170006361233435805549643, 174728727716305450763339, 179451094199175095977035, 188895827164914386404427, 193618193647784031618123, 207785293096392967259211, 212507659579262612472907, 226674759027871548113995, 231397125510741193327691, 264453690890828709823563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 27 (v := 1167850128577856587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 23 (v := 2362351091563400463435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 95 (v := 4723534332998223070283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 12 (v := 9445900815867868283979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 81 (v := 14168267298737513497675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 21 (v := 18890633781607158711371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 142 (v := 23613000264476803925067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 80 (v := 28335366747346449138763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 99 (v := 37780099713085739566155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 118 (v := 42502466195955384779851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 15 (v := 56669565644564320420939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 36 (v := 61391932127433965634635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 158 (v := 75559031576042901275723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 183 (v := 80281398058912546489419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 56 (v := 113337963439000062985291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 152 (v := 118060329921869708198987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 154 (v := 151116895301957224694859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 69 (v := 155839261784826869908555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 172 (v := 160561628267696515122251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 130 (v := 165283994750566160335947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 143 (v := 170006361233435805549643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 66 (v := 174728727716305450763339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 110 (v := 179451094199175095977035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 102 (v := 188895827164914386404427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 181 (v := 193618193647784031618123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 119 (v := 207785293096392967259211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 88 (v := 212507659579262612472907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 72 (v := 226674759027871548113995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 108 (v := 231397125510741193327691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 77 (v := 264453690890828709823563) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 10), (1, 3), (2, 12), (3, 7), (4, 5), (5, 8), (6, 9), (7, 9), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1167850128577856587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1167850128577856587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1167850128577856587 keys moves eq walked)
end CedarLeaf6x3
