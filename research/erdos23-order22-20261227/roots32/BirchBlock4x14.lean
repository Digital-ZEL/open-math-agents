import Batch003
import Batch004
import Batch012
import Batch015
import Batch021
import Batch031
import Batch041
import Batch049
import Batch055
import Batch058
import Batch064
import Batch068
import Batch073
import Batch082
import Batch083
import Batch088
import Batch092
import Batch096
import Batch102
import Batch112
import Batch113
import Batch120
import Batch122
import Batch128
import Batch133
import Batch137
import Batch142
import Batch145
import Batch147
import Batch165
import Batch171
import Batch175
import Batch179
import Batch185
import Batch196
import Batch201
import Batch203
import Batch205
import Batch212
import Batch213
import Batch217
import Batch218
import Batch220
import Batch232
import Batch233
import Batch240
import Batch242
import Batch247
import Batch251
import Batch255
import Batch258
import Batch259
import Batch262
import Batch263
import Batch266
import Batch267
import Batch283
import Batch284
import Batch287
import Batch288
import Batch290
import Batch292
import Batch294
import Batch296
import Batch297
import Batch304
import Batch305
import Batch309
import Batch311
import Batch313
import Batch318
import Batch323
import Batch324
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf4x12
def keys : List Nat := [6922754736383001675, 4729289237606028215371, 9451655720475673429067, 18896388686214963856459, 23618755169084609070155, 28341121651954254283851, 37785854617693544711243, 42508221100563189924939, 47230587583432835138635, 75564786480650706420811, 80287152963520351634507, 94454252412129287275595, 113343718343607868130379, 151122650206565029839947, 170012116138043610694731, 188901582069522191549515, 226680513932479353259083, 245569979863957934113867, 264459445795436514968651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 156 (v := 6922754736383001675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 125 (v := 4729289237606028215371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 37 (v := 9451655720475673429067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 43 (v := 18896388686214963856459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 7 (v := 23618755169084609070155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 17 (v := 28341121651954254283851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 146 (v := 37785854617693544711243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 38 (v := 42508221100563189924939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 88 (v := 47230587583432835138635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 4 (v := 75564786480650706420811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 107 (v := 80287152963520351634507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 129 (v := 94454252412129287275595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 139 (v := 113343718343607868130379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 77 (v := 151122650206565029839947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 161 (v := 170012116138043610694731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 130 (v := 188901582069522191549515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 99 (v := 226680513932479353259083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 18 (v := 245569979863957934113867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 132 (v := 264459445795436514968651) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1344, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1600, [(1, 2), (7, 9), (8, 10), (11, 12)])]
theorem walked : RowMask.check 6922754736383001675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6922754736383001675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6922754736383001675 keys moves eq walked)
end BirchLeaf4x12
namespace BirchLeaf4x13
def keys : List Nat := [8075676240989848651, 2369258917675812455499, 4730442159110635062347, 7091625400545457669195, 9452808641980280276043, 11813991883415102882891, 18897541607719570703435, 21258724849154393310283, 23619908090589215917131, 25981091332024038523979, 28342274573458861130827, 30703457814893683737675, 37787007539198151558219, 40148190780632974165067, 42509374022067796771915, 44870557263502619378763, 47231740504937441985611, 49592923746372264592459, 75565939402155313267787, 77927122643590135874635, 80288305885024958481483, 82649489126459781088331, 94455405333633894122571, 96816588575068716729419, 99177771816503539336267, 113344871265112474977355, 115706054506547297584203, 118067237747982120191051, 151123803128069636686923, 170013269059548217541707, 188902734991026798396491, 226681666853983960106059, 245571132785462540960843, 264460598716941121815627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 17 (v := 8075676240989848651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 25 (v := 2369258917675812455499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 144 (v := 4730442159110635062347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 166 (v := 7091625400545457669195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 59 (v := 9452808641980280276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 162 (v := 11813991883415102882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 94 (v := 18897541607719570703435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 183 (v := 21258724849154393310283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 22 (v := 23619908090589215917131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 124 (v := 25981091332024038523979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 34 (v := 28342274573458861130827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 140 (v := 30703457814893683737675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 189 (v := 37787007539198151558219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 138 (v := 40148190780632974165067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 56 (v := 42509374022067796771915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 127 (v := 44870557263502619378763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 104 (v := 47231740504937441985611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 154 (v := 49592923746372264592459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 47 (v := 75565939402155313267787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 50 (v := 77927122643590135874635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 125 (v := 80288305885024958481483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 78 (v := 82649489126459781088331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 157 (v := 94455405333633894122571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 67 (v := 96816588575068716729419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 32 (v := 99177771816503539336267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 170 (v := 113344871265112474977355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 7 (v := 115706054506547297584203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 137 (v := 118067237747982120191051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 127 (v := 151123803128069636686923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 19 (v := 170013269059548217541707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 173 (v := 188902734991026798396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 142 (v := 226681666853983960106059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 44 (v := 245571132785462540960843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 157 (v := 264460598716941121815627) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (224, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (448, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (480, [(11, 12)]), (704, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (736, [(11, 12)]), (1376, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1632, [(1, 2), (7, 9), (8, 10), (11, 12)])]
theorem walked : RowMask.check 8075676240989848651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8075676240989848651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8075676240989848651 keys moves eq walked)
end BirchLeaf4x13
namespace BirchLeaf4x14
def keys : List Nat := [9516828121748407371, 599812638480454059083, 1190108448839159710795, 2370700069556571014219, 4731883310991393621067, 7093066552426216227915, 9454249793861038834763, 10634841414578450138187, 11815433035295861441611, 14176616276730684048459, 16537799518165506655307, 18898982759600329262155, 21260166001035151869003, 23621349242469974475851, 25982532483904797082699, 28343715725339619689547, 30704898966774442296395, 37788448691078910116939, 38969040311796321420363, 40149631932513732723787, 42510815173948555330635, 44871998415383377937483, 47233181656818200544331, 49594364898253023151179, 51955548139687845758027, 54316731381122668364875, 75567380554036071826507, 76157676364394777478219, 77928563795470894433355, 80289747036905717040203, 82650930278340539647051, 94456846485514652681291, 96818029726949475288139, 99179212968384297894987, 101540396209819120501835, 113346312416993233536075, 115707495658428056142923, 118068678899862878749771, 120429862141297701356619, 151125244279950395245643, 152305835900667806549067, 153486427521385217852491, 155847610762820040459339, 158208794004254863066187, 160569977245689685673035, 161750568866407096976459, 162931160487124508279883, 165292343728559330886731, 167653526969994153493579, 188904176142907556955211, 190084767763624968258635, 191265359384342379562059, 193626542625777202168907, 195987725867212024775755, 198348909108646847382603, 200710092350081669989451, 203071275591516492596299, 226683108005864718664779, 229044291247299541271627, 231405474488734363878475, 233766657730169186485323, 264462039868821880374347, 266823223110256702981195, 269184406351691525588043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 106 (v := 9516828121748407371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 86 (v := 599812638480454059083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 82 (v := 1190108448839159710795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 61 (v := 2370700069556571014219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 162 (v := 4731883310991393621067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 185 (v := 7093066552426216227915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 78 (v := 9454249793861038834763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 126 (v := 10634841414578450138187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 178 (v := 11815433035295861441611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 105 (v := 14176616276730684048459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 149 (v := 16537799518165506655307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 165 (v := 18898982759600329262155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 20 (v := 21260166001035151869003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 35 (v := 23621349242469974475851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 134 (v := 25982532483904797082699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 47 (v := 28343715725339619689547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 148 (v := 30704898966774442296395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 70 (v := 37788448691078910116939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 59 (v := 38969040311796321420363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 157 (v := 40149631932513732723787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 72 (v := 42510815173948555330635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 136 (v := 44871998415383377937483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 117 (v := 47233181656818200544331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 160 (v := 49594364898253023151179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 94 (v := 51955548139687845758027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 53 (v := 54316731381122668364875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 114 (v := 75567380554036071826507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 63 (v := 76157676364394777478219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 68 (v := 77928563795470894433355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 137 (v := 80289747036905717040203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 85 (v := 82650930278340539647051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 177 (v := 94456846485514652681291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 78 (v := 96818029726949475288139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 41 (v := 99179212968384297894987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 56 (v := 101540396209819120501835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 23 (v := 113346312416993233536075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 11 (v := 115707495658428056142923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 148 (v := 118068678899862878749771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 111 (v := 120429862141297701356619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 14 (v := 151125244279950395245643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 144 (v := 152305835900667806549067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 172 (v := 153486427521385217852491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 101 (v := 155847610762820040459339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 129 (v := 158208794004254863066187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 75 (v := 160569977245689685673035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 145 (v := 161750568866407096976459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 166 (v := 162931160487124508279883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 10 (v := 165292343728559330886731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 120 (v := 167653526969994153493579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 51 (v := 188904176142907556955211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 132 (v := 190084767763624968258635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 103 (v := 191265359384342379562059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 169 (v := 193626542625777202168907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 121 (v := 195987725867212024775755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 98 (v := 198348909108646847382603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 46 (v := 200710092350081669989451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 5 (v := 203071275591516492596299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 15 (v := 226683108005864718664779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 110 (v := 229044291247299541271627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 87 (v := 231405474488734363878475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 60 (v := 233766657730169186485323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 5 (v := 264462039868821880374347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 24 (v := 266823223110256702981195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 162 (v := 269184406351691525588043) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 8), (9, 10), (11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (80, [(3, 4), (7, 8), (9, 10), (11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (9, 10), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 8), (9, 10), (11, 12)]), (208, [(3, 4), (7, 8), (9, 10), (11, 12)]), (240, [(3, 4), (7, 8), (9, 10), (11, 12)]), (264, [(0, 3), (1, 9), (2, 3), (3, 11), (4, 7), (5, 12), (6, 11), (7, 8), (8, 9), (10, 12)]), (296, [(11, 12)]), (328, [(11, 12)]), (360, [(11, 12)]), (448, [(0, 8), (2, 4), (3, 12), (4, 9), (5, 11), (6, 8), (7, 8), (10, 12)]), (480, [(0, 8), (2, 4), (3, 12), (4, 9), (5, 11), (6, 8), (7, 8), (10, 12)]), (560, [(3, 4), (7, 8), (9, 10), (11, 12)]), (592, [(3, 4), (7, 8), (9, 10), (11, 12)]), (624, [(3, 4), (7, 8), (9, 10), (11, 12)]), (656, [(3, 4), (7, 8), (9, 10), (11, 12)]), (688, [(3, 4), (7, 8), (9, 10), (11, 12)]), (720, [(3, 4), (7, 8), (9, 10), (11, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1064, [(11, 12)]), (1096, [(11, 12)]), (1128, [(11, 12)]), (1288, [(11, 12)]), (1320, [(11, 12)]), (1352, [(11, 12)]), (1384, [(11, 12)]), (2096, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2128, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2160, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2224, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2256, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2288, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2608, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2640, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2672, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2704, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2736, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2768, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2784, [(0, 12), (1, 7), (2, 6), (3, 9), (4, 5), (5, 11), (6, 7), (7, 9), (8, 12), (10, 11), (11, 12)]), (3680, [(0, 12), (1, 6), (2, 9), (3, 5), (4, 10), (5, 11), (6, 9), (7, 12), (8, 9), (9, 11), (11, 12)])]
theorem walked : RowMask.check 9516828121748407371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9516828121748407371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9516828121748407371 keys moves eq walked)
end BirchLeaf4x14
