import Batch003
import Batch015
import Batch020
import Batch027
import Batch031
import Batch038
import Batch041
import Batch049
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch073
import Batch079
import Batch082
import Batch085
import Batch087
import Batch088
import Batch090
import Batch091
import Batch092
import Batch095
import Batch096
import Batch100
import Batch102
import Batch106
import Batch107
import Batch112
import Batch122
import Batch128
import Batch133
import Batch137
import Batch142
import Batch145
import Batch148
import Batch152
import Batch153
import Batch156
import Batch159
import Batch160
import Batch165
import Batch172
import Batch179
import Batch183
import Batch187
import Batch190
import Batch193
import Batch194
import Batch196
import Batch200
import Batch203
import Batch204
import Batch206
import Batch208
import Batch209
import Batch210
import Batch212
import Batch218
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch232
import Batch242
import Batch247
import Batch266
import Batch271
import Batch273
import Batch283
import Batch288
import Batch290
import Batch298
import Batch299
import Batch304
import Batch318
import Batch323
import Batch325
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x13
def keys : List Nat := [6342406797093012555, 1186934027514504315979, 3548117268949326922827, 4728708889666738226251, 5909300510384149529675, 9451075372536383439947, 10631666993253794743371, 12992850234688617350219, 14173441855406028653643, 15354033476123439957067, 18895808338275673867339, 20076399958993085170763, 22437583200427907777611, 23618174821145319081035, 24798766441862730384459, 28340541304014964294731, 29521132924732375598155, 33062907786884609508427, 34243499407602020811851, 37785274269754254722123, 42507640752623899935819, 47230007235493545149515, 51952373718363190363211, 56674740201232835576907, 61397106684102480790603, 66119473166972126004299, 70841839649841771217995, 76744797753428827735115, 81467164236298472948811, 86189530719168118162507, 90911897202037763376203, 95634263684907408589899, 100356630167777053803595, 105078996650646699017291, 109801363133516344230987, 113343137995668578141259, 118065504478538223354955, 122787870961407868568651, 127510237444277513782347, 132232603927147158996043, 136954970410016804209739, 141677336892886449423435, 146399703375756094637131, 151122069858625739850827, 155844436341495385064523, 170011535790104320705611, 174733902272973965919307, 188901001721582901560395, 193623368204452546774091, 207790467653061482415179, 212512834135931127628875, 264458865447497224979531, 269181231930366870193227, 283348331378975805834315, 288070697861845451048011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 127 (v := 6342406797093012555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 23 (v := 1186934027514504315979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 37 (v := 3548117268949326922827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 101 (v := 4728708889666738226251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 17 (v := 5909300510384149529675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 17 (v := 9451075372536383439947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 94 (v := 10631666993253794743371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 36 (v := 12992850234688617350219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 71 (v := 14173441855406028653643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 11 (v := 15354033476123439957067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 14 (v := 18895808338275673867339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 141 (v := 20076399958993085170763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 137 (v := 22437583200427907777611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 178 (v := 23618174821145319081035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 184 (v := 24798766441862730384459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 189 (v := 28340541304014964294731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 98 (v := 29521132924732375598155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 37 (v := 33062907786884609508427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 161 (v := 34243499407602020811851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 122 (v := 37785274269754254722123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 19 (v := 42507640752623899935819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 69 (v := 47230007235493545149515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 73 (v := 51952373718363190363211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 147 (v := 56674740201232835576907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 117 (v := 61397106684102480790603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 114 (v := 66119473166972126004299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 89 (v := 70841839649841771217995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 116 (v := 76744797753428827735115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 181 (v := 81467164236298472948811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 181 (v := 86189530719168118162507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 98 (v := 90911897202037763376203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 35 (v := 95634263684907408589899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 148 (v := 100356630167777053803595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 86 (v := 105078996650646699017291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 132 (v := 109801363133516344230987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 121 (v := 113343137995668578141259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 113 (v := 118065504478538223354955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 96 (v := 122787870961407868568651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 158 (v := 127510237444277513782347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 135 (v := 132232603927147158996043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 142 (v := 136954970410016804209739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 149 (v := 141677336892886449423435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 27 (v := 146399703375756094637131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 48 (v := 151122069858625739850827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 80 (v := 155844436341495385064523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 132 (v := 170011535790104320705611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 23 (v := 174733902272973965919307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 107 (v := 188901001721582901560395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 152 (v := 193623368204452546774091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 51 (v := 207790467653061482415179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 131 (v := 212512834135931127628875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 116 (v := 264458865447497224979531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 154 (v := 269181231930366870193227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 83 (v := 283348331378975805834315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 139 (v := 288070697861845451048011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (112, [(11, 12)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (240, [(11, 12)]), (288, [(4, 5), (9, 10)]), (352, [(4, 5), (9, 10)]), (368, [(11, 12)]), (416, [(4, 5), (9, 10)]), (432, [(11, 12)]), (480, [(4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (800, [(4, 5), (9, 10)]), (864, [(4, 5), (9, 10)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(4, 5), (9, 10)]), (1344, [(4, 5), (9, 10)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)]), (3328, [(4, 5), (9, 10)]), (3392, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 6342406797093012555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6342406797093012555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6342406797093012555 keys moves eq walked)
end FjordLeaf1x13
namespace FjordLeaf1x14
def keys : List Nat := [6918867549396436043, 4729285350419041649739, 9451651833288686863435, 14174018316158332077131, 18896384799027977290827, 23618751281897622504523, 28341117764767267718219, 37785850730506558145611, 42508217213376203359307, 47230583696245848573003, 56675316661985139000395, 66120049627724429427787, 113343714456420881564747, 118066080939290526778443, 122788447422160171992139, 132233180387899462419531, 141677913353638752846923, 151122646319378043274315, 170012112250856624129099, 188901578182335204983883, 207791044113813785838667, 264459441908249528403019, 283348907839728109257803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 150 (v := 6918867549396436043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 120 (v := 4729285350419041649739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 33 (v := 9451651833288686863435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 83 (v := 14174018316158332077131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 37 (v := 18896384799027977290827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 2 (v := 23618751281897622504523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 13 (v := 28341117764767267718219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 140 (v := 37785850730506558145611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 33 (v := 42508217213376203359307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 84 (v := 47230583696245848573003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 157 (v := 56675316661985139000395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 123 (v := 66120049627724429427787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 133 (v := 113343714456420881564747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 123 (v := 118066080939290526778443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 103 (v := 122788447422160171992139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 140 (v := 132233180387899462419531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 153 (v := 141677913353638752846923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 71 (v := 151122646319378043274315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 155 (v := 170012112250856624129099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 124 (v := 188901578182335204983883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 61 (v := 207791044113813785838667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 126 (v := 264459441908249528403019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 88 (v := 283348907839728109257803) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (704, [(11, 12)]), (832, [(7, 8), (11, 12)]), (960, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(11, 12)]), (1280, [(4, 5), (9, 10)]), (1344, [(7, 8), (11, 12)]), (1408, [(4, 5), (9, 10)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)]), (3072, [(4, 5), (9, 10)]), (3328, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 6918867549396436043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6918867549396436043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6918867549396436043 keys moves eq walked)
end FjordLeaf1x14
namespace FjordLeaf1x15
def keys : List Nat := [7495328301699859531, 1188086949019111162955, 2368678569736522466379, 4729861811171345073227, 5910453431888756376651, 7091045052606167680075, 9452228294040990286923, 10632819914758401590347, 11813411535475812893771, 14174594776910635500619, 15355186397628046804043, 16535778018345458107467, 18896961259780280714315, 20077552880497692017739, 21258144501215103321163, 23619327742649925928011, 24799919363367337231435, 25980510984084748534859, 28341694225519571141707, 29522285846236982445131, 30702877466954393748555, 33064060708389216355403, 37786427191258861569099, 40147610432693684175947, 42508793674128506782795, 44869976915563329389643, 47231160156998151996491, 49592343398432974603339, 51953526639867797210187, 56675893122737442423883, 59037076364172265030731, 61398259605607087637579, 66120626088476732851275, 68481809329911555458123, 70842992571346378064971, 75565359054216023278667, 76745950674933434582091, 80287725537085668492363, 81468317157803079795787, 85010092019955313706059, 86190683640672725009483, 89732458502824958919755, 94454824985694604133451, 95635416606412015436875, 99177191468564249347147, 103899557951433894560843, 105080149572151305864267, 108621924434303539774539, 113344290917173184988235, 118066657400042830201931, 122789023882912475415627, 127511390365782120629323, 132233756848651765843019, 136956123331521411056715, 141678489814391056270411, 146400856297260701484107, 151123222780130346697803, 153484406021565169304651, 170012688711608927552587, 172373871953043750159435, 188902154643087508407371, 191263337884522331014219, 207791620574566089262155, 210152803816000911869003, 226681086506044670116939, 245570552437523250971723, 264460018369001831826507, 283349484300480412681291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 183 (v := 7495328301699859531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 43 (v := 1188086949019111162955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 191 (v := 2368678569736522466379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 135 (v := 4729861811171345073227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 30 (v := 5910453431888756376651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 155 (v := 7091045052606167680075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 45 (v := 9452228294040990286923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 108 (v := 10632819914758401590347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 148 (v := 11813411535475812893771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 89 (v := 14174594776910635500619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 21 (v := 15355186397628046804043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 129 (v := 16535778018345458107467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 69 (v := 18896961259780280714315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 157 (v := 20077552880497692017739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 159 (v := 21258144501215103321163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 14 (v := 23619327742649925928011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 1 (v := 24799919363367337231435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 115 (v := 25980510984084748534859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 22 (v := 28341694225519571141707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 109 (v := 29522285846236982445131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 129 (v := 30702877466954393748555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 45 (v := 33064060708389216355403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 169 (v := 37786427191258861569099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 123 (v := 40147610432693684175947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 48 (v := 42508793674128506782795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 119 (v := 44869976915563329389643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 93 (v := 47231160156998151996491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 144 (v := 49592343398432974603339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 80 (v := 51953526639867797210187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 168 (v := 56675893122737442423883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 26 (v := 59037076364172265030731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 127 (v := 61398259605607087637579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 128 (v := 66120626088476732851275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 14 (v := 68481809329911555458123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 95 (v := 70842992571346378064971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 25 (v := 75565359054216023278667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 126 (v := 76745950674933434582091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 116 (v := 80287725537085668492363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 188 (v := 81468317157803079795787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 160 (v := 85010092019955313706059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 186 (v := 86190683640672725009483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 65 (v := 89732458502824958919755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 142 (v := 94454824985694604133451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 41 (v := 95635416606412015436875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 24 (v := 99177191468564249347147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 85 (v := 103899557951433894560843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 89 (v := 105080149572151305864267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 150 (v := 108621924434303539774539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 153 (v := 113344290917173184988235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 130 (v := 118066657400042830201931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 108 (v := 122789023882912475415627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 162 (v := 127511390365782120629323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 145 (v := 132233756848651765843019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 147 (v := 136956123331521411056715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 157 (v := 141678489814391056270411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 31 (v := 146400856297260701484107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 103 (v := 151123222780130346697803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 151 (v := 153484406021565169304651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 187 (v := 170012688711608927552587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 13 (v := 172373871953043750159435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 153 (v := 188902154643087508407371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 93 (v := 191263337884522331014219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 72 (v := 207791620574566089262155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 45 (v := 210152803816000911869003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 120 (v := 226681086506044670116939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 31 (v := 245570552437523250971723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 143 (v := 264460018369001831826507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 93 (v := 283349484300480412681291) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (864, [(4, 5), (7, 8), (9, 10), (11, 12)]), (992, [(4, 5), (9, 10), (11, 12)]), (1232, [(11, 12)]), (1360, [(7, 8), (11, 12)]), (1488, [(11, 12)])]
theorem walked : RowMask.check 7495328301699859531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7495328301699859531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7495328301699859531 keys moves eq walked)
end FjordLeaf1x15
