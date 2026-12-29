import Batch002
import Batch003
import Batch014
import Batch020
import Batch027
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch072
import Batch082
import Batch087
import Batch092
import Batch095
import Batch111
import Batch112
import Batch127
import Batch148
import Batch153
import Batch164
import Batch172
import Batch174
import Batch175
import Batch177
import Batch178
import Batch179
import Batch183
import Batch185
import Batch186
import Batch212
import Batch231
import Batch232
import Batch240
import Batch242
import Batch245
import Batch246
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch265
import Batch266
import Batch270
import Batch272
import Batch274
import Batch276
import Batch282
import Batch283
import Batch290
import Batch298
import Batch299
import Batch303
import Batch304
import Batch308
import Batch309
import Batch311
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf5x8
def keys : List Nat := [4049030189211386955, 4726415513058856600651, 9448781995928501814347, 18893514961667792241739, 23615881444537437455435, 28338247927407082669131, 37782980893146373096523, 42505347376016018310219, 56672446824624953951307, 61394813307494599165003, 75561912756103534806091, 80284279238973180019787, 113340844619060696515659, 151119776482017858225227, 160564509447757148652619, 170009242413496439080011, 179453975379235729507403, 226677640207932181644363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 148 (v := 4049030189211386955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 175 (v := 4726415513058856600651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 93 (v := 9448781995928501814347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 45 (v := 18893514961667792241739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 78 (v := 23615881444537437455435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 116 (v := 28338247927407082669131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 158 (v := 37782980893146373096523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 107 (v := 42505347376016018310219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 100 (v := 56672446824624953951307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 86 (v := 61394813307494599165003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 25 (v := 75561912756103534806091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 180 (v := 80284279238973180019787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 30 (v := 113340844619060696515659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 72 (v := 151119776482017858225227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 53 (v := 160564509447757148652619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 164 (v := 170009242413496439080011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 140 (v := 179453975379235729507403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 128 (v := 226677640207932181644363) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(16, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (32, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (80, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (96, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (112, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (144, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (160, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (176, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (224, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (240, [(11, 12)]), (288, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (352, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (416, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (1040, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (1056, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (1072, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (1104, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (1120, [(1, 4), (2, 5), (6, 9), (7, 11), (10, 12)]), (1136, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2816, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 4049030189211386955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4049030189211386955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4049030189211386955 keys moves eq walked)
end BirchLeaf5x8
namespace BirchLeaf5x9
def keys : List Nat := [4625490941514810443, 18894091422420095665227, 37783557353898676520011, 56673023285377257374795, 75562489216855838229579, 113341421079812999939147, 151120352942770161648715, 170009818874248742503499, 188899284805727323358283, 207788750737205904213067, 226678216668684485067851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 1 (v := 4625490941514810443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 84 (v := 18894091422420095665227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 5 (v := 37783557353898676520011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 109 (v := 56673023285377257374795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 62 (v := 75562489216855838229579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 55 (v := 113341421079812999939147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 116 (v := 151120352942770161648715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 11 (v := 170009818874248742503499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 185 (v := 188899284805727323358283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 17 (v := 207788750737205904213067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 165 (v := 226678216668684485067851) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(3584, [(0, 7), (1, 10), (2, 9), (3, 11), (4, 10), (5, 9), (6, 12), (7, 11), (9, 10), (10, 11)])]
theorem walked : RowMask.check 4625490941514810443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4625490941514810443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4625490941514810443 keys moves eq walked)
end BirchLeaf5x9
namespace BirchLeaf5x10
def keys : List Nat := [4913721317666522187, 1185505342035077825611, 2366096962752489129035, 3546688583469900432459, 4727280204187311735883, 5907871824904723039307, 7088463445622134342731, 8269055066339545646155, 18894379652796247376971, 21255562894231069983819, 23616746135665892590667, 25977929377100715197515, 37783845584274828231755, 42506212067144473445451, 56673311515753409086539, 61395677998623054300235, 75562777447231989941323, 76743369067949401244747, 77923960688666812548171, 79104552309384223851595, 80285143930101635155019, 81465735550819046458443, 82646327171536457761867, 83826918792253869065291, 151120641173146313360459, 152301232793863724663883, 153481824414581135967307, 154662416035298547270731, 155843007656015958574155, 157023599276733369877579, 158204190897450781181003, 159384782518168192484427, 170010107104624894215243, 172371290346059716822091, 174732473587494539428939, 177093656828929362035787, 226678504899060636779595, 227859096519778048083019, 229039688140495459386443, 230220279761212870689867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 35 (v := 4913721317666522187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 159 (v := 1185505342035077825611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 84 (v := 2366096962752489129035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 5 (v := 3546688583469900432459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 16 (v := 4727280204187311735883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 182 (v := 5907871824904723039307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 97 (v := 7088463445622134342731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 103 (v := 8269055066339545646155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 118 (v := 18894379652796247376971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 64 (v := 21255562894231069983819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 104 (v := 23616746135665892590667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 72 (v := 25977929377100715197515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 37 (v := 37783845584274828231755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 136 (v := 42506212067144473445451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 117 (v := 56673311515753409086539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 93 (v := 61395677998623054300235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 92 (v := 75562777447231989941323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 82 (v := 76743369067949401244747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 191 (v := 77923960688666812548171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 12 (v := 79104552309384223851595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 17 (v := 80285143930101635155019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 165 (v := 81465735550819046458443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 54 (v := 82646327171536457761867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 76 (v := 83826918792253869065291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 149 (v := 151120641173146313360459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 114 (v := 152301232793863724663883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 105 (v := 153481824414581135967307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 19 (v := 154662416035298547270731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 189 (v := 155843007656015958574155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 58 (v := 157023599276733369877579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 92 (v := 158204190897450781181003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 173 (v := 159384782518168192484427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 44 (v := 170010107104624894215243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 165 (v := 172371290346059716822091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 144 (v := 174732473587494539428939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 115 (v := 177093656828929362035787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 3 (v := 226678504899060636779595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 161 (v := 227859096519778048083019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 81 (v := 229039688140495459386443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 184 (v := 230220279761212870689867) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(1536, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 7), (7, 12), (8, 11), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 9), (9, 10), (10, 12)]), (2560, [(0, 3), (1, 9), (2, 11), (3, 10), (4, 10), (5, 6), (6, 7), (7, 12), (8, 10), (9, 12), (10, 12)]), (2624, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 6), (5, 10), (6, 12), (8, 9), (9, 11), (10, 12), (11, 12)]), (2816, [(0, 3), (1, 9), (2, 11), (3, 10), (4, 10), (5, 6), (6, 7), (7, 12), (8, 10), (9, 12), (10, 12)]), (2880, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 6), (5, 10), (6, 12), (8, 9), (9, 11), (10, 12), (11, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3168, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3184, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 7), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4913721317666522187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4913721317666522187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4913721317666522187 keys moves eq walked)
end BirchLeaf5x10
namespace BirchLeaf5x11
def keys : List Nat := [5201951693818233931, 1185793572411229537355, 2366385193128640840779, 4727568434563463447627, 7088751675998286054475, 18894667883172399088715, 21255851124607221695563, 23617034366042044302411, 25978217607476866909259, 37784133814650979943499, 42506500297520625157195, 56673599746129560798283, 61395966228999206011979, 75563065677608141653067, 76743657298325552956491, 77924248919042964259915, 80285432160477786866763, 82646615401912609473611, 113341997540565303362635, 151120929403522465072203, 153482112644957287679051, 155843295886392110285899, 158204479127826932892747, 170010395335001045926987, 172371578576435868533835, 174732761817870691140683, 177093945059305513747531, 188899861266479626781771, 193622227749349271995467, 226678793129436788491339, 229039976370871611098187, 231401159612306433705035, 233762342853741256311883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 62 (v := 5201951693818233931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 184 (v := 1185793572411229537355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 111 (v := 2366385193128640840779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 41 (v := 4727568434563463447627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 117 (v := 7088751675998286054475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 143 (v := 18894667883172399088715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 86 (v := 21255851124607221695563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 126 (v := 23617034366042044302411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 86 (v := 25978217607476866909259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 61 (v := 37784133814650979943499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 159 (v := 42506500297520625157195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 126 (v := 56673599746129560798283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 102 (v := 61395966228999206011979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 117 (v := 75563065677608141653067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 98 (v := 76743657298325552956491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 10 (v := 77924248919042964259915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 40 (v := 80285432160477786866763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 62 (v := 82646615401912609473611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 88 (v := 113341997540565303362635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 176 (v := 151120929403522465072203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 132 (v := 153482112644957287679051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 22 (v := 155843295886392110285899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 112 (v := 158204479127826932892747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 69 (v := 170010395335001045926987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 187 (v := 172371578576435868533835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 165 (v := 174732761817870691140683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 129 (v := 177093945059305513747531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 47 (v := 188899861266479626781771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 101 (v := 193622227749349271995467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 27 (v := 226678793129436788491339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 92 (v := 229039976370871611098187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 27 (v := 231401159612306433705035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 53 (v := 233762342853741256311883) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (2816, [(0, 9), (1, 4), (2, 12), (3, 7), (4, 7), (6, 11), (7, 8), (8, 9), (10, 12)]), (2880, [(0, 9), (1, 4), (2, 12), (3, 7), (4, 7), (6, 11), (7, 8), (8, 9), (10, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)]), (3648, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)])]
theorem walked : RowMask.check 5201951693818233931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5201951693818233931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5201951693818233931 keys moves eq walked)
end BirchLeaf5x11
namespace BirchLeaf5x12
def keys : List Nat := [5778412446121657419, 2366961653880944264267, 4728144895315766871115, 18895244343924702512203, 21256427585359525119051, 23617610826794347725899, 37784710275403283366987, 42507076758272928580683, 56674176206881864221771, 61396542689751509435467, 75563642138360445076555, 77924825379795267683403, 80286008621230090290251, 113342574001317606786123, 151121505864274768495691, 155843872347144413709387, 170010971795753349350475, 174733338278622994564171, 188900437727231930205259, 193622804210101575418955, 207789903658710511060043, 212512270141580156273739, 226679369590189091914827, 231401736073058737128523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 94 (v := 5778412446121657419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 143 (v := 2366961653880944264267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 70 (v := 4728144895315766871115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 173 (v := 18895244343924702512203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 115 (v := 21256427585359525119051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 151 (v := 23617610826794347725899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 89 (v := 37784710275403283366987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 182 (v := 42507076758272928580683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 136 (v := 56674176206881864221771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 109 (v := 61396542689751509435467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 144 (v := 75563642138360445076555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 24 (v := 77924825379795267683403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 64 (v := 80286008621230090290251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 106 (v := 113342574001317606786123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 15 (v := 151121505864274768495691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 50 (v := 155843872347144413709387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 99 (v := 170010971795753349350475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 189 (v := 174733338278622994564171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 75 (v := 188900437727231930205259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 124 (v := 193622804210101575418955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 41 (v := 207789903658710511060043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 124 (v := 212512270141580156273739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 52 (v := 226679369590189091914827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 48 (v := 231401736073058737128523) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (1120, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)]), (3648, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 5778412446121657419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5778412446121657419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5778412446121657419 keys moves eq walked)
end BirchLeaf5x12
