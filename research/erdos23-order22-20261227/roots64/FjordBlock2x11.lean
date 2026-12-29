import Batch002
import Batch014
import Batch019
import Batch026
import Batch030
import Batch037
import Batch040
import Batch045
import Batch047
import Batch054
import Batch055
import Batch057
import Batch061
import Batch063
import Batch070
import Batch095
import Batch100
import Batch102
import Batch104
import Batch105
import Batch109
import Batch111
import Batch121
import Batch127
import Batch136
import Batch142
import Batch145
import Batch156
import Batch158
import Batch160
import Batch163
import Batch172
import Batch178
import Batch187
import Batch190
import Batch193
import Batch206
import Batch208
import Batch209
import Batch211
import Batch218
import Batch221
import Batch223
import Batch226
import Batch228
import Batch230
import Batch242
import Batch245
import Batch254
import Batch259
import Batch261
import Batch276
import Batch278
import Batch279
import Batch282
import Batch288
import Batch294
import Batch296
import Batch300
import Batch301
import Batch303
import Batch308
import Batch314
import Batch315
import Batch320
import Batch321
import Batch322
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x10
def keys : List Nat := [2739667832684971083, 1183331288550096274507, 3544514529984918881355, 8266881012854564095051, 9447472633571975398475, 10628064254289386701899, 12989247495724209308747, 17711613978593854522443, 28336938565050556253259, 29517530185767967556683, 31878713427202790163531, 36601079910072435377227, 37781671530789846680651, 47226404496529137108043, 66115870428007717962827, 76741195014464419693643, 86185927980203710121035, 105075393911682290975819, 113339535256704170099787, 122784268222443460527179, 141673734153922041381963, 154660241981813565719627, 164104974947552856147019, 182994440879031437001803, 227856922466293066531915, 237301655432032356959307, 256191121363510937814091, 264455262708532816938059, 273899995674272107365451, 292789461605750688220235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 13 (v := 2739667832684971083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 48 (v := 1183331288550096274507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 133 (v := 3544514529984918881355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 45 (v := 8266881012854564095051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 167 (v := 9447472633571975398475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 189 (v := 10628064254289386701899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 173 (v := 12989247495724209308747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 23 (v := 17711613978593854522443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 17 (v := 28336938565050556253259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 50 (v := 29517530185767967556683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 124 (v := 31878713427202790163531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 125 (v := 36601079910072435377227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 55 (v := 37781671530789846680651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 107 (v := 47226404496529137108043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 46 (v := 66115870428007717962827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 8 (v := 76741195014464419693643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 150 (v := 86185927980203710121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 68 (v := 105075393911682290975819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 146 (v := 113339535256704170099787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 22 (v := 122784268222443460527179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 111 (v := 141673734153922041381963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 7 (v := 154660241981813565719627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 2 (v := 164104974947552856147019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 80 (v := 182994440879031437001803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 147 (v := 227856922466293066531915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 99 (v := 237301655432032356959307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 89 (v := 256191121363510937814091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 159 (v := 264455262708532816938059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 111 (v := 273899995674272107365451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 16 (v := 292789461605750688220235) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2), (5, 6), (10, 11)]), (8, [(2, 3), (4, 5), (9, 10)]), (12, [(1, 2), (5, 6), (10, 11)]), (20, [(1, 2), (5, 6), (10, 11)]), (24, [(2, 3), (4, 5), (9, 10)]), (28, [(11, 12)]), (32, [(2, 3), (4, 5), (9, 10)]), (36, [(1, 2), (5, 6), (10, 11)]), (40, [(2, 3), (4, 5), (9, 10)]), (44, [(11, 12)]), (52, [(1, 2), (5, 6), (10, 11)]), (56, [(2, 3), (4, 5), (9, 10)]), (60, [(11, 12)]), (64, [(1, 2), (5, 6), (10, 11)]), (68, [(1, 2), (5, 6), (10, 11)]), (72, [(2, 3), (4, 5), (9, 10)]), (76, [(1, 2), (5, 6), (10, 11)]), (80, [(1, 2), (5, 6), (10, 11)]), (84, [(1, 2), (5, 6), (10, 11)]), (88, [(2, 3), (4, 5), (9, 10)]), (92, [(11, 12)]), (96, [(2, 3), (4, 5), (9, 10)]), (100, [(1, 2), (5, 6), (10, 11)]), (104, [(2, 3), (4, 5), (9, 10)]), (108, [(11, 12)]), (116, [(1, 2), (5, 6), (10, 11)]), (120, [(2, 3), (4, 5), (9, 10)]), (124, [(11, 12)]), (160, [(2, 3), (4, 5), (9, 10)]), (192, [(1, 2), (5, 6), (10, 11)]), (208, [(1, 2), (5, 6), (10, 11)]), (224, [(2, 3), (4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(2, 3), (4, 5), (9, 10)]), (448, [(1, 2), (5, 6), (10, 11)]), (464, [(1, 2), (5, 6), (10, 11)]), (480, [(2, 3), (4, 5), (9, 10)]), (520, [(2, 3), (4, 5), (9, 10)]), (544, [(2, 3), (4, 5), (9, 10)]), (552, [(2, 3), (4, 5), (9, 10)]), (576, [(1, 2), (5, 6), (10, 11)]), (584, [(2, 3), (4, 5), (9, 10)]), (608, [(2, 3), (4, 5), (9, 10)]), (616, [(2, 3), (4, 5), (9, 10)]), (672, [(2, 3), (4, 5), (9, 10)]), (704, [(1, 2), (5, 6), (10, 11)]), (736, [(2, 3), (4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(2, 3), (4, 5), (9, 10)]), (960, [(1, 2), (5, 6), (10, 11)]), (992, [(2, 3), (4, 5), (9, 10)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1028, [(1, 2), (5, 6), (10, 11)]), (1044, [(1, 2), (5, 6), (10, 11)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1092, [(1, 2), (5, 6), (10, 11)]), (1104, [(1, 2), (5, 6), (10, 11)]), (1108, [(1, 2), (5, 6), (10, 11)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1232, [(1, 2), (5, 6), (10, 11)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(2, 3), (4, 5), (9, 10)]), (1488, [(1, 2), (5, 6), (10, 11)]), (1600, [(1, 2), (5, 6), (10, 11)]), (1728, [(1, 2), (5, 6), (10, 11)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(1, 2), (5, 6), (10, 11)]), (2048, [(1, 2), (5, 6), (10, 11)]), (2064, [(1, 2), (5, 6), (10, 11)]), (2080, [(2, 3), (4, 5), (9, 10)]), (2176, [(1, 2), (5, 6), (10, 11)]), (2192, [(1, 2), (5, 6), (10, 11)]), (2208, [(2, 3), (4, 5), (9, 10)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2432, [(1, 2), (5, 6), (10, 11)]), (2448, [(1, 2), (5, 6), (10, 11)]), (2464, [(2, 3), (4, 5), (9, 10)]), (2560, [(1, 2), (5, 6), (10, 11)]), (2592, [(2, 3), (4, 5), (9, 10)]), (2688, [(1, 2), (5, 6), (10, 11)]), (2720, [(2, 3), (4, 5), (9, 10)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2944, [(1, 2), (5, 6), (10, 11)]), (2976, [(2, 3), (4, 5), (9, 10)]), (3072, [(2, 3), (4, 5), (9, 10)]), (3200, [(2, 3), (4, 5), (9, 10)]), (3328, [(7, 8)]), (3344, [(7, 8)]), (3456, [(2, 3), (4, 5), (9, 10)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2739667832684971083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2739667832684971083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2739667832684971083 keys moves eq walked)
end FjordLeaf2x10
namespace FjordLeaf2x11
def keys : List Nat := [2883783020760826955, 1183475403738172130379, 2364067024455583433803, 4725250265890406040651, 5905841886607817344075, 7086433507325228647499, 9447616748760051254347, 10628208369477462557771, 11808799990194873861195, 14169983231629696468043, 28337082680238632109131, 29517674300956043412555, 30698265921673454715979, 33059449163108277322827, 37781815645977922536523, 40142998887412745143371, 42504182128847567750219, 47226548611717212963915, 49587731853152035570763, 51948915094586858177611, 66116014543195793818699, 68477197784630616425547, 70838381026065439032395, 75560747508935084246091, 76741339129652495549515, 80283113991804729459787, 85005480474674374673483, 86186072095391785976907, 89727846957544019887179, 103894946406152955528267, 105075538026870366831691, 108617312889022600741963, 113339679371892245955659, 118062045854761891169355, 122784412337631536383051, 127506778820501181596747, 141673878269110117237835, 146396244751979762451531, 151118611234849407665227, 153479794476284230272075, 160563344200588698092619, 162924527442023520699467, 179452810132067278947403, 181813993373502101554251, 188897543097806569374795, 191258726339241391981643, 198342276063545859802187, 200703459304980682409035, 217231741995024440656971, 219592925236459263263819, 226676474960763731084363, 236121207926503021511755, 255010673857981602366539, 264455406823720892793931, 273900139789460183221323, 292789605720938764076107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 21 (v := 2883783020760826955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 56 (v := 1183475403738172130379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 133 (v := 2364067024455583433803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 73 (v := 4725250265890406040651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 88 (v := 5905841886607817344075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 157 (v := 7086433507325228647499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 174 (v := 9447616748760051254347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 2 (v := 10628208369477462557771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 146 (v := 11808799990194873861195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 167 (v := 14169983231629696468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 23 (v := 28337082680238632109131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 54 (v := 29517674300956043412555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 13 (v := 30698265921673454715979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 178 (v := 33059449163108277322827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 60 (v := 37781815645977922536523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 163 (v := 40142998887412745143371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 24 (v := 42504182128847567750219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 110 (v := 47226548611717212963915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 51 (v := 49587731853152035570763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 22 (v := 51948915094586858177611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 49 (v := 66116014543195793818699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 162 (v := 68477197784630616425547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 52 (v := 70838381026065439032395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 112 (v := 75560747508935084246091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 14 (v := 76741339129652495549515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 90 (v := 80283113991804729459787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 46 (v := 85005480474674374673483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 153 (v := 86186072095391785976907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 18 (v := 89727846957544019887179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 7 (v := 103894946406152955528267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 71 (v := 105075538026870366831691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 112 (v := 108617312889022600741963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 151 (v := 113339679371892245955659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 14 (v := 118062045854761891169355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 25 (v := 122784412337631536383051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 131 (v := 127506778820501181596747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 114 (v := 141673878269110117237835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 0 (v := 146396244751979762451531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 144 (v := 151118611234849407665227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 52 (v := 153479794476284230272075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 137 (v := 160563344200588698092619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 122 (v := 162924527442023520699467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 49 (v := 179452810132067278947403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 165 (v := 181813993373502101554251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 56 (v := 188897543097806569374795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 33 (v := 191258726339241391981643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 9 (v := 198342276063545859802187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 24 (v := 200703459304980682409035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 105 (v := 217231741995024440656971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 25 (v := 219592925236459263263819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 24 (v := 226676474960763731084363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 49 (v := 236121207926503021511755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 164 (v := 255010673857981602366539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 164 (v := 264455406823720892793931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 114 (v := 273900139789460183221323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 19 (v := 292789605720938764076107) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(2, 3), (4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(2, 3), (4, 5), (9, 10), (11, 12)]), (736, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2883783020760826955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2883783020760826955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2883783020760826955 keys moves eq walked)
end FjordLeaf2x11
