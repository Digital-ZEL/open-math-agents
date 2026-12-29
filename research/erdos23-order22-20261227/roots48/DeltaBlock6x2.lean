import Batch000
import Batch013
import Batch018
import Batch026
import Batch046
import Batch054
import Batch057
import Batch061
import Batch070
import Batch078
import Batch081
import Batch085
import Batch094
import Batch099
import Batch101
import Batch104
import Batch110
import Batch119
import Batch121
import Batch125
import Batch135
import Batch141
import Batch144
import Batch147
import Batch148
import Batch151
import Batch152
import Batch155
import Batch158
import Batch159
import Batch228
import Batch229
import Batch240
import Batch241
import Batch242
import Batch244
import Batch253
import Batch258
import Batch259
import Batch260
import Batch264
import Batch269
import Batch270
import Batch271
import Batch275
import Batch278
import Batch279
import Batch281
import Batch287
import Batch288
import Batch289
import Batch293
import Batch295
import Batch296
import Batch297
import Batch298
import Batch299
import Batch300
import Batch301
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x0
def keys : List Nat := [28992061681108043, 151115756443890327946315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 59 (v := 28992061681108043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 189 (v := 151115756443890327946315) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 28992061681108043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28992061681108043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28992061681108043 keys moves eq walked)
end DeltaLeaf6x0
namespace DeltaLeaf6x1
def keys : List Nat := [317222437832819787, 1180908843155244123211, 2361500463872655426635, 3542092084590066730059, 9445050188177123247179, 10625641808894534550603, 11806233429611945854027, 12986825050329357157451, 18889783153916413674571, 20070374774633824977995, 21250966395351236281419, 22431558016068647584843, 28334516119655704101963, 29515107740373115405387, 30695699361090526708811, 31876290981807938012235, 37779249085394994529355, 38959840706112405832779, 40140432326829817136203, 41321023947547228439627, 47223982051134284956747, 48404573671851696260171, 49585165292569107563595, 50765756913286518867019, 56668715016873575384139, 57849306637590986687563, 59029898258308397990987, 60210489879025809294411, 66113447982612865811531, 67294039603330277114955, 68474631224047688418379, 69655222844765099721803, 151116044674266479658059, 152296636294983890961483, 153477227915701302264907, 154657819536418713568331, 160560777640005770085451, 161741369260723181388875, 162921960881440592692299, 164102552502158003995723, 170005510605745060512843, 171186102226462471816267, 172366693847179883119691, 173547285467897294423115, 179450243571484350940235, 180630835192201762243659, 181811426812919173547083, 182992018433636584850507, 188894976537223641367627, 190075568157941052671051, 191256159778658463974475, 192436751399375875277899, 198339709502962931795019, 199520301123680343098443, 200700892744397754401867, 201881484365115165705291, 207784442468702222222411, 208965034089419633525835, 210145625710137044829259, 211326217330854456132683, 217229175434441512649803, 218409767055158923953227, 219590358675876335256651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 108 (v := 317222437832819787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 72 (v := 1180908843155244123211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 106 (v := 2361500463872655426635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 25 (v := 3542092084590066730059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 119 (v := 9445050188177123247179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 117 (v := 10625641808894534550603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 13 (v := 11806233429611945854027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 132 (v := 12986825050329357157451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 135 (v := 18889783153916413674571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 174 (v := 20070374774633824977995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 76 (v := 21250966395351236281419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 80 (v := 22431558016068647584843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 6 (v := 28334516119655704101963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 188 (v := 29515107740373115405387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 105 (v := 30695699361090526708811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 91 (v := 31876290981807938012235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 15 (v := 37779249085394994529355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 152 (v := 38959840706112405832779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 66 (v := 40140432326829817136203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 99 (v := 41321023947547228439627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 130 (v := 47223982051134284956747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 43 (v := 48404573671851696260171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 161 (v := 49585165292569107563595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 81 (v := 50765756913286518867019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 180 (v := 56668715016873575384139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 12 (v := 57849306637590986687563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 149 (v := 59029898258308397990987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 172 (v := 60210489879025809294411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 150 (v := 66113447982612865811531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 67 (v := 67294039603330277114955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 116 (v := 68474631224047688418379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 153 (v := 69655222844765099721803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 46 (v := 151116044674266479658059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 39 (v := 152296636294983890961483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 156 (v := 153477227915701302264907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 188 (v := 154657819536418713568331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 90 (v := 160560777640005770085451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 105 (v := 161741369260723181388875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 59 (v := 162921960881440592692299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 186 (v := 164102552502158003995723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 67 (v := 170005510605745060512843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 155 (v := 171186102226462471816267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 91 (v := 172366693847179883119691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 142 (v := 173547285467897294423115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 39 (v := 179450243571484350940235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 33 (v := 180630835192201762243659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 118 (v := 181811426812919173547083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 72 (v := 182992018433636584850507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 18 (v := 188894976537223641367627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 100 (v := 190075568157941052671051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 181 (v := 191256159778658463974475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 61 (v := 192436751399375875277899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 34 (v := 198339709502962931795019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 138 (v := 199520301123680343098443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 177 (v := 200700892744397754401867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 111 (v := 201881484365115165705291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 94 (v := 207784442468702222222411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 178 (v := 208965034089419633525835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 21 (v := 210145625710137044829259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 62 (v := 211326217330854456132683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 19 (v := 217229175434441512649803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 184 (v := 218409767055158923953227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 3 (v := 219590358675876335256651) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2656, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2912, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 317222437832819787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 317222437832819787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 317222437832819787 keys moves eq walked)
end DeltaLeaf6x1
namespace DeltaLeaf6x2
def keys : List Nat := [605452813984531531, 1181197073531395834955, 2361788694248807138379, 9445338418553274958923, 11806521659988097565771, 18890071384292565386315, 21251254625727387993163, 28334804350031855813707, 30695987591466678420555, 37779537315771146241099, 40140720557205968847947, 47224270281510436668491, 49585453522945259275339, 56669003247249727095883, 59030186488684549702731, 66113736212989017523275, 68474919454423840130123, 151116332904642631369803, 153477516146077453976651, 160561065870381921797195, 162922249111816744404043, 170005798836121212224587, 172366982077556034831435, 179450531801860502651979, 181811715043295325258827, 188895264767599793079371, 191256448009034615686219, 198339997733339083506763, 200701180974773906113611, 207784730699078373934155, 210145913940513196541003, 217229463664817664361547, 219590646906252486968395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 162 (v := 605452813984531531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 122 (v := 1181197073531395834955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 159 (v := 2361788694248807138379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 161 (v := 9445338418553274958923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 44 (v := 11806521659988097565771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 174 (v := 18890071384292565386315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 103 (v := 21251254625727387993163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 42 (v := 28334804350031855813707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 126 (v := 30695987591466678420555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 59 (v := 37779537315771146241099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 88 (v := 40140720557205968847947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 158 (v := 47224270281510436668491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 177 (v := 49585453522945259275339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 2 (v := 56669003247249727095883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 155 (v := 59030186488684549702731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 163 (v := 66113736212989017523275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 122 (v := 68474919454423840130123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 99 (v := 151116332904642631369803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 16 (v := 153477516146077453976651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 131 (v := 160561065870381921797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 89 (v := 162922249111816744404043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 105 (v := 170005798836121212224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 118 (v := 172366982077556034831435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 74 (v := 179450531801860502651979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 138 (v := 181811715043295325258827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 62 (v := 188895264767599793079371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 11 (v := 191256448009034615686219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 62 (v := 198339997733339083506763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 1 (v := 200701180974773906113611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 107 (v := 207784730699078373934155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 27 (v := 210145913940513196541003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 31 (v := 217229463664817664361547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 8 (v := 219590646906252486968395) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (528, [(11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (656, [(11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (784, [(11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (912, [(11, 12)]), (944, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2656, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2912, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 605452813984531531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 605452813984531531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 605452813984531531 keys moves eq walked)
end DeltaLeaf6x2
