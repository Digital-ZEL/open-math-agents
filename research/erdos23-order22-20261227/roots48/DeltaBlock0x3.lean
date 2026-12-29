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
import Batch056
import Batch057
import Batch063
import Batch067
import Batch070
import Batch071
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch094
import Batch101
import Batch109
import Batch110
import Batch126
import Batch135
import Batch144
import Batch162
import Batch171
import Batch177
import Batch183
import Batch195
import Batch199
import Batch202
import Batch204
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
import Batch249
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
import Batch273
import Batch274
import Batch275
import Batch278
import Batch280
import Batch281
import Batch289
import Batch293
import Batch296
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch316
import Batch318
import Batch319
import Batch320
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf0x0
def keys : List Nat := [5932416644875339, 151115733384245291713611]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 25 (v := 5932416644875339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 153 (v := 151115733384245291713611) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 5932416644875339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5932416644875339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5932416644875339 keys moves eq walked)
end DeltaLeaf0x0
namespace DeltaLeaf0x1
def keys : List Nat := [294162792796587083, 1180885783510207890507, 2361477404227619193931, 3542069024945030497355, 4722660645662441800779, 5903252266379853104203, 7083843887097264407627, 8264435507814675711051, 9445027128532087014475, 11806210369966909621323, 14167393611401732228171, 16528576852836554835019, 18889760094271377441867, 20070351714988788745291, 21250943335706200048715, 22431534956423611352139, 23612126577141022655563, 24792718197858433958987, 25973309818575845262411, 28334493060010667869259, 30695676301445490476107, 37779226025749958296651, 42501592508619603510347, 47223958991489248724043, 51946325474358893937739, 75558157888707120006219, 76738749509424531309643, 80280524371576765219915, 81461115992294176523339, 94447623820185700861003, 95628215440903112164427, 99169990303055346074699, 100350581923772757378123, 113337089751664281715787, 118059456234533926929483, 151116021614621443425355, 152296613235338854728779, 153477204856056266032203, 154657796476773677335627, 155838388097491088639051, 157018979718208499942475, 158199571338925911245899, 159380162959643322549323, 160560754580360733852747, 162921937821795556459595, 165283121063230379066443, 167644304304665201673291, 170005487546100024280139, 171186079166817435583563, 172366670787534846886987, 173547262408252258190411, 174727854028969669493835, 175908445649687080797259, 177089037270404492100683, 179450220511839314707531, 181811403753274137314379, 188894953477578605134923, 193617319960448250348619, 198339686443317895562315, 203062052926187540776011, 226673885340535766844491, 227854476961253178147915, 231396251823405412058187, 232576843444122823361611, 245563351272014347699275, 246743942892731759002699, 250285717754883992912971, 251466309375601404216395, 264452817203492928554059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 83 (v := 294162792796587083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 47 (v := 1180885783510207890507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 84 (v := 2361477404227619193931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 5 (v := 3542069024945030497355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 166 (v := 4722660645662441800779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 155 (v := 5903252266379853104203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 181 (v := 7083843887097264407627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 168 (v := 8264435507814675711051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 96 (v := 9445027128532087014475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 187 (v := 11806210369966909621323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 1 (v := 14167393611401732228171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 148 (v := 16528576852836554835019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 114 (v := 18889760094271377441867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 162 (v := 20070351714988788745291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 59 (v := 21250943335706200048715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 70 (v := 22431534956423611352139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 63 (v := 23612126577141022655563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 87 (v := 24792718197858433958987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 138 (v := 25973309818575845262411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 178 (v := 28334493060010667869259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 91 (v := 30695676301445490476107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 182 (v := 37779226025749958296651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 25 (v := 42501592508619603510347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 112 (v := 47223958991489248724043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 126 (v := 51946325474358893937739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 45 (v := 75558157888707120006219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 121 (v := 76738749509424531309643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 85 (v := 80280524371576765219915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 56 (v := 81461115992294176523339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 33 (v := 94447623820185700861003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 149 (v := 95628215440903112164427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 35 (v := 99169990303055346074699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 103 (v := 100350581923772757378123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 177 (v := 113337089751664281715787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 94 (v := 118059456234533926929483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 21 (v := 151116021614621443425355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 14 (v := 152296613235338854728779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 134 (v := 153477204856056266032203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 168 (v := 154657796476773677335627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 142 (v := 155838388097491088639051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 191 (v := 157018979718208499942475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 5 (v := 158199571338925911245899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 147 (v := 159380162959643322549323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 67 (v := 160560754580360733852747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 41 (v := 162921937821795556459595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 54 (v := 165283121063230379066443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 71 (v := 167644304304665201673291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 46 (v := 170005487546100024280139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 143 (v := 171186079166817435583563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 74 (v := 172366670787534846886987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 132 (v := 173547262408252258190411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 181 (v := 174727854028969669493835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 187 (v := 175908445649687080797259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 66 (v := 177089037270404492100683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 19 (v := 179450220511839314707531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 105 (v := 181811403753274137314379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 185 (v := 188894953477578605134923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 89 (v := 193617319960448250348619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 16 (v := 198339686443317895562315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 122 (v := 203062052926187540776011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 152 (v := 226673885340535766844491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 112 (v := 227854476961253178147915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 15 (v := 231396251823405412058187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 141 (v := 232576843444122823361611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 129 (v := 245563351272014347699275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 180 (v := 246743942892731759002699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 65 (v := 250285717754883992912971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 28 (v := 251466309375601404216395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 7 (v := 264452817203492928554059) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(368, [(3, 4), (6, 7), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2416, [(3, 4), (6, 7), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 294162792796587083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 294162792796587083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 294162792796587083 keys moves eq walked)
end DeltaLeaf0x1
namespace DeltaLeaf0x2
def keys : List Nat := [582393168948298827, 1181174013886359602251, 2361765634603770905675, 4722948876038593512523, 7084132117473416119371, 9445315358908238726219, 11806498600343061333067, 14167681841777883939915, 16528865083212706546763, 18890048324647529153611, 21251231566082351760459, 23612414807517174367307, 25973598048951996974155, 28334781290386819581003, 30695964531821642187851, 37779514256126110008395, 42501880738995755222091, 47224247221865400435787, 51946613704735045649483, 75558446119083271717963, 80280812601952916931659, 94447912050561852572747, 99170278533431497786443, 113337377982040433427531, 118059744464910078641227, 151116309844997595137099, 153477493086432417743947, 155838676327867240350795, 158199859569302062957643, 160561042810736885564491, 162922226052171708171339, 165283409293606530778187, 167644592535041353385035, 170005775776476175991883, 172366959017910998598731, 174728142259345821205579, 177089325500780643812427, 179450508742215466419275, 181811691983650289026123, 188895241707954756846667, 193617608190824402060363, 198339974673694047274059, 203062341156563692487755, 226674173570911918556235, 231396540053781563769931, 245563639502390499411019, 250286005985260144624715, 264453105433869080265803, 269175471916738725479499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 132 (v := 582393168948298827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 94 (v := 1181174013886359602251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 129 (v := 2361765634603770905675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 18 (v := 4722948876038593512523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 26 (v := 7084132117473416119371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 138 (v := 9445315358908238726219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 27 (v := 11806498600343061333067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 29 (v := 14167681841777883939915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 169 (v := 16528865083212706546763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 151 (v := 18890048324647529153611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 86 (v := 21251231566082351760459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 93 (v := 23612414807517174367307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 158 (v := 25973598048951996974155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 23 (v := 28334781290386819581003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 114 (v := 30695964531821642187851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 33 (v := 37779514256126110008395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 61 (v := 42501880738995755222091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 141 (v := 47224247221865400435787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 141 (v := 51946613704735045649483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 86 (v := 75558446119083271717963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 121 (v := 80280812601952916931659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 57 (v := 94447912050561852572747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 52 (v := 99170278533431497786443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 13 (v := 113337377982040433427531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 116 (v := 118059744464910078641227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 69 (v := 151116309844997595137099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 178 (v := 153477493086432417743947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 185 (v := 155838676327867240350795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 41 (v := 158199859569302062957643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 108 (v := 160561042810736885564491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 72 (v := 162922226052171708171339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 81 (v := 165283409293606530778187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 91 (v := 167644592535041353385035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 82 (v := 170005775776476175991883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 101 (v := 172366959017910998598731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 18 (v := 174728142259345821205579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 86 (v := 177089325500780643812427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 55 (v := 179450508742215466419275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 127 (v := 181811691983650289026123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 36 (v := 188895241707954756846667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 124 (v := 193617608190824402060363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 45 (v := 198339974673694047274059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 137 (v := 203062341156563692487755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 1 (v := 226674173570911918556235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 50 (v := 231396540053781563769931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 153 (v := 245563639502390499411019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 81 (v := 250286005985260144624715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 34 (v := 264453105433869080265803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 52 (v := 269175471916738725479499) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 582393168948298827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 582393168948298827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 582393168948298827 keys moves eq walked)
end DeltaLeaf0x2
namespace DeltaLeaf0x3
def keys : List Nat := [1158853921251722315, 2362342095356074329163, 4723525336790896936011, 9445891819660542149707, 14168258302530187363403, 18890624785399832577099, 23612991268269477790795, 28335357751139123004491, 37780090716878413431883, 42502457199748058645579, 47224823682617703859275, 51947190165487349072971, 75559022579835575141451, 80281389062705220355147, 94448488511314155996235, 99170854994183801209931, 113337954442792736851019, 118060320925662382064715, 151116886305749898560587, 155839252788619543774283, 160561619271489188987979, 165283985754358834201675, 170006352237228479415371, 174728718720098124629067, 179451085202967769842763, 188895818168707060270155, 193618184651576705483851, 198340551134446350697547, 203062917617315995911243, 226674750031664221979723, 231397116514533867193419, 245564215963142802834507, 250286582446012448048203, 264453681894621383689291, 269176048377491028902987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 14 (v := 1158853921251722315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 11 (v := 2362342095356074329163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 84 (v := 4723525336790896936011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 5 (v := 9445891819660542149707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 73 (v := 14168258302530187363403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 10 (v := 18890624785399832577099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 134 (v := 23612991268269477790795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 74 (v := 28335357751139123004491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 89 (v := 37780090716878413431883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 109 (v := 42502457199748058645579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 185 (v := 47224823682617703859275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 162 (v := 51947190165487349072971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 148 (v := 75559022579835575141451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 176 (v := 80281389062705220355147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 86 (v := 94448488511314155996235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 75 (v := 99170854994183801209931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 47 (v := 113337954442792736851019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 145 (v := 118060320925662382064715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 141 (v := 151116886305749898560587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 58 (v := 155839252788619543774283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 165 (v := 160561619271489188987979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 122 (v := 165283985754358834201675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 132 (v := 170006352237228479415371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 58 (v := 174728718720098124629067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 104 (v := 179451085202967769842763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 92 (v := 188895818168707060270155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 172 (v := 193618184651576705483851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 89 (v := 198340551134446350697547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 157 (v := 203062917617315995911243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 62 (v := 226674750031664221979723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 101 (v := 231397116514533867193419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 179 (v := 245564215963142802834507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 100 (v := 250286582446012448048203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 68 (v := 264453681894621383689291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 79 (v := 269176048377491028902987) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1158853921251722315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1158853921251722315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1158853921251722315 keys moves eq walked)
end DeltaLeaf0x3
