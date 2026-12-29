import Batch001
import Batch012
import Batch013
import Batch019
import Batch026
import Batch029
import Batch036
import Batch037
import Batch040
import Batch045
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch118
import Batch121
import Batch126
import Batch131
import Batch132
import Batch133
import Batch136
import Batch142
import Batch144
import Batch146
import Batch156
import Batch158
import Batch160
import Batch161
import Batch162
import Batch163
import Batch178
import Batch186
import Batch187
import Batch192
import Batch205
import Batch209
import Batch211
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch254
import Batch258
import Batch261
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch290
import Batch293
import Batch296
import Batch300
import Batch301
import Batch302
import Batch310
import Batch313
import Batch314
import Batch316
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x5
def keys : List Nat := [1443123721211511883, 591738934079917163595, 1182034744438622815307, 2362626365156034118731, 3543217985873445422155, 4723809606590856725579, 5314105416949562377291, 5904401227308268029003, 7084992848025679332427, 8265584468743090635851, 9446176089460501939275, 10626767710177913242699, 11807359330895324546123, 12987950951612735849547, 14168542572330147152971, 15349134193047558456395, 16529725813764969759819, 17710317434482381063243, 28335642020939082794059, 29516233641656494097483, 30696825262373905400907, 31877416883091316704331, 33058008503808728007755, 34238600124526139311179, 35419191745243550614603, 36599783365960961918027, 37780374986678373221451, 38370670797037078873163, 40141558228113195828299, 42502741469548018435147, 43093037279906724086859, 44863924710982841041995, 47225107952417663648843, 49586291193852486255691, 51947474435287308862539, 54308657676722131469387, 66114573883896244503627, 68475757125331067110475, 70836940366765889717323, 73198123608200712324171, 75559306849635534931019, 80281673332505180144715, 85004039815374825358411, 89726406298244470572107, 103893505746853406213195, 108615872229723051426891, 113338238712592696640587, 118060605195462341854283, 122782971678331987067979, 127505338161201632281675, 141672437609810567922763, 146394804092680213136459, 151117170575549858350155, 152297762196267269653579, 155839537058419503563851, 157020128679136914867275, 160561903541289148777547, 161742495162006560080971, 165284270024158793991243, 166464861644876205294667, 179451369472767729632331, 180631961093485140935755, 184173735955637374846027, 185354327576354786149451, 188896102438507020059723, 193618468921376665273419, 198340835404246310487115, 203063201887115955700811, 217230301335724891341899, 221952667818594536555595, 226675034301464181769291, 231397400784333826982987, 236119767267203472196683, 240842133750073117410379, 255009233198682053051467, 259731599681551698265163, 264453966164421343478859, 269176332647290988692555, 273898699130160633906251, 278621065613030279119947, 292788165061639214761035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 55 (v := 1443123721211511883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 9 (v := 591738934079917163595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 149 (v := 1182034744438622815307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 49 (v := 2362626365156034118731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 53 (v := 3543217985873445422155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 122 (v := 4723809606590856725579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 59 (v := 5314105416949562377291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 4 (v := 5904401227308268029003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 78 (v := 7084992848025679332427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 15 (v := 8265584468743090635851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 36 (v := 9446176089460501939275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 140 (v := 10626767710177913242699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 73 (v := 11807359330895324546123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 152 (v := 12987950951612735849547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 99 (v := 14168542572330147152971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 137 (v := 15349134193047558456395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 18 (v := 16529725813764969759819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 6 (v := 17710317434482381063243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 101 (v := 28335642020939082794059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 14 (v := 29516233641656494097483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 150 (v := 30696825262373905400907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 108 (v := 31877416883091316704331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 128 (v := 33058008503808728007755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 117 (v := 34238600124526139311179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 99 (v := 35419191745243550614603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 113 (v := 36599783365960961918027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 122 (v := 37780374986678373221451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 174 (v := 38370670797037078873163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 107 (v := 40141558228113195828299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 137 (v := 42502741469548018435147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 112 (v := 43093037279906724086859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 176 (v := 44863924710982841041995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 17 (v := 47225107952417663648843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 4 (v := 49586291193852486255691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 174 (v := 51947474435287308862539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 181 (v := 54308657676722131469387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 0 (v := 66114573883896244503627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 137 (v := 68475757125331067110475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 17 (v := 70836940366765889717323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 108 (v := 73198123608200712324171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 182 (v := 75559306849635534931019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 12 (v := 80281673332505180144715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 181 (v := 85004039815374825358411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 179 (v := 89726406298244470572107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 153 (v := 103893505746853406213195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 85 (v := 108615872229723051426891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 66 (v := 113338238712592696640587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 161 (v := 118060605195462341854283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 179 (v := 122782971678331987067979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 114 (v := 127505338161201632281675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 86 (v := 141672437609810567922763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 170 (v := 146394804092680213136459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 182 (v := 151117170575549858350155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 51 (v := 152297762196267269653579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 96 (v := 155839537058419503563851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 25 (v := 157020128679136914867275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 4 (v := 160561903541289148777547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 114 (v := 161742495162006560080971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 148 (v := 165284270024158793991243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 15 (v := 166464861644876205294667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 131 (v := 179451369472767729632331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 41 (v := 180631961093485140935755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 177 (v := 184173735955637374846027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 89 (v := 185354327576354786149451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 125 (v := 188896102438507020059723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 8 (v := 193618468921376665273419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 113 (v := 198340835404246310487115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 168 (v := 203063201887115955700811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 59 (v := 217230301335724891341899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 86 (v := 221952667818594536555595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 96 (v := 226675034301464181769291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 129 (v := 231397400784333826982987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 184 (v := 236119767267203472196683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 21 (v := 240842133750073117410379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 118 (v := 255009233198682053051467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 145 (v := 259731599681551698265163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 86 (v := 264453966164421343478859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 93 (v := 269176332647290988692555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 77 (v := 273898699130160633906251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 25 (v := 278621065613030279119947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 183 (v := 292788165061639214761035) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1443123721211511883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1443123721211511883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1443123721211511883 keys moves eq walked)
end FjordLeaf3x5
namespace FjordLeaf3x6
def keys : List Nat := [1731354097363223627, 1182322974814774527051, 2362914595532185830475, 3543506216249597133899, 4724097836967008437323, 5904689457684419740747, 7085281078401831044171, 9446464319836653651019, 10627055940554064954443, 11807647561271476257867, 14168830802706298864715, 15349422423423710168139, 16530014044141121471563, 28335930251315234505803, 29516521872032645809227, 30697113492750057112651, 33058296734184879719499, 34238888354902291022923, 35419479975619702326347, 37780663217054524933195, 40141846458489347540043, 42503029699924170146891, 44864212941358992753739, 47225396182793815360587, 49586579424228637967435, 51947762665663460574283, 54308945907098283181131, 66114862114272396215371, 68476045355707218822219, 70837228597142041429067, 73198411838576864035915, 75559595080011686642763, 80281961562881331856459, 85004328045750977070155, 89726694528620622283851, 103893793977229557924939, 108616160460099203138635, 113338526942968848352331, 118060893425838493566027, 122783259908708138779723, 127505626391577783993419, 141672725840186719634507, 146395092323056364848203, 151117458805926010061899, 155839825288795655275595, 160562191771665300489291, 165284558254534945702987, 179451657703143881344075, 184174024186013526557771, 188896390668883171771467, 193618757151752816985163, 198341123634622462198859, 203063490117492107412555, 217230589566101043053643, 221952956048970688267339, 226675322531840333481035, 231397689014709978694731, 236120055497579623908427, 240842421980449269122123, 255009521429058204763211, 259731887911927849976907, 264454254394797495190603, 269176620877667140404299, 273898987360536785617995, 278621353843406430831691, 292788453292015366472779, 297510819774885011686475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 93 (v := 1731354097363223627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 185 (v := 1182322974814774527051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 83 (v := 2362914595532185830475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 87 (v := 3543506216249597133899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 158 (v := 4724097836967008437323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 33 (v := 5904689457684419740747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 110 (v := 7085281078401831044171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 70 (v := 9446464319836653651019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 160 (v := 10627055940554064954443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 102 (v := 11807647561271476257867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 123 (v := 14168830802706298864715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 151 (v := 15349422423423710168139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 38 (v := 16530014044141121471563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 130 (v := 28335930251315234505803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 27 (v := 29516521872032645809227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 172 (v := 30697113492750057112651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 145 (v := 33058296734184879719499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 125 (v := 34238888354902291022923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 113 (v := 35419479975619702326347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 155 (v := 37780663217054524933195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 131 (v := 40141846458489347540043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 167 (v := 42503029699924170146891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 5 (v := 44864212941358992753739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 42 (v := 47225396182793815360587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 23 (v := 49586579424228637967435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 188 (v := 51947762665663460574283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 191 (v := 54308945907098283181131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 11 (v := 66114862114272396215371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 144 (v := 68476045355707218822219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 27 (v := 70837228597142041429067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 113 (v := 73198411838576864035915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 20 (v := 75559595080011686642763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 39 (v := 80281961562881331856459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 5 (v := 85004328045750977070155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 188 (v := 89726694528620622283851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 165 (v := 103893793977229557924939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 92 (v := 108616160460099203138635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 85 (v := 113338526942968848352331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 176 (v := 118060893425838493566027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 189 (v := 122783259908708138779723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 119 (v := 127505626391577783993419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 91 (v := 141672725840186719634507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 175 (v := 146395092323056364848203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 27 (v := 151117458805926010061899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 131 (v := 155839825288795655275595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 37 (v := 160562191771665300489291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 172 (v := 165284558254534945702987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 159 (v := 179451657703143881344075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 2 (v := 184174024186013526557771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 157 (v := 188896390668883171771467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 37 (v := 193618757151752816985163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 137 (v := 198341123634622462198859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 181 (v := 203063490117492107412555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 70 (v := 217230589566101043053643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 94 (v := 221952956048970688267339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 125 (v := 226675322531840333481035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 153 (v := 231397689014709978694731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 8 (v := 236120055497579623908427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 30 (v := 240842421980449269122123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 130 (v := 255009521429058204763211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 150 (v := 259731887911927849976907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 102 (v := 264454254394797495190603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 103 (v := 269176620877667140404299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 87 (v := 273898987360536785617995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 29 (v := 278621353843406430831691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 188 (v := 292788453292015366472779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 49 (v := 297510819774885011686475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)])]
theorem walked : RowMask.check 1731354097363223627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1731354097363223627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1731354097363223627 keys moves eq walked)
end FjordLeaf3x6
