import Batch002
import Batch004
import Batch012
import Batch014
import Batch015
import Batch020
import Batch026
import Batch027
import Batch030
import Batch031
import Batch037
import Batch038
import Batch041
import Batch045
import Batch048
import Batch055
import Batch058
import Batch062
import Batch072
import Batch073
import Batch078
import Batch082
import Batch111
import Batch113
import Batch119
import Batch120
import Batch122
import Batch125
import Batch127
import Batch128
import Batch132
import Batch133
import Batch135
import Batch136
import Batch137
import Batch141
import Batch142
import Batch148
import Batch149
import Batch150
import Batch151
import Batch152
import Batch163
import Batch164
import Batch165
import Batch172
import Batch178
import Batch179
import Batch183
import Batch187
import Batch190
import Batch231
import Batch233
import Batch240
import Batch250
import Batch255
import Batch265
import Batch282
import Batch284
import Batch287
import Batch289
import Batch290
import Batch292
import Batch293
import Batch294
import Batch297
import Batch298
import Batch303
import Batch305
import Batch308
import Batch314
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x9
def keys : List Nat := [3487052891280573515, 2364670294326103180363, 4725853535760925787211, 7087036777195748394059, 9448220018630571000907, 11809403260065393607755, 18892952984369861428299, 21254136225804684035147, 37782418915848442283083, 40143602157283264889931, 42504785398718087496779, 47227151881587732710475, 56671884847327023137867, 59033068088761845744715, 75561350778805603992651, 80283717261675249206347, 85006083744544894420043, 151119214504719927411787, 160563947470459217839179, 170008680436198508266571, 188898146367677089121355, 198342879333416379548747, 207787612299155669976139, 226677078230634250830923, 236121811196373541258315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 111 (v := 3487052891280573515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 30 (v := 2364670294326103180363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 145 (v := 4725853535760925787211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 44 (v := 7087036777195748394059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 61 (v := 9448220018630571000907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 31 (v := 11809403260065393607755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 22 (v := 18892952984369861428299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 29 (v := 21254136225804684035147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 131 (v := 37782418915848442283083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 20 (v := 40143602157283264889931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 85 (v := 42504785398718087496779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 166 (v := 47227151881587732710475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 89 (v := 56671884847327023137867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 188 (v := 59033068088761845744715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 190 (v := 75561350778805603992651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 156 (v := 80283717261675249206347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 81 (v := 85006083744544894420043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 37 (v := 151119214504719927411787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 21 (v := 160563947470459217839179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 142 (v := 170008680436198508266571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 124 (v := 188898146367677089121355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 63 (v := 198342879333416379548747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 191 (v := 207787612299155669976139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 102 (v := 226677078230634250830923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 84 (v := 236121811196373541258315) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (384, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (416, [(6, 7), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(6, 7), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (896, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (928, [(6, 7), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (2944, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)])]
theorem walked : RowMask.check 3487052891280573515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3487052891280573515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3487052891280573515 keys moves eq walked)
end CedarLeaf1x9
namespace CedarLeaf1x10
def keys : List Nat := [4063513643583997003, 1184655134360995300427, 2365246755078406603851, 3545838375795817907275, 4726429996513229210699, 5907021617230640514123, 7087613237948051817547, 8268204858665463120971, 9448796479382874424395, 10629388100100285727819, 11809979720817697031243, 12990571341535108334667, 18893529445122164851787, 21254712686556987458635, 37782995376600745706571, 38963586997318157009995, 40144178618035568313419, 41324770238752979616843, 42505361859470390920267, 44866545100905213527115, 47227728342340036133963, 48408319963057447437387, 49588911583774858740811, 56672461308079326561355, 59033644549514149168203, 75561927239557907416139, 76742518860275318719563, 80284293722427552629835, 81464885343144963933259, 85006660205297197843531, 86187251826014609146955, 151119790965472230835275, 160564523931211521262667, 170009256896950811690059, 188898722828429392544843, 198343455794168682972235, 207788188759907973399627, 226677654691386554254411, 236122387657125844681803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 166 (v := 4063513643583997003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 143 (v := 1184655134360995300427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 72 (v := 2365246755078406603851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 184 (v := 3545838375795817907275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 0 (v := 4726429996513229210699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 168 (v := 5907021617230640514123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 85 (v := 7087613237948051817547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 92 (v := 8268204858665463120971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 110 (v := 9448796479382874424395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 51 (v := 10629388100100285727819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 70 (v := 11809979720817697031243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 13 (v := 12990571341535108334667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 58 (v := 18893529445122164851787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 53 (v := 21254712686556987458635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 174 (v := 37782995376600745706571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 23 (v := 38963586997318157009995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 46 (v := 40144178618035568313419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 123 (v := 41324770238752979616843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 122 (v := 42505361859470390920267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 77 (v := 44866545100905213527115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 7 (v := 47227728342340036133963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 68 (v := 48408319963057447437387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 112 (v := 49588911583774858740811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 106 (v := 56672461308079326561355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 5 (v := 59033644549514149168203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 42 (v := 75561927239557907416139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 72 (v := 76742518860275318719563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 4 (v := 80284293722427552629835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 156 (v := 81464885343144963933259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 104 (v := 85006660205297197843531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 169 (v := 86187251826014609146955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 90 (v := 151119790965472230835275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 70 (v := 160564523931211521262667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 177 (v := 170009256896950811690059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 162 (v := 188898722828429392544843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 95 (v := 198343455794168682972235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 14 (v := 207788188759907973399627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 145 (v := 226677654691386554254411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 107 (v := 236122387657125844681803) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (416, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (592, [(0, 1), (1, 6), (2, 6), (3, 7), (4, 9), (5, 8), (8, 12), (9, 11), (10, 11), (11, 12)]), (624, [(11, 12)]), (688, [(6, 7), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (928, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (2944, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)])]
theorem walked : RowMask.check 4063513643583997003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4063513643583997003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4063513643583997003 keys moves eq walked)
end CedarLeaf1x10
namespace CedarLeaf1x11
def keys : List Nat := [9251660414314808395, 18898717591892895663179, 37788183523371476517963, 75567115386328638227531, 151124979112242961646667, 188903910975200123356235, 226682842838157285065803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 97 (v := 9251660414314808395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 158 (v := 18898717591892895663179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 62 (v := 37788183523371476517963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 107 (v := 75567115386328638227531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 7 (v := 151124979112242961646667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 44 (v := 188903910975200123356235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 9 (v := 226682842838157285065803) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(768, [(11, 12)])]
theorem walked : RowMask.check 9251660414314808395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9251660414314808395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9251660414314808395 keys moves eq walked)
end CedarLeaf1x11
namespace CedarLeaf1x12
def keys : List Nat := [9395775602390664267, 599691585961096315979, 1189987396319801967691, 3551170637754624574539, 4731762258472035877963, 5912353879189447181387, 8273537120624269788235, 18898861707080971519051, 19489157517439677170763, 37788327638559552373835, 38378623448918258025547, 38968919259276963677259, 41330102500711786284107, 42510694121429197587531, 43691285742146608890955, 46052468983581431497803, 56677793570038133228619, 57268089380396838880331, 76747851122234125386827, 152305714848148448805963, 157028081331018094019659, 188904055090388199212107, 189494350900746904863819, 190084646711105610515531, 192445829952540433122379, 193626421573257844425803, 194807013193975255729227, 197168196435410078336075, 227863578574062772225099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 100 (v := 9395775602390664267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 84 (v := 599691585961096315979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 76 (v := 1189987396319801967691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 69 (v := 3551170637754624574539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 156 (v := 4731762258472035877963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 41 (v := 5912353879189447181387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 132 (v := 8273537120624269788235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 160 (v := 18898861707080971519051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 107 (v := 19489157517439677170763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 64 (v := 37788327638559552373835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 48 (v := 38378623448918258025547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 56 (v := 38968919259276963677259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 135 (v := 41330102500711786284107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 66 (v := 42510694121429197587531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 26 (v := 43691285742146608890955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 63 (v := 46052468983581431497803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 5 (v := 56677793570038133228619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 176 (v := 57268089380396838880331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 147 (v := 76747851122234125386827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 139 (v := 152305714848148448805963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 78 (v := 157028081331018094019659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 46 (v := 188904055090388199212107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 82 (v := 189494350900746904863819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 129 (v := 190084646711105610515531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 67 (v := 192445829952540433122379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 164 (v := 193626421573257844425803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 29 (v := 194807013193975255729227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 0 (v := 197168196435410078336075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 168 (v := 227863578574062772225099) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(2, 3), (10, 12), (11, 12)]), (32, [(1, 2), (4, 5), (8, 10), (9, 11)]), (40, [(1, 2), (4, 5), (8, 10), (9, 11)]), (56, [(2, 3), (10, 12), (11, 12)]), (96, [(1, 2), (4, 5), (8, 10), (9, 11)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(1, 2), (4, 5), (8, 10), (9, 11)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (288, [(1, 2), (4, 5), (8, 10), (9, 11)]), (296, [(1, 2), (4, 5), (8, 10), (9, 11)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(1, 2), (4, 5), (8, 10), (9, 11)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(1, 2), (4, 5), (8, 10), (9, 11)]), (536, [(2, 3), (10, 12), (11, 12)]), (544, [(1, 2), (4, 5), (8, 10), (9, 11)]), (552, [(1, 2), (4, 5), (8, 10), (9, 11)]), (568, [(2, 3), (10, 12), (11, 12)]), (608, [(1, 2), (4, 5), (8, 10), (9, 11)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(1, 2), (4, 5), (8, 10), (9, 11)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (800, [(1, 2), (4, 5), (8, 10), (9, 11)]), (808, [(1, 2), (4, 5), (8, 10), (9, 11)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(1, 2), (4, 5), (8, 10), (9, 11)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1024, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1032, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1048, [(2, 3), (10, 12), (11, 12)]), (1088, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1104, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2048, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2056, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2072, [(2, 3), (10, 12), (11, 12)]), (2080, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2088, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2096, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2104, [(2, 3), (10, 12), (11, 12)]), (2112, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2144, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2160, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2288, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2584, [(2, 3), (10, 12), (11, 12)]), (2592, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2600, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2616, [(2, 3), (10, 12), (11, 12)]), (2656, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2688, [(6, 7)]), (2704, [(6, 7)]), (2720, [(6, 7)]), (2736, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2768, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3072, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3080, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3096, [(2, 3), (10, 12), (11, 12)]), (3136, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3152, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9395775602390664267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9395775602390664267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9395775602390664267 keys moves eq walked)
end CedarLeaf1x12
