import Batch000
import Batch011
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch054
import Batch056
import Batch057
import Batch061
import Batch062
import Batch063
import Batch066
import Batch067
import Batch069
import Batch093
import Batch094
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch121
import Batch126
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
import Batch155
import Batch158
import Batch159
import Batch161
import Batch162
import Batch177
import Batch186
import Batch192
import Batch205
import Batch209
import Batch210
import Batch211
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch249
import Batch251
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch263
import Batch264
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch289
import Batch292
import Batch293
import Batch295
import Batch296
import Batch297
import Batch300
import Batch301
import Batch310
import Batch313
import Batch315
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
namespace FjordLeaf3x0
def keys : List Nat := [1971840452953163, 151115729423669099791435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 14 (v := 1971840452953163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 141 (v := 151115729423669099791435) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 1971840452953163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1971840452953163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1971840452953163 keys moves eq walked)
end FjordLeaf3x0
namespace FjordLeaf3x1
def keys : List Nat := [290202216604664907, 590586012575310316619, 1180881822934015968331, 2361473443651427271755, 3542065064368838575179, 4722656685086249878603, 5903248305803661182027, 7083839926521072485451, 8264431547238483788875, 9445023167955895092299, 10625614788673306395723, 11806206409390717699147, 12986798030108129002571, 14167389650825540305995, 15347981271542951609419, 16528572892260362912843, 17709164512977774216267, 28334489099434475947083, 29515080720151887250507, 30695672340869298553931, 31876263961586709857355, 33056855582304121160779, 34237447203021532464203, 35418038823738943767627, 36598630444456355071051, 37779222065173766374475, 40140405306608588981323, 42501588548043411588171, 44862771789478234195019, 47223955030913056801867, 49585138272347879408715, 51946321513782702015563, 54307504755217524622411, 66113420962391637656651, 68474604203826460263499, 70835787445261282870347, 73196970686696105477195, 75558153928130928084043, 80280520411000573297739, 85002886893870218511435, 89725253376739863725131, 103892352825348799366219, 108614719308218444579915, 113337085791088089793611, 118059452273957735007307, 122781818756827380221003, 127504185239697025434699, 141671284688305961075787, 146393651171175606289483, 151116017654045251503179, 152296609274762662806603, 153477200895480074110027, 154657792516197485413451, 155838384136914896716875, 157018975757632308020299, 158199567378349719323723, 159380158999067130627147, 160560750619784541930571, 161741342240501953233995, 162921933861219364537419, 164102525481936775840843, 165283117102654187144267, 166463708723371598447691, 167644300344089009751115, 168824891964806421054539, 179450216551263122785355, 180630808171980534088779, 181811399792697945392203, 182991991413415356695627, 184172583034132767999051, 185353174654850179302475, 186533766275567590605899, 187714357896285001909323, 188894949517002413212747, 191256132758437235819595, 193617315999872058426443, 195978499241306881033291, 198339682482741703640139, 200700865724176526246987, 203062048965611348853835, 205423232207046171460683, 217229148414220284494923, 219590331655655107101771, 221951514897089929708619, 224312698138524752315467, 226673881379959574922315, 231396247862829220136011, 236118614345698865349707, 240840980828568510563403, 255008080277177446204491, 259730446760047091418187, 264452813242916736631883, 269175179725786381845579, 273897546208656027059275, 278619912691525672272971, 292787012140134607914059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 77 (v := 290202216604664907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 157 (v := 590586012575310316619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 41 (v := 1180881822934015968331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 80 (v := 2361473443651427271755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 0 (v := 3542065064368838575179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 160 (v := 4722656685086249878603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 150 (v := 5903248305803661182027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 177 (v := 7083839926521072485451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 163 (v := 8264431547238483788875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 91 (v := 9445023167955895092299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 104 (v := 10625614788673306395723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 184 (v := 11806206409390717699147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 120 (v := 12986798030108129002571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 189 (v := 14167389650825540305995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 110 (v := 15347981271542951609419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 146 (v := 16528572892260362912843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 172 (v := 17709164512977774216267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 174 (v := 28334489099434475947083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 179 (v := 29515080720151887250507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 89 (v := 30695672340869298553931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 83 (v := 31876263961586709857355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 59 (v := 33056855582304121160779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 98 (v := 34237447203021532464203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 55 (v := 35418038823738943767627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 96 (v := 36598630444456355071051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 177 (v := 37779222065173766374475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 48 (v := 40140405306608588981323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 21 (v := 42501588548043411588171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 123 (v := 44862771789478234195019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 109 (v := 47223955030913056801867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 148 (v := 49585138272347879408715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 123 (v := 51946321513782702015563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 151 (v := 54307504755217524622411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 143 (v := 66113420962391637656651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 111 (v := 68474604203826460263499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 173 (v := 70835787445261282870347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 85 (v := 73196970686696105477195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 41 (v := 75558153928130928084043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 81 (v := 80280520411000573297739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 116 (v := 85002886893870218511435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 133 (v := 89725253376739863725131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 102 (v := 103892352825348799366219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 49 (v := 108614719308218444579915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 173 (v := 113337085791088089793611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 90 (v := 118059452273957735007307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 140 (v := 122781818756827380221003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 93 (v := 127504185239697025434699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 60 (v := 141671284688305961075787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 144 (v := 146393651171175606289483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 15 (v := 151116017654045251503179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 8 (v := 152296609274762662806603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 130 (v := 153477200895480074110027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 163 (v := 154657792516197485413451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 136 (v := 155838384136914896716875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 186 (v := 157018975757632308020299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 1 (v := 158199567378349719323723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 142 (v := 159380158999067130627147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 62 (v := 160560750619784541930571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 92 (v := 161741342240501953233995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 38 (v := 162921933861219364537419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 174 (v := 164102525481936775840843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 50 (v := 165283117102654187144267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 0 (v := 166463708723371598447691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 69 (v := 167644300344089009751115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 2 (v := 168824891964806421054539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 15 (v := 179450216551263122785355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 24 (v := 180630808171980534088779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 103 (v := 181811399792697945392203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 64 (v := 182991991413415356695627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 115 (v := 184172583034132767999051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 83 (v := 185353174654850179302475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 107 (v := 186533766275567590605899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 156 (v := 187714357896285001909323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 180 (v := 188894949517002413212747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 163 (v := 191256132758437235819595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 85 (v := 193617315999872058426443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 51 (v := 195978499241306881033291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 13 (v := 198339682482741703640139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 164 (v := 200700865724176526246987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 119 (v := 203062048965611348853835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 50 (v := 205423232207046171460683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 12 (v := 217229148414220284494923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 191 (v := 219590331655655107101771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 55 (v := 221951514897089929708619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 121 (v := 224312698138524752315467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 148 (v := 226673881379959574922315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 11 (v := 231396247862829220136011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 119 (v := 236118614345698865349707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 171 (v := 240840980828568510563403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 67 (v := 255008080277177446204491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 116 (v := 259730446760047091418187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 3 (v := 264452813242916736631883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 35 (v := 269175179725786381845579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 38 (v := 273897546208656027059275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 6 (v := 278619912691525672272971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 157 (v := 292787012140134607914059) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (520, [(11, 12)]), (552, [(11, 12)]), (584, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 290202216604664907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 290202216604664907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 290202216604664907 keys moves eq walked)
end FjordLeaf3x1
namespace FjordLeaf3x2
def keys : List Nat := [578432592756376651, 1181170053310167680075, 2361761674027578983499, 4722944915462401590347, 7084128156897224197195, 9445311398332046804043, 11806494639766869410891, 14167677881201692017739, 16528861122636514624587, 28334777329810627658827, 30695960571245450265675, 33057143812680272872523, 35418327054115095479371, 37779510295549918086219, 40140693536984740693067, 42501876778419563299915, 44863060019854385906763, 47224243261289208513611, 49585426502724031120459, 51946609744158853727307, 54307792985593676334155, 66113709192767789368395, 68474892434202611975243, 70836075675637434582091, 73197258917072257188939, 75558442158507079795787, 80280808641376725009483, 85003175124246370223179, 89725541607116015436875, 103892641055724951077963, 108615007538594596291659, 113337374021464241505355, 118059740504333886719051, 122782106987203531932747, 127504473470073177146443, 141671572918682112787531, 146393939401551758001227, 151116305884421403214923, 153477489125856225821771, 155838672367291048428619, 158199855608725871035467, 160561038850160693642315, 162922222091595516249163, 165283405333030338856011, 167644588574465161462859, 179450504781639274497099, 181811688023074097103947, 184172871264508919710795, 186534054505943742317643, 188895237747378564924491, 191256420988813387531339, 193617604230248210138187, 195978787471683032745035, 198339970713117855351883, 200701153954552677958731, 203062337195987500565579, 205423520437422323172427, 217229436644596436206667, 219590619886031258813515, 221951803127466081420363, 224312986368900904027211, 226674169610335726634059, 231396536093205371847755, 236118902576075017061451, 240841269058944662275147, 255008368507553597916235, 259730734990423243129931, 264453101473292888343627, 269175467956162533557323, 273897834439032178771019, 278620200921901823984715, 292787300370510759625803, 297509666853380404839499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 123 (v := 578432592756376651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 86 (v := 1181170053310167680075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 120 (v := 2361761674027578983499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 10 (v := 4722944915462401590347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 20 (v := 7084128156897224197195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 133 (v := 9445311398332046804043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 24 (v := 11806494639766869410891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 25 (v := 14167677881201692017739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 167 (v := 16528861122636514624587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 19 (v := 28334777329810627658827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 112 (v := 30695960571245450265675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 78 (v := 33057143812680272872523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 68 (v := 35418327054115095479371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 26 (v := 37779510295549918086219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 72 (v := 40140693536984740693067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 55 (v := 42501876778419563299915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 144 (v := 44863060019854385906763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 139 (v := 47224243261289208513611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 166 (v := 49585426502724031120459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 139 (v := 51946609744158853727307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 161 (v := 54307792985593676334155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 157 (v := 66113709192767789368395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 118 (v := 68474892434202611975243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 183 (v := 70836075675637434582091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 90 (v := 73197258917072257188939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 79 (v := 75558442158507079795787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 115 (v := 80280808641376725009483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 136 (v := 85003175124246370223179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 145 (v := 89725541607116015436875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 118 (v := 103892641055724951077963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 59 (v := 108615007538594596291659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 6 (v := 113337374021464241505355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 111 (v := 118059740504333886719051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 153 (v := 122782106987203531932747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 99 (v := 127504473470073177146443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 67 (v := 141671572918682112787531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 151 (v := 146393939401551758001227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 60 (v := 151116305884421403214923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 169 (v := 153477489125856225821771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 177 (v := 155838672367291048428619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 35 (v := 158199855608725871035467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 103 (v := 160561038850160693642315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 69 (v := 162922222091595516249163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 77 (v := 165283405333030338856011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 89 (v := 167644588574465161462859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 51 (v := 179450504781639274497099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 125 (v := 181811688023074097103947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 131 (v := 184172871264508919710795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 115 (v := 186534054505943742317643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 29 (v := 188895237747378564924491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 187 (v := 191256420988813387531339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 118 (v := 193617604230248210138187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 72 (v := 195978787471683032745035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 43 (v := 198339970713117855351883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 182 (v := 200701153954552677958731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 135 (v := 203062337195987500565579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 57 (v := 205423520437422323172427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 25 (v := 217229436644596436206667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 5 (v := 219590619886031258813515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 63 (v := 221951803127466081420363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 125 (v := 224312986368900904027211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 186 (v := 226674169610335726634059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 44 (v := 231396536093205371847755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 139 (v := 236118902576075017061451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 182 (v := 240841269058944662275147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 83 (v := 255008368507553597916235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 124 (v := 259730734990423243129931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 27 (v := 264453101473292888343627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 47 (v := 269175467956162533557323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 51 (v := 273897834439032178771019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 11 (v := 278620200921901823984715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 164 (v := 292787300370510759625803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 46 (v := 297509666853380404839499) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)])]
theorem walked : RowMask.check 578432592756376651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 578432592756376651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 578432592756376651 keys moves eq walked)
end FjordLeaf3x2
