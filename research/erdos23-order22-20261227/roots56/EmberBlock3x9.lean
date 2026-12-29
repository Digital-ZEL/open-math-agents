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
import Batch055
import Batch057
import Batch058
import Batch062
import Batch071
import Batch072
import Batch081
import Batch082
import Batch087
import Batch092
import Batch094
import Batch095
import Batch102
import Batch111
import Batch121
import Batch122
import Batch127
import Batch133
import Batch136
import Batch142
import Batch148
import Batch151
import Batch152
import Batch153
import Batch155
import Batch156
import Batch158
import Batch159
import Batch163
import Batch164
import Batch172
import Batch178
import Batch183
import Batch211
import Batch212
import Batch218
import Batch230
import Batch231
import Batch242
import Batch254
import Batch255
import Batch259
import Batch265
import Batch270
import Batch276
import Batch278
import Batch282
import Batch288
import Batch293
import Batch294
import Batch296
import Batch297
import Batch298
import Batch299
import Batch300
import Batch302
import Batch303
import Batch322
import Batch323
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x6
def keys : List Nat := [2320762837091681355, 4724687245706736895051, 9447053728576382108747, 18891786694315672536139, 28336519660054962963531, 37781252625794253390923, 47225985591533543818315, 56670718557272834245707, 66115451523012124673099, 75560184488751415100491, 113339116351708576810059, 151118048214665738519627, 160562781180405028947019, 170007514146144319374411, 179452247111883609801803, 188896980077622900229195, 198341713043362190656587, 207786446009101481083979, 217231178974840771511371, 226675911940580061938763, 264454843803537223648331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 178 (v := 2320762837091681355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 42 (v := 4724687245706736895051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 140 (v := 9447053728576382108747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 128 (v := 18891786694315672536139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 186 (v := 28336519660054962963531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 32 (v := 37781252625794253390923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 87 (v := 47225985591533543818315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 56 (v := 56670718557272834245707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 33 (v := 66115451523012124673099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 82 (v := 75560184488751415100491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 136 (v := 113339116351708576810059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 110 (v := 151118048214665738519627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 104 (v := 160562781180405028947019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 57 (v := 170007514146144319374411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 21 (v := 179452247111883609801803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 29 (v := 188896980077622900229195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 179 (v := 198341713043362190656587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 158 (v := 207786446009101481083979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 90 (v := 217231178974840771511371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 187 (v := 226675911940580061938763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 150 (v := 264454843803537223648331) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1088, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 2320762837091681355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2320762837091681355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2320762837091681355 keys moves eq walked)
end EmberLeaf3x6
namespace EmberLeaf3x7
def keys : List Nat := [2897223589395104843, 1183488844306806408267, 2364080465024217711691, 4725263706459040318539, 5905855327176451621963, 7086446947893862925387, 9447630189328685532235, 10628221810046096835659, 11808813430763508139083, 18892363155067975959627, 21253546396502798566475, 23614729637937621173323, 25975912879372443780171, 28337096120807266387019, 30698279362242088993867, 37781829086546556814411, 40143012327981379421259, 42504195569416202028107, 44865378810851024634955, 47226562052285847241803, 49587745293720669848651, 56671295018025137669195, 59032478259459960276043, 61393661500894782882891, 63754844742329605489739, 66116027983764428096587, 68477211225199250703435, 75560760949503718523979, 76741352570221129827403, 80283127432373363737675, 113339692812460880233547, 118062059295330525447243, 151118624675418041943115, 153479807916852864549963, 160563357641157332370507, 162924540882592154977355, 170008090606896622797899, 172369273848331445404747, 179452823572635913225291, 181814006814070735832139, 188897556538375203652683, 191258739779810026259531, 198342289504114494080075, 200703472745549316686923, 207787022469853784507467, 210148205711288607114315, 217231755435593074934859, 226676488401332365362251, 264455420264289527071819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 39 (v := 2897223589395104843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 74 (v := 1183488844306806408267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 151 (v := 2364080465024217711691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 91 (v := 4725263706459040318539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 106 (v := 5905855327176451621963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 175 (v := 7086446947893862925387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 188 (v := 9447630189328685532235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 11 (v := 10628221810046096835659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 160 (v := 11808813430763508139083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 163 (v := 18892363155067975959627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 180 (v := 21253546396502798566475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 31 (v := 23614729637937621173323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 34 (v := 25975912879372443780171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 34 (v := 28337096120807266387019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 22 (v := 30698279362242088993867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 75 (v := 37781829086546556814411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 171 (v := 40143012327981379421259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 39 (v := 42504195569416202028107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 36 (v := 44865378810851024634955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 120 (v := 47226562052285847241803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 57 (v := 49587745293720669848651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 71 (v := 56671295018025137669195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 178 (v := 59032478259459960276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 68 (v := 61393661500894782882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 46 (v := 63754844742329605489739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 52 (v := 66116027983764428096587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 165 (v := 68477211225199250703435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 129 (v := 75560760949503718523979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 27 (v := 76741352570221129827403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 107 (v := 80283127432373363737675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 166 (v := 113339692812460880233547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 24 (v := 118062059295330525447243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 162 (v := 151118624675418041943115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 70 (v := 153479807916852864549963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 151 (v := 160563357641157332370507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 136 (v := 162924540882592154977355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 92 (v := 170008090606896622797899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 144 (v := 172369273848331445404747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 60 (v := 179452823572635913225291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 174 (v := 181814006814070735832139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 71 (v := 188897556538375203652683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 41 (v := 191258739779810026259531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 19 (v := 198342289504114494080075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 30 (v := 200703472745549316686923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 173 (v := 207787022469853784507467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 32 (v := 210148205711288607114315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 108 (v := 217231755435593074934859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 41 (v := 226676488401332365362251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 179 (v := 264455420264289527071819) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(11, 12)]), (2976, [(0, 12), (1, 8), (2, 7), (3, 5), (4, 9), (5, 11), (6, 10), (7, 8), (8, 9), (9, 12), (10, 12)])]
theorem walked : RowMask.check 2897223589395104843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2897223589395104843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2897223589395104843 keys moves eq walked)
end EmberLeaf3x7
namespace EmberLeaf3x8
def keys : List Nat := [3473684341698528331, 2364656925776521135179, 4725840167211343742027, 7087023408646166348875, 9448206650080988955723, 11809389891515811562571, 18892939615820279383115, 21254122857255101989963, 23615306098689924596811, 28337672581559569810507, 30698855822994392417355, 37782405547298860237899, 40143588788733682844747, 42504772030168505451595, 47227138513038150665291, 49588321754472973272139, 56671871478777441092683, 59033054720212263699531, 61394237961647086306379, 66116604444516731520075, 68477787685951554126923, 75561337410256021947467, 80283703893125667161163, 113340269273213183657035, 118062635756082828870731, 151119201136170345366603, 160563934101909635793995, 170008667067648926221387, 179453400033388216648779, 188898132999127507076171, 198342865964866797503563, 207787598930606087930955, 217232331896345378358347, 226677064862084668785739, 264455996725041830495307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 96 (v := 3473684341698528331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 16 (v := 2364656925776521135179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 134 (v := 4725840167211343742027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 31 (v := 7087023408646166348875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 47 (v := 9448206650080988955723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 17 (v := 11809389891515811562571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 10 (v := 18892939615820279383115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 19 (v := 21254122857255101989963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 57 (v := 23615306098689924596811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 76 (v := 28337672581559569810507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 51 (v := 30698855822994392417355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 117 (v := 37782405547298860237899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 8 (v := 40143588788733682844747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 74 (v := 42504772030168505451595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 154 (v := 47227138513038150665291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 80 (v := 49588321754472973272139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 85 (v := 56671871478777441092683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 185 (v := 59033054720212263699531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 78 (v := 61394237961647086306379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 69 (v := 66116604444516731520075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 178 (v := 68477787685951554126923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 175 (v := 75561337410256021947467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 145 (v := 80283703893125667161163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 3 (v := 113340269273213183657035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 41 (v := 118062635756082828870731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 22 (v := 151119201136170345366603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 7 (v := 160563934101909635793995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 130 (v := 170008667067648926221387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 100 (v := 179453400033388216648779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 110 (v := 188898132999127507076171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 51 (v := 198342865964866797503563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 187 (v := 207787598930606087930955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 123 (v := 217232331896345378358347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 87 (v := 226677064862084668785739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 16 (v := 264455996725041830495307) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 3473684341698528331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3473684341698528331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3473684341698528331 keys moves eq walked)
end EmberLeaf3x8
namespace EmberLeaf3x9
def keys : List Nat := [4050145094001951819, 1184641765811413255243, 2365233386528824558667, 3545825007246235862091, 4726416627963647165515, 5907008248681058468939, 7087599869398469772363, 8268191490115881075787, 9448783110833292379211, 10629374731550703682635, 11809966352268114986059, 12990557972985526289483, 18893516076572582806603, 21254699318007405413451, 23615882559442228020299, 25977065800877050627147, 28338249042311873233995, 30699432283746695840843, 37782982008051163661387, 40144165249485986268235, 42505348490920808875083, 44866531732355631481931, 47227714973790454088779, 49588898215225276695627, 56672447939529744516171, 59033631180964567123019, 61394814422399389729867, 63755997663834212336715, 66117180905269034943563, 68478364146703857550411, 75561913871008325370955, 76742505491725736674379, 80284280353877970584651, 81464871974595381888075, 113340845733965487080523, 118063212216835132294219, 151119777596922648790091, 160564510562661939217483, 170009243528401229644875, 179453976494140520072267, 188898709459879810499659, 198343442425619100927051, 207788175391358391354443, 217232908357097681781835, 226677641322836972209227, 264456573185794133918795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 151 (v := 4050145094001951819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 128 (v := 1184641765811413255243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 60 (v := 2365233386528824558667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 171 (v := 3545825007246235862091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 178 (v := 4726416627963647165515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 154 (v := 5907008248681058468939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 73 (v := 7087599869398469772363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 80 (v := 8268191490115881075787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 95 (v := 9448783110833292379211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 44 (v := 10629374731550703682635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 58 (v := 11809966352268114986059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 7 (v := 12990557972985526289483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 47 (v := 18893516076572582806603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 44 (v := 21254699318007405413451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 80 (v := 23615882559442228020299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 54 (v := 25977065800877050627147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 117 (v := 28338249042311873233995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 80 (v := 30699432283746695840843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 160 (v := 37782982008051163661387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 36 (v := 40144165249485986268235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 109 (v := 42505348490920808875083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 67 (v := 44866531732355631481931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 188 (v := 47227714973790454088779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 104 (v := 49588898215225276695627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 102 (v := 56672447939529744516171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 2 (v := 59033631180964567123019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 88 (v := 61394814422399389729867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 55 (v := 63755997663834212336715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 91 (v := 66117180905269034943563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 2 (v := 68478364146703857550411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 28 (v := 75561913871008325370955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 61 (v := 76742505491725736674379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 183 (v := 80284280353877970584651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 146 (v := 81464871974595381888075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 32 (v := 113340845733965487080523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 62 (v := 118063212216835132294219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 75 (v := 151119777596922648790091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 55 (v := 160564510562661939217483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 166 (v := 170009243528401229644875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 141 (v := 179453976494140520072267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 148 (v := 188898709459879810499659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 84 (v := 198343442425619100927051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 10 (v := 207788175391358391354443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 145 (v := 217232908357097681781835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 131 (v := 226677641322836972209227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 41 (v := 264456573185794133918795) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4050145094001951819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4050145094001951819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4050145094001951819 keys moves eq walked)
end EmberLeaf3x9
