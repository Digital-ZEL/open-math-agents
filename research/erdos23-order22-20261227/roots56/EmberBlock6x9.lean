import Batch001
import Batch002
import Batch014
import Batch019
import Batch020
import Batch026
import Batch030
import Batch037
import Batch040
import Batch041
import Batch045
import Batch047
import Batch048
import Batch057
import Batch058
import Batch063
import Batch064
import Batch068
import Batch071
import Batch072
import Batch079
import Batch087
import Batch090
import Batch095
import Batch111
import Batch120
import Batch121
import Batch122
import Batch125
import Batch127
import Batch132
import Batch133
import Batch136
import Batch137
import Batch142
import Batch148
import Batch151
import Batch153
import Batch154
import Batch156
import Batch163
import Batch164
import Batch172
import Batch178
import Batch179
import Batch183
import Batch195
import Batch196
import Batch199
import Batch200
import Batch202
import Batch204
import Batch230
import Batch231
import Batch242
import Batch254
import Batch255
import Batch259
import Batch265
import Batch276
import Batch282
import Batch288
import Batch293
import Batch294
import Batch296
import Batch297
import Batch298
import Batch300
import Batch303
import Batch317
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x6
def keys : List Nat := [2329768528846455883, 4724696251398491669579, 9447062734268136883275, 18891795700007427310667, 28336528665746717738059, 37781261631486008165451, 47225994597225298592843, 56670727562964589020235, 66115460528703879447627, 75560193494443169875019, 94449659425921750729803, 151118057220357493294155, 160562790186096783721547, 170007523151836074148939, 179452256117575364576331, 188896989083314655003723, 198341722049053945431115, 207786455014793235858507, 217231187980532526285899, 226675920946271816713291, 245565386877750397568075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 188 (v := 2329768528846455883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 51 (v := 4724696251398491669579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 150 (v := 9447062734268136883275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 136 (v := 18891795700007427310667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 1 (v := 28336528665746717738059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 41 (v := 37781261631486008165451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 95 (v := 47225994597225298592843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 59 (v := 56670727562964589020235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 36 (v := 66115460528703879447627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 91 (v := 75560193494443169875019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 150 (v := 94449659425921750729803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 120 (v := 151118057220357493294155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 114 (v := 160562790186096783721547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 65 (v := 170007523151836074148939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 28 (v := 179452256117575364576331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 38 (v := 188896989083314655003723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 187 (v := 198341722049053945431115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 161 (v := 207786455014793235858507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 93 (v := 217231187980532526285899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 4 (v := 226675920946271816713291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 49 (v := 245565386877750397568075) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1088, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 2329768528846455883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2329768528846455883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2329768528846455883 keys moves eq walked)
end EmberLeaf6x6
namespace EmberLeaf6x7
def keys : List Nat := [2906229281149879371, 1183497849998561182795, 2364089470715972486219, 4725272712150795093067, 5905864332868206396491, 7086455953585617699915, 9447639195020440306763, 11808822436455262913611, 14170005677890085520459, 16531188919324908127307, 18892372160759730734155, 20072963781477142037579, 23614738643629375947851, 28337105126499021161547, 37781838092238311588939, 38962429712955722892363, 40143021333673134195787, 42504204575107956802635, 44865387816542779409483, 47226571057977602016331, 49587754299412424623179, 56671304023716892443723, 57851895644434303747147, 61393670506586537657419, 66116036989456182871115, 75560769955195473298507, 76741361575912884601931, 80283136438065118512203, 94450235886674054153291, 95630827507391465456715, 99172602369543699366987, 151118633681109796717643, 153479816922544619324491, 160563366646849087145035, 162924549888283909751883, 170008099612588377572427, 179452832578327667999819, 188897565544066958427211, 191258748785501781034059, 198342298509806248854603, 200703481751241071461451, 207787031475545539281995, 217231764441284829709387, 226676497407024120136779, 245565963338502700991563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 49 (v := 2906229281149879371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 83 (v := 1183497849998561182795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 161 (v := 2364089470715972486219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 100 (v := 4725272712150795093067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 115 (v := 5905864332868206396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 184 (v := 7086455953585617699915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 6 (v := 9447639195020440306763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 170 (v := 11808822436455262913611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 174 (v := 14170005677890085520459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 71 (v := 16531188919324908127307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 171 (v := 18892372160759730734155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 61 (v := 20072963781477142037579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 39 (v := 23614738643629375947851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 41 (v := 28337105126499021161547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 84 (v := 37781838092238311588939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 7 (v := 38962429712955722892363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 178 (v := 40143021333673134195787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 48 (v := 42504204575107956802635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 42 (v := 44865387816542779409483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 128 (v := 47226571057977602016331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 63 (v := 49587754299412424623179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 74 (v := 56671304023716892443723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 36 (v := 57851895644434303747147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 71 (v := 61393670506586537657419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 55 (v := 66116036989456182871115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 138 (v := 75560769955195473298507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 32 (v := 76741361575912884601931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 116 (v := 80283136438065118512203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 173 (v := 94450235886674054153291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 189 (v := 95630827507391465456715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 124 (v := 99172602369543699366987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 172 (v := 151118633681109796717643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 80 (v := 153479816922544619324491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 161 (v := 160563366646849087145035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 146 (v := 162924549888283909751883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 100 (v := 170008099612588377572427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 67 (v := 179452832578327667999819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 80 (v := 188897565544066958427211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 48 (v := 191258748785501781034059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 27 (v := 198342298509806248854603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 36 (v := 200703481751241071461451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 176 (v := 207787031475545539281995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 111 (v := 217231764441284829709387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 50 (v := 226676497407024120136779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 71 (v := 245565963338502700991563) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1104, [(11, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 2906229281149879371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2906229281149879371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2906229281149879371 keys moves eq walked)
end EmberLeaf6x7
namespace EmberLeaf6x8
def keys : List Nat := [3482690033453302859, 2364665931468275909707, 4725849172903098516555, 7087032414337921123403, 9448215655772743730251, 11809398897207566337099, 14170582138642388943947, 18892948621512034157643, 23615315104381679371339, 28337681587251324585035, 37782414552990615012427, 40143597794425437619275, 42504781035860260226123, 47227147518729905439819, 49588330760164728046667, 56671880484469195867211, 61394246967338841080907, 66116613450208486294603, 75561346415947776721995, 80283712898817421935691, 94450812347426357576779, 99173178830296002790475, 151119210141862100141131, 160563943107601390568523, 170008676073340680995915, 179453409039079971423307, 188898142004819261850699, 198342874970558552278091, 207787607936297842705483, 217232340902037133132875, 226677073867776423560267, 245566539799255004415051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 106 (v := 3482690033453302859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 26 (v := 2364665931468275909707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 142 (v := 4725849172903098516555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 41 (v := 7087032414337921123403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 57 (v := 9448215655772743730251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 27 (v := 11809398897207566337099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 2 (v := 14170582138642388943947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 18 (v := 18892948621512034157643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 65 (v := 23615315104381679371339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 84 (v := 28337681587251324585035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 127 (v := 37782414552990615012427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 16 (v := 40143597794425437619275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 82 (v := 42504781035860260226123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 163 (v := 47227147518729905439819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 87 (v := 49588330760164728046667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 88 (v := 56671880484469195867211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 81 (v := 61394246967338841080907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 73 (v := 66116613450208486294603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 185 (v := 75561346415947776721995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 153 (v := 80283712898817421935691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 3 (v := 94450812347426357576779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 137 (v := 99173178830296002790475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 32 (v := 151119210141862100141131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 17 (v := 160563943107601390568523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 138 (v := 170008676073340680995915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 108 (v := 179453409039079971423307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 120 (v := 188898142004819261850699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 60 (v := 198342874970558552278091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 190 (v := 207787607936297842705483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 127 (v := 217232340902037133132875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 97 (v := 226677073867776423560267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 93 (v := 245566539799255004415051) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (608, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 3482690033453302859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3482690033453302859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3482690033453302859 keys moves eq walked)
end EmberLeaf6x8
namespace EmberLeaf6x9
def keys : List Nat := [4059150785756726347, 1184650771503168029771, 2365242392220579333195, 3545834012937990636619, 4726425633655401940043, 5907017254372813243467, 7087608875090224546891, 8268200495807635850315, 9448792116525047153739, 11809975357959869760587, 14171158599394692367435, 16532341840829514974283, 18893525082264337581131, 20074116702981748884555, 23615891565133982794827, 24796483185851394098251, 28338258048003628008523, 37782991013742918435915, 38963582634460329739339, 40144174255177741042763, 41324765875895152346187, 42505357496612563649611, 43685949117329974953035, 44866540738047386256459, 47227723979482208863307, 49588907220917031470155, 56672456945221499290699, 57853048565938910594123, 61394823428091144504395, 62575415048808555807819, 66117189910960789718091, 75561922876700080145483, 76742514497417491448907, 80284289359569725359179, 81464880980287136662603, 94451388808178661000267, 95631980428896072303691, 99173755291048306213963, 100354346911765717517387, 151119786602614403564619, 160564519568353693992011, 170009252534092984419403, 179453985499832274846795, 188898718465571565274187, 198343451431310855701579, 207788184397050146128971, 217232917362789436556363, 226677650328528726983755, 245567116260007307838539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 161 (v := 4059150785756726347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 138 (v := 1184650771503168029771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 69 (v := 2365242392220579333195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 180 (v := 3545834012937990636619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 187 (v := 4726425633655401940043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 163 (v := 5907017254372813243467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 82 (v := 7087608875090224546891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 88 (v := 8268200495807635850315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 105 (v := 9448792116525047153739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 67 (v := 11809975357959869760587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 21 (v := 14171158599394692367435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 102 (v := 16532341840829514974283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 55 (v := 18893525082264337581131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 86 (v := 20074116702981748884555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 88 (v := 23615891565133982794827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 156 (v := 24796483185851394098251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 125 (v := 28338258048003628008523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 170 (v := 37782991013742918435915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 21 (v := 38963582634460329739339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 43 (v := 40144174255177741042763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 121 (v := 41324765875895152346187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 118 (v := 42505357496612563649611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 10 (v := 43685949117329974953035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 74 (v := 44866540738047386256459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 5 (v := 47227723979482208863307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 110 (v := 49588907220917031470155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 105 (v := 56672456945221499290699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 45 (v := 57853048565938910594123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 91 (v := 61394823428091144504395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 158 (v := 62575415048808555807819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 95 (v := 66117189910960789718091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 38 (v := 75561922876700080145483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 67 (v := 76742514497417491448907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 0 (v := 80284289359569725359179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 151 (v := 81464880980287136662603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 26 (v := 94451388808178661000267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 10 (v := 95631980428896072303691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 151 (v := 99173755291048306213963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 133 (v := 100354346911765717517387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 85 (v := 151119786602614403564619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 65 (v := 160564519568353693992011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 174 (v := 170009252534092984419403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 149 (v := 179453985499832274846795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 158 (v := 188898718465571565274187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 93 (v := 198343451431310855701579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 13 (v := 207788184397050146128971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 149 (v := 217232917362789436556363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 141 (v := 226677650328528726983755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 115 (v := 245567116260007307838539) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 4059150785756726347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4059150785756726347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4059150785756726347 keys moves eq walked)
end EmberLeaf6x9
