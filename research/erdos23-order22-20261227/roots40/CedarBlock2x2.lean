import Batch000
import Batch013
import Batch018
import Batch025
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch056
import Batch057
import Batch070
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch109
import Batch110
import Batch119
import Batch126
import Batch131
import Batch162
import Batch171
import Batch177
import Batch183
import Batch186
import Batch195
import Batch199
import Batch202
import Batch204
import Batch210
import Batch211
import Batch216
import Batch217
import Batch220
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch251
import Batch252
import Batch253
import Batch259
import Batch264
import Batch269
import Batch270
import Batch271
import Batch272
import Batch273
import Batch274
import Batch280
import Batch281
import Batch287
import Batch289
import Batch292
import Batch301
import Batch308
import Batch310
import Batch312
import Batch313
import Batch316
import Batch318
import Batch319
import Batch320
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf2x0
def keys : List Nat := [1436513598899275, 151115728888342245737547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 10 (v := 1436513598899275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 137 (v := 151115728888342245737547) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 1436513598899275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1436513598899275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1436513598899275 keys moves eq walked)
end CedarLeaf2x0
namespace CedarLeaf2x1
def keys : List Nat := [289666889750611019, 1180881287607161914443, 2361472908324573217867, 3542064529041984521291, 4722656149759395824715, 5903247770476807128139, 7083839391194218431563, 8264431011911629734987, 9445022632629041038411, 11806205874063863645259, 18889755598368331465803, 20070347219085742769227, 21250938839803154072651, 22431530460520565376075, 23612122081237976679499, 24792713701955387982923, 25973305322672799286347, 27153896943390210589771, 37779221529846912320587, 38959813150564323624011, 42501588012716557534283, 43682179633433968837707, 75558153392804074030155, 76738745013521485333579, 80280519875673719243851, 81461111496391130547275, 85002886358543364457547, 94447619324282654884939, 95628210945000066188363, 99169985807152300098635, 100350577427869711402059, 113337085255761235739723, 114517676876478647043147, 118059451738630880953419, 119240043359348292256843, 151116017118718397449291, 152296608739435808752715, 153477200360153220056139, 154657791980870631359563, 155838383601588042662987, 157018975222305453966411, 158199566843022865269835, 159380158463740276573259, 160560750084457687876683, 162921933325892510483531, 170005483050196978304075, 171186074670914389607499, 172366666291631800910923, 173547257912349212214347, 174727849533066623517771, 175908441153784034821195, 177089032774501446124619, 178269624395218857428043, 188894948981675559158859, 190075540602392970462283, 193617315464545204372555, 194797907085262615675979, 226673880844632720868427, 227854472465350132171851, 231396247327502366082123, 232576838948219777385547, 236118613810372011295819, 245563346776111301723211, 246743938396828713026635, 250285713258980946936907, 251466304879698358240331, 264452812707589882577995, 265633404328307293881419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 75 (v := 289666889750611019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 39 (v := 1180881287607161914443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 78 (v := 2361472908324573217867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 190 (v := 3542064529041984521291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 158 (v := 4722656149759395824715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 148 (v := 5903247770476807128139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 175 (v := 7083839391194218431563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 161 (v := 8264431011911629734987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 89 (v := 9445022632629041038411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 182 (v := 11806205874063863645259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 109 (v := 18889755598368331465803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 157 (v := 20070347219085742769227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 55 (v := 21250938839803154072651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 66 (v := 22431530460520565376075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 58 (v := 23612122081237976679499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 82 (v := 24792713701955387982923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 134 (v := 25973305322672799286347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 91 (v := 27153896943390210589771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 175 (v := 37779221529846912320587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 142 (v := 38959813150564323624011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 19 (v := 42501588012716557534283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 160 (v := 43682179633433968837707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 39 (v := 75558153392804074030155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 116 (v := 76738745013521485333579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 79 (v := 80280519875673719243851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 51 (v := 81461111496391130547275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 114 (v := 85002886358543364457547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 28 (v := 94447619324282654884939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 144 (v := 95628210945000066188363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 30 (v := 99169985807152300098635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 98 (v := 100350577427869711402059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 171 (v := 113337085255761235739723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 110 (v := 114517676876478647043147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 88 (v := 118059451738630880953419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 79 (v := 119240043359348292256843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 13 (v := 151116017118718397449291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 6 (v := 152296608739435808752715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 128 (v := 153477200360153220056139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 161 (v := 154657791980870631359563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 134 (v := 155838383601588042662987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 184 (v := 157018975222305453966411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 191 (v := 158199566843022865269835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 140 (v := 159380158463740276573259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 60 (v := 160560750084457687876683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 36 (v := 162921933325892510483531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 41 (v := 170005483050196978304075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 138 (v := 171186074670914389607499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 70 (v := 172366666291631800910923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 128 (v := 173547257912349212214347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 176 (v := 174727849533066623517771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 182 (v := 175908441153784034821195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 62 (v := 177089032774501446124619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 177 (v := 178269624395218857428043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 178 (v := 188894948981675559158859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 90 (v := 190075540602392970462283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 83 (v := 193617315464545204372555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 7 (v := 194797907085262615675979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 146 (v := 226673880844632720868427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 107 (v := 227854472465350132171851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 9 (v := 231396247327502366082123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 136 (v := 232576838948219777385547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 117 (v := 236118613810372011295819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 124 (v := 245563346776111301723211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 175 (v := 246743938396828713026635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 60 (v := 250285713258980946936907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 23 (v := 251466304879698358240331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 1 (v := 264452812707589882577995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 5 (v := 265633404328307293881419) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3520, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3664, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 289666889750611019 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 289666889750611019) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 289666889750611019 keys moves eq walked)
end CedarLeaf2x1
namespace CedarLeaf2x2
def keys : List Nat := [577897265902322763, 1181169517983313626187, 2361761138700724929611, 4722944380135547536459, 7084127621570370143307, 9445310863005192750155, 11806494104440015357003, 18890043828744483177547, 21251227070179305784395, 23612410311614128391243, 25973593553048950998091, 37779509760223064032331, 42501876243092709246027, 75558441623180225741899, 80280808106049870955595, 85003174588919516169291, 94447907554658806596683, 99170274037528451810379, 113337373486137387451467, 118059739969007032665163, 151116305349094549161035, 153477488590529371767883, 155838671831964194374731, 158199855073399016981579, 160561038314833839588427, 162922221556268662195275, 170005771280573130015819, 172366954522007952622667, 174728137763442775229515, 177089321004877597836363, 188895237212051710870603, 193617603694921356084299, 226674169075008872580171, 231396535557878517793867, 236118902040748163007563, 245563635006487453434955, 250286001489357098648651, 264453100937966034289739, 269175467420835679503435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 119 (v := 577897265902322763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 83 (v := 1181169517983313626187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 116 (v := 2361761138700724929611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 6 (v := 4722944380135547536459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 17 (v := 7084127621570370143307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 129 (v := 9445310863005192750155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 21 (v := 11806494104440015357003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 142 (v := 18890043828744483177547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 80 (v := 21251227070179305784395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 84 (v := 23612410311614128391243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 153 (v := 25973593553048950998091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 22 (v := 37779509760223064032331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 51 (v := 42501876243092709246027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 75 (v := 75558441623180225741899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 111 (v := 80280808106049870955595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 132 (v := 85003174588919516169291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 49 (v := 94447907554658806596683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 45 (v := 99170274037528451810379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 2 (v := 113337373486137387451467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 107 (v := 118059739969007032665163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 56 (v := 151116305349094549161035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 165 (v := 153477488590529371767883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 173 (v := 155838671831964194374731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 32 (v := 158199855073399016981579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 99 (v := 160561038314833839588427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 66 (v := 162922221556268662195275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 73 (v := 170005771280573130015819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 95 (v := 172366954522007952622667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 9 (v := 174728137763442775229515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 81 (v := 177089321004877597836363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 25 (v := 188895237212051710870603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 114 (v := 193617603694921356084299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 182 (v := 226674169075008872580171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 40 (v := 231396535557878517793867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 135 (v := 236118902040748163007563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 145 (v := 245563635006487453434955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 75 (v := 250286001489357098648651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 23 (v := 264453100937966034289739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 43 (v := 269175467420835679503435) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (528, [(11, 12)]), (592, [(11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1552, [(11, 12)]), (1616, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3520, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 577897265902322763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 577897265902322763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 577897265902322763 keys moves eq walked)
end CedarLeaf2x2
