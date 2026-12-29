import Batch000
import Batch011
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch036
import Batch040
import Batch044
import Batch046
import Batch057
import Batch063
import Batch067
import Batch070
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch094
import Batch101
import Batch105
import Batch108
import Batch110
import Batch119
import Batch121
import Batch125
import Batch126
import Batch131
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
import Batch147
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch158
import Batch159
import Batch161
import Batch162
import Batch177
import Batch186
import Batch192
import Batch195
import Batch202
import Batch205
import Batch209
import Batch228
import Batch229
import Batch240
import Batch241
import Batch242
import Batch244
import Batch245
import Batch246
import Batch250
import Batch251
import Batch252
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch269
import Batch270
import Batch271
import Batch272
import Batch274
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch288
import Batch289
import Batch292
import Batch293
import Batch295
import Batch296
import Batch297
import Batch298
import Batch299
import Batch300
import Batch301
import Batch302
import Batch310
import Batch313
import Batch315
import Batch316
import Batch319
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x0
def keys : List Nat := [19985139484361803, 151115747436968131200075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 47 (v := 19985139484361803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 176 (v := 151115747436968131200075) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 19985139484361803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19985139484361803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19985139484361803 keys moves eq walked)
end FjordLeaf5x0
namespace FjordLeaf5x1
def keys : List Nat := [308215515636073547, 590604025874341725259, 1180899836233047376971, 2361491456950458680395, 3542083077667869983819, 4722674698385281287243, 5903266319102692590667, 7083857939820103894091, 8264449560537515197515, 9445041181254926500939, 11806224422689749107787, 14167407664124571714635, 16528590905559394321483, 18889774146994216928331, 20070365767711628231755, 21250957388429039535179, 22431549009146450838603, 23612140629863862142027, 24792732250581273445451, 25973323871298684748875, 27153915492016096052299, 28334507112733507355723, 30695690354168329962571, 33056873595603152569419, 35418056837037975176267, 37779240078472797783115, 38959831699190209086539, 40140423319907620389963, 41321014940625031693387, 42501606561342442996811, 43682198182059854300235, 44862789802777265603659, 46043381423494676907083, 47223973044212088210507, 49585156285646910817355, 51946339527081733424203, 54307522768516556031051, 56668706009951378637899, 57849297630668789941323, 59029889251386201244747, 60210480872103612548171, 61391072492821023851595, 62571664113538435155019, 63752255734255846458443, 64932847354973257761867, 66113438975690669065291, 68474622217125491672139, 70835805458560314278987, 73196988699995136885835, 75558171941429959492683, 80280538424299604706379, 85002904907169249920075, 89725271390038895133771, 94447637872908540347467, 99170004355778185561163, 103892370838647830774859, 108614737321517475988555, 151116035667344282911819, 152296627288061694215243, 153477218908779105518667, 154657810529496516822091, 155838402150213928125515, 157018993770931339428939, 158199585391648750732363, 159380177012366162035787, 160560768633083573339211, 162921951874518395946059, 165283135115953218552907, 167644318357388041159755, 170005501598822863766603, 171186093219540275070027, 172366684840257686373451, 173547276460975097676875, 174727868081692508980299, 175908459702409920283723, 177089051323127331587147, 178269642943844742890571, 179450234564562154193995, 181811417805996976800843, 184172601047431799407691, 186533784288866622014539, 188894967530301444621387, 190075559151018855924811, 191256150771736267228235, 192436742392453678531659, 193617334013171089835083, 194797925633888501138507, 195978517254605912441931, 197159108875323323745355, 198339700496040735048779, 200700883737475557655627, 203062066978910380262475, 205423250220345202869323, 207784433461780025476171, 208965025082497436779595, 210145616703214848083019, 211326208323932259386443, 212506799944649670689867, 213687391565367081993291, 214867983186084493296715, 216048574806801904600139, 217229166427519315903563, 219590349668954138510411, 221951532910388961117259, 224312716151823783724107, 226673899393258606330955, 231396265876128251544651, 236118632358997896758347, 240840998841867541972043, 245563365324737187185739, 250285731807606832399435, 255008098290476477613131, 259730464773346122826827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 97 (v := 308215515636073547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 165 (v := 590604025874341725259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 61 (v := 1180899836233047376971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 95 (v := 2361491456950458680395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 15 (v := 3542083077667869983819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 179 (v := 4722674698385281287243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 163 (v := 5903266319102692590667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 0 (v := 7083857939820103894091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 176 (v := 8264449560537515197515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 109 (v := 9445041181254926500939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 4 (v := 11806224422689749107787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 11 (v := 14167407664124571714635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 155 (v := 16528590905559394321483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 127 (v := 18889774146994216928331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 169 (v := 20070365767711628231755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 70 (v := 21250957388429039535179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 77 (v := 22431549009146450838603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 74 (v := 23612140629863862142027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 92 (v := 24792732250581273445451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 148 (v := 25973323871298684748875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 99 (v := 27153915492016096052299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 190 (v := 28334507112733507355723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 99 (v := 30695690354168329962571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 66 (v := 33056873595603152569419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 60 (v := 35418056837037975176267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 4 (v := 37779240078472797783115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 145 (v := 38959831699190209086539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 58 (v := 40140423319907620389963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 94 (v := 41321014940625031693387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 38 (v := 42501606561342442996811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 162 (v := 43682198182059854300235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 133 (v := 44862789802777265603659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 38 (v := 46043381423494676907083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 123 (v := 47223973044212088210507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 155 (v := 49585156285646910817355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 132 (v := 51946339527081733424203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 157 (v := 54307522768516556031051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 177 (v := 56668706009951378637899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 10 (v := 57849297630668789941323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 147 (v := 59029889251386201244747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 171 (v := 60210480872103612548171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 16 (v := 61391072492821023851595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 134 (v := 62571664113538435155019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 25 (v := 63752255734255846458443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 125 (v := 64932847354973257761867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 147 (v := 66113438975690669065291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 114 (v := 68474622217125491672139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 176 (v := 70835805458560314278987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 87 (v := 73196988699995136885835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 56 (v := 75558171941429959492683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 94 (v := 80280538424299604706379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 122 (v := 85002904907169249920075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 137 (v := 89725271390038895133771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 36 (v := 94447637872908540347467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 36 (v := 99170004355778185561163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 105 (v := 103892370838647830774859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 51 (v := 108614737321517475988555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 35 (v := 151116035667344282911819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 28 (v := 152296627288061694215243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 145 (v := 153477218908779105518667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 178 (v := 154657810529496516822091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 155 (v := 155838402150213928125515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 7 (v := 157018993770931339428939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 16 (v := 158199585391648750732363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 155 (v := 159380177012366162035787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 80 (v := 160560768633083573339211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 50 (v := 162921951874518395946059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 64 (v := 165283135115953218552907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 78 (v := 167644318357388041159755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 59 (v := 170005501598822863766603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 150 (v := 171186093219540275070027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 85 (v := 172366684840257686373451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 139 (v := 173547276460975097676875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 0 (v := 174727868081692508980299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 0 (v := 175908459702409920283723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 76 (v := 177089051323127331587147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 185 (v := 178269642943844742890571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 31 (v := 179450234564562154193995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 112 (v := 181811417805996976800843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 120 (v := 184172601047431799407691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 109 (v := 186533784288866622014539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 7 (v := 188894967530301444621387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 93 (v := 190075559151018855924811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 173 (v := 191256150771736267228235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 56 (v := 192436742392453678531659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 102 (v := 193617334013171089835083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 9 (v := 194797925633888501138507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 61 (v := 195978517254605912441931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 184 (v := 197159108875323323745355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 27 (v := 198339700496040735048779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 171 (v := 200700883737475557655627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 128 (v := 203062066978910380262475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 54 (v := 205423250220345202869323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 91 (v := 207784433461780025476171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 176 (v := 208965025082497436779595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 19 (v := 210145616703214848083019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 61 (v := 211326208323932259386443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 70 (v := 212506799944649670689867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 162 (v := 213687391565367081993291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 182 (v := 214867983186084493296715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 4 (v := 216048574806801904600139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 16 (v := 217229166427519315903563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 1 (v := 219590349668954138510411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 57 (v := 221951532910388961117259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 122 (v := 224312716151823783724107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 163 (v := 226673899393258606330955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 24 (v := 231396265876128251544651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 125 (v := 236118632358997896758347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 174 (v := 240840998841867541972043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 132 (v := 245563365324737187185739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 66 (v := 250285731807606832399435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 70 (v := 255008098290476477613131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 118 (v := 259730464773346122826827) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (520, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (584, [(11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (632, [(11, 12)])]
theorem walked : RowMask.check 308215515636073547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 308215515636073547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 308215515636073547 keys moves eq walked)
end FjordLeaf5x1
namespace FjordLeaf5x2
def keys : List Nat := [596445891787785291, 1181188066609199088715, 2361779687326610392139, 4722962928761432998987, 7084146170196255605835, 9445329411631078212683, 11806512653065900819531, 14167695894500723426379, 16528879135935546033227, 18890062377370368640075, 21251245618805191246923, 23612428860240013853771, 25973612101674836460619, 28334795343109659067467, 30695978584544481674315, 33057161825979304281163, 35418345067414126888011, 37779528308848949494859, 40140711550283772101707, 42501894791718594708555, 44863078033153417315403, 47224261274588239922251, 49585444516023062529099, 51946627757457885135947, 54307810998892707742795, 56668994240327530349643, 59030177481762352956491, 61391360723197175563339, 63752543964631998170187, 66113727206066820777035, 68474910447501643383883, 70836093688936465990731, 73197276930371288597579, 75558460171806111204427, 80280826654675756418123, 85003193137545401631819, 89725559620415046845515, 94447926103284692059211, 99170292586154337272907, 103892659069023982486603, 108615025551893627700299, 151116323897720434623563, 153477507139155257230411, 155838690380590079837259, 158199873622024902444107, 160561056863459725050955, 162922240104894547657803, 165283423346329370264651, 167644606587764192871499, 170005789829199015478347, 172366973070633838085195, 174728156312068660692043, 177089339553503483298891, 179450522794938305905739, 181811706036373128512587, 184172889277807951119435, 186534072519242773726283, 188895255760677596333131, 191256439002112418939979, 193617622243547241546827, 195978805484982064153675, 198339988726416886760523, 200701171967851709367371, 203062355209286531974219, 205423538450721354581067, 207784721692156177187915, 210145904933590999794763, 212507088175025822401611, 214868271416460645008459, 217229454657895467615307, 219590637899330290222155, 221951821140765112829003, 224313004382199935435851, 226674187623634758042699, 231396554106504403256395, 236118920589374048470091, 240841287072243693683787, 245563653555113338897483, 250286020037982984111179, 255008386520852629324875, 259730753003722274538571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 149 (v := 596445891787785291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 110 (v := 1181188066609199088715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 146 (v := 2361779687326610392139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 34 (v := 4722962928761432998987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 37 (v := 7084146170196255605835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 151 (v := 9445329411631078212683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 36 (v := 11806512653065900819531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 39 (v := 14167695894500723426379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 174 (v := 16528879135935546033227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 165 (v := 18890062377370368640075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 97 (v := 21251245618805191246923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 105 (v := 23612428860240013853771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 167 (v := 25973612101674836460619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 33 (v := 28334795343109659067467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 120 (v := 30695978584544481674315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 84 (v := 33057161825979304281163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 70 (v := 35418345067414126888011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 48 (v := 37779528308848949494859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 80 (v := 40140711550283772101707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 76 (v := 42501894791718594708555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 152 (v := 44863078033153417315403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 151 (v := 47224261274588239922251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 171 (v := 49585444516023062529099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 144 (v := 51946627757457885135947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 163 (v := 54307810998892707742795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 191 (v := 56668994240327530349643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 153 (v := 59030177481762352956491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 26 (v := 61391360723197175563339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 29 (v := 63752543964631998170187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 160 (v := 66113727206066820777035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 120 (v := 68474910447501643383883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 186 (v := 70836093688936465990731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 91 (v := 73197276930371288597579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 101 (v := 75558460171806111204427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 136 (v := 80280826654675756418123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 141 (v := 85003193137545401631819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 149 (v := 89725559620415046845515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 59 (v := 94447926103284692059211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 53 (v := 99170292586154337272907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 120 (v := 103892659069023982486603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 61 (v := 108615025551893627700299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 86 (v := 151116323897720434623563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 3 (v := 153477507139155257230411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 9 (v := 155838690380590079837259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 52 (v := 158199873622024902444107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 121 (v := 160561056863459725050955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 81 (v := 162922240104894547657803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 91 (v := 165283423346329370264651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 96 (v := 167644606587764192871499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 96 (v := 170005789829199015478347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 112 (v := 172366973070633838085195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 30 (v := 174728156312068660692043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 95 (v := 177089339553503483298891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 65 (v := 179450522794938305905739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 132 (v := 181811706036373128512587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 137 (v := 184172889277807951119435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 116 (v := 186534072519242773726283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 51 (v := 188895255760677596333131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 3 (v := 191256439002112418939979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 139 (v := 193617622243547241546827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 80 (v := 195978805484982064153675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 55 (v := 198339988726416886760523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 187 (v := 200701171967851709367371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 140 (v := 203062355209286531974219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 59 (v := 205423538450721354581067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 104 (v := 207784721692156177187915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 25 (v := 210145904933590999794763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 79 (v := 212507088175025822401611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 186 (v := 214868271416460645008459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 28 (v := 217229454657895467615307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 6 (v := 219590637899330290222155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 65 (v := 221951821140765112829003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 126 (v := 224313004382199935435851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 16 (v := 226674187623634758042699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 65 (v := 231396554106504403256395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 144 (v := 236118920589374048470091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 185 (v := 240841287072243693683787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 155 (v := 245563653555113338897483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 82 (v := 250286020037982984111179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 85 (v := 255008386520852629324875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 126 (v := 259730753003722274538571) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (528, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (784, [(11, 12)]), (816, [(11, 12)]), (848, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 596445891787785291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 596445891787785291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 596445891787785291 keys moves eq walked)
end FjordLeaf5x2
