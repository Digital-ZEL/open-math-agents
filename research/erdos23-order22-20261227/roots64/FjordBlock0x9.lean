import Batch001
import Batch002
import Batch014
import Batch019
import Batch020
import Batch026
import Batch029
import Batch030
import Batch037
import Batch040
import Batch041
import Batch047
import Batch048
import Batch054
import Batch055
import Batch057
import Batch058
import Batch063
import Batch066
import Batch068
import Batch071
import Batch072
import Batch081
import Batch082
import Batch087
import Batch092
import Batch094
import Batch095
import Batch101
import Batch102
import Batch105
import Batch108
import Batch110
import Batch111
import Batch119
import Batch120
import Batch121
import Batch122
import Batch126
import Batch127
import Batch131
import Batch133
import Batch136
import Batch141
import Batch142
import Batch145
import Batch146
import Batch147
import Batch163
import Batch174
import Batch178
import Batch185
import Batch195
import Batch196
import Batch201
import Batch202
import Batch205
import Batch230
import Batch231
import Batch242
import Batch246
import Batch254
import Batch255
import Batch259
import Batch261
import Batch265
import Batch270
import Batch272
import Batch275
import Batch276
import Batch278
import Batch280
import Batch281
import Batch282
import Batch288
import Batch290
import Batch293
import Batch294
import Batch296
import Batch302
import Batch303
import Batch309
import Batch310
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x6
def keys : List Nat := [1752762551886087243, 1182344383269297390667, 2362936003986708694091, 3543527624704119997515, 4724119245421531300939, 5904710866138942604363, 7085302486856353907787, 9446485728291176514635, 10627077349008587818059, 11807668969725999121483, 14168852211160821728331, 15349443831878233031755, 16530035452595644335179, 18891218694030466942027, 21252401935465289548875, 23613585176900112155723, 25974768418334934762571, 28335951659769757369419, 30697134901204579976267, 33058318142639402583115, 35419501384074225189963, 37780684625509047796811, 38961276246226459100235, 40141867866943870403659, 42503051108378693010507, 43683642729096104313931, 44864234349813515617355, 47225417591248338224203, 48406009211965749527627, 49586600832683160831051, 51947784074117983437899, 53128375694835394741323, 54308967315552806044747, 75559616488466209506379, 77920799729901032113227, 80281982971335854720075, 82643166212770677326923, 94449082419944790361163, 96810265661379612968011, 99171448902814435574859, 101532632144249258181707, 151117480214380532925515, 155839846697250178139211, 160562213180119823352907, 165284579662989468566603, 170006946145859113780299, 174729312628728758993995, 179451679111598404207691, 184174045594468049421387, 188896412077337694635083, 193618778560207339848779, 198341145043076985062475, 203063511525946630276171, 226675343940294856344651, 231397710423164501558347, 245564809871773437199435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 121 (v := 1752762551886087243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 17 (v := 1182344383269297390667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 101 (v := 2362936003986708694091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 107 (v := 3543527624704119997515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 185 (v := 4724119245421531300939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 55 (v := 5904710866138942604363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 128 (v := 7085302486856353907787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 91 (v := 9446485728291176514635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 170 (v := 10627077349008587818059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 116 (v := 11807668969725999121483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 140 (v := 14168852211160821728331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 160 (v := 15349443831878233031755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 47 (v := 16530035452595644335179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 92 (v := 18891218694030466942027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 156 (v := 21252401935465289548875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 10 (v := 23613585176900112155723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 22 (v := 25974768418334934762571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 147 (v := 28335951659769757369419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 182 (v := 30697134901204579976267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 154 (v := 33058318142639402583115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 118 (v := 35419501384074225189963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 179 (v := 37780684625509047796811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 179 (v := 38961276246226459100235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 141 (v := 40141867866943870403659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 190 (v := 42503051108378693010507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 184 (v := 43683642729096104313931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 15 (v := 44864234349813515617355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 57 (v := 47225417591248338224203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 54 (v := 48406009211965749527627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 30 (v := 49586600832683160831051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 3 (v := 51947784074117983437899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 120 (v := 53128375694835394741323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 3 (v := 54308967315552806044747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 41 (v := 75559616488466209506379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 133 (v := 77920799729901032113227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 59 (v := 80281982971335854720075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 19 (v := 82643166212770677326923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 125 (v := 94449082419944790361163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 5 (v := 96810265661379612968011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 105 (v := 99171448902814435574859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 34 (v := 101532632144249258181707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 55 (v := 151117480214380532925515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 158 (v := 155839846697250178139211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 58 (v := 160562213180119823352907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 189 (v := 165284579662989468566603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 21 (v := 170006946145859113780299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 125 (v := 174729312628728758993995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 176 (v := 179451679111598404207691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 11 (v := 184174045594468049421387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 178 (v := 188896412077337694635083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 57 (v := 193618778560207339848779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 151 (v := 198341145043076985062475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 188 (v := 203063511525946630276171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 146 (v := 226675343940294856344651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 173 (v := 231397710423164501558347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 24 (v := 245564809871773437199435) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (752, [(11, 12)]), (3392, [(0, 10), (1, 4), (2, 12), (3, 9), (4, 9), (5, 7), (6, 8), (7, 11), (8, 10), (9, 10), (11, 12)])]
theorem walked : RowMask.check 1752762551886087243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1752762551886087243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1752762551886087243 keys moves eq walked)
end FjordLeaf0x6
namespace FjordLeaf0x7
def keys : List Nat := [2329223304189510731, 4724695706173834724427, 9447062189043479938123, 18891795154782770365515, 28336528120522060792907, 37781261086261351220299, 47225994052000641647691, 75560192949218512929867, 94449658880697093784651, 151118056675132836349003, 160562789640872126776395, 170007522606611417203787, 179452255572350707631179, 188896988538089998058571, 198341721503829288485963, 226675920401047159768139, 245565386332525740622923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 186 (v := 2329223304189510731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 49 (v := 4724695706173834724427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 148 (v := 9447062189043479938123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 134 (v := 18891795154782770365515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 191 (v := 28336528120522060792907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 39 (v := 37781261086261351220299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 93 (v := 47225994052000641647691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 89 (v := 75560192949218512929867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 148 (v := 94449658880697093784651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 118 (v := 151118056675132836349003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 112 (v := 160562789640872126776395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 63 (v := 170007522606611417203787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 26 (v := 179452255572350707631179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 36 (v := 188896988538089998058571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 185 (v := 198341721503829288485963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 2 (v := 226675920401047159768139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 47 (v := 245565386332525740622923) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 2329223304189510731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2329223304189510731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2329223304189510731 keys moves eq walked)
end FjordLeaf0x7
namespace FjordLeaf0x8
def keys : List Nat := [2905684056492934219, 1183497304773904237643, 2364088925491315541067, 4725272166926138147915, 5905863787643549451339, 7086455408360960754763, 9447638649795783361611, 10628230270513194665035, 11808821891230605968459, 18892371615535073789003, 21253554856969896395851, 23614738098404719002699, 25975921339839541609547, 28337104581274364216395, 30698287822709186823243, 37781837547013654643787, 38962429167731065947211, 40143020788448477250635, 42504204029883299857483, 44865387271318122464331, 47226570512752945071179, 48407162133470356374603, 49587753754187767678027, 75560769409970816353355, 77921952651405638960203, 80283135892840461567051, 82644319134275284173899, 94450235341449397208139, 96811418582884219814987, 99172601824319042421835, 101533785065753865028683, 151118633135885139772491, 153479816377319962379339, 160563366101624430199883, 162924549343059252806731, 170008099067363720627275, 172369282308798543234123, 179452832033103011054667, 181814015274537833661515, 188897564998842301482059, 191258748240277124088907, 198342297964581591909451, 200703481206016414516299, 226676496861799463191627, 229037680103234285798475, 245565962793278044046411, 247927146034712866653259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 47 (v := 2905684056492934219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 81 (v := 1183497304773904237643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 159 (v := 2364088925491315541067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 98 (v := 4725272166926138147915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 113 (v := 5905863787643549451339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 182 (v := 7086455408360960754763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 4 (v := 9447638649795783361611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 14 (v := 10628230270513194665035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 168 (v := 11808821891230605968459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 169 (v := 18892371615535073789003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 186 (v := 21253554856969896395851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 37 (v := 23614738098404719002699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 40 (v := 25975921339839541609547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 39 (v := 28337104581274364216395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 27 (v := 30698287822709186823243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 82 (v := 37781837547013654643787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 5 (v := 38962429167731065947211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 177 (v := 40143020788448477250635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 46 (v := 42504204029883299857483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 41 (v := 44865387271318122464331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 126 (v := 47226570512752945071179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 61 (v := 48407162133470356374603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 62 (v := 49587753754187767678027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 136 (v := 75560769409970816353355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 152 (v := 77921952651405638960203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 114 (v := 80283135892840461567051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 34 (v := 82644319134275284173899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 171 (v := 94450235341449397208139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 13 (v := 96811418582884219814987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 122 (v := 99172601824319042421835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 36 (v := 101533785065753865028683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 170 (v := 151118633135885139772491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 78 (v := 153479816377319962379339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 159 (v := 160563366101624430199883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 144 (v := 162924549343059252806731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 98 (v := 170008099067363720627275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 150 (v := 172369282308798543234123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 65 (v := 179452832033103011054667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 178 (v := 181814015274537833661515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 78 (v := 188897564998842301482059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 47 (v := 191258748240277124088907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 25 (v := 198342297964581591909451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 35 (v := 200703481206016414516299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 48 (v := 226676496861799463191627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 73 (v := 229037680103234285798475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 69 (v := 245565962793278044046411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 35 (v := 247927146034712866653259) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (752, [(11, 12)])]
theorem walked : RowMask.check 2905684056492934219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2905684056492934219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2905684056492934219 keys moves eq walked)
end FjordLeaf0x8
namespace FjordLeaf0x9
def keys : List Nat := [3482144808796357707, 2364665386243618964555, 4725848627678441571403, 7087031869113264178251, 9448215110548086785099, 11809398351982909391947, 18892948076287377212491, 21254131317722199819339, 23615314559157022426187, 28337681042026667639883, 30698864283461490246731, 37782414007765958067275, 40143597249200780674123, 42504780490635603280971, 47227146973505248494667, 49588330214940071101515, 75561345870723119776843, 77922529112157942383691, 80283712353592764990539, 94450811802201700631627, 96811995043636523238475, 99173178285071345845323, 151119209596637443195979, 160563942562376733623371, 170008675528116024050763, 179453408493855314478155, 188898141459594604905547, 198342874425333895332939, 226677073322551766615115, 245566539254030347469899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 104 (v := 3482144808796357707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 24 (v := 2364665386243618964555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 140 (v := 4725848627678441571403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 39 (v := 7087031869113264178251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 55 (v := 9448215110548086785099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 25 (v := 11809398351982909391947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 16 (v := 18892948076287377212491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 25 (v := 21254131317722199819339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 63 (v := 23615314559157022426187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 82 (v := 28337681042026667639883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 57 (v := 30698864283461490246731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 125 (v := 37782414007765958067275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 15 (v := 40143597249200780674123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 80 (v := 42504780490635603280971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 161 (v := 47227146973505248494667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 86 (v := 49588330214940071101515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 183 (v := 75561345870723119776843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 171 (v := 77922529112157942383691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 151 (v := 80283712353592764990539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 1 (v := 94450811802201700631627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 21 (v := 96811995043636523238475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 135 (v := 99173178285071345845323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 30 (v := 151119209596637443195979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 15 (v := 160563942562376733623371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 136 (v := 170008675528116024050763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 106 (v := 179453408493855314478155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 118 (v := 188898141459594604905547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 58 (v := 198342874425333895332939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 95 (v := 226677073322551766615115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 91 (v := 245566539254030347469899) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (1120, [(11, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 3482144808796357707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3482144808796357707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3482144808796357707 keys moves eq walked)
end FjordLeaf0x9
