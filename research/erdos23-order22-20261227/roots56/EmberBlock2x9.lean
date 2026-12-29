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
import Batch126
import Batch127
import Batch131
import Batch136
import Batch145
import Batch163
import Batch174
import Batch178
import Batch185
import Batch195
import Batch196
import Batch201
import Batch202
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
import Batch290
import Batch293
import Batch294
import Batch302
import Batch303
import Batch309
import Batch310
import Batch317
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x6
def keys : List Nat := [1752764750909342795, 1182344385468320646219, 2362936006185731949643, 3543527626903143253067, 4724119247620554556491, 5904710868337965859915, 7085302489055377163339, 9446485730490199770187, 10627077351207611073611, 11807668971925022377035, 14168852213359844983883, 15349443834077256287307, 16530035454794667590731, 18891218696229490197579, 21252401937664312804427, 23613585179099135411275, 25974768420533958018123, 28335951661968780624971, 30697134903403603231819, 33058318144838425838667, 35419501386273248445515, 37780684627708071052363, 38961276248425482355787, 42503051110577716266059, 43683642731295127569483, 47225417593447361479755, 51947784076317006693451, 75559616490665232761931, 77920799732100055368779, 80281982973534877975627, 82643166214969700582475, 94449082422143813616715, 96810265663578636223563, 99171448905013458830411, 151117480216579556181067, 155839846699449201394763, 160562213182318846608459, 165284579665188491822155, 170006946148058137035851, 174729312630927782249547, 179451679113797427463243, 184174045596667072676939, 188896412079536717890635, 193618778562406363104331, 198341145045276008318027, 226675343942493879600203, 231397710425363524813899, 245564809873972460454987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 122 (v := 1752764750909342795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 18 (v := 1182344385468320646219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 102 (v := 2362936006185731949643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 108 (v := 3543527626903143253067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 186 (v := 4724119247620554556491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 56 (v := 5904710868337965859915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 129 (v := 7085302489055377163339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 92 (v := 9446485730490199770187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 171 (v := 10627077351207611073611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 117 (v := 11807668971925022377035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 141 (v := 14168852213359844983883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 161 (v := 15349443834077256287307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 48 (v := 16530035454794667590731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 93 (v := 18891218696229490197579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 157 (v := 21252401937664312804427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 11 (v := 23613585179099135411275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 23 (v := 25974768420533958018123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 148 (v := 28335951661968780624971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 183 (v := 30697134903403603231819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 155 (v := 33058318144838425838667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 119 (v := 35419501386273248445515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 180 (v := 37780684627708071052363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 180 (v := 38961276248425482355787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 191 (v := 42503051110577716266059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 185 (v := 43683642731295127569483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 58 (v := 47225417593447361479755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 4 (v := 51947784076317006693451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 42 (v := 75559616490665232761931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 134 (v := 77920799732100055368779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 60 (v := 80281982973534877975627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 20 (v := 82643166214969700582475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 126 (v := 94449082422143813616715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 6 (v := 96810265663578636223563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 106 (v := 99171448905013458830411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 56 (v := 151117480216579556181067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 159 (v := 155839846699449201394763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 59 (v := 160562213182318846608459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 190 (v := 165284579665188491822155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 22 (v := 170006946148058137035851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 126 (v := 174729312630927782249547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 177 (v := 179451679113797427463243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 12 (v := 184174045596667072676939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 179 (v := 188896412079536717890635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 58 (v := 193618778562406363104331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 152 (v := 198341145045276008318027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 147 (v := 226675343942493879600203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 174 (v := 231397710425363524813899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 25 (v := 245564809873972460454987) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (720, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 12), (11, 12)]), (1376, [(0, 10), (1, 12), (2, 9), (3, 4), (5, 7), (6, 8)]), (2752, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (9, 11), (10, 12), (11, 12)]), (3392, [(0, 10), (1, 4), (2, 12), (3, 9), (4, 9), (5, 7), (6, 8), (7, 11), (8, 10), (9, 10), (11, 12)])]
theorem walked : RowMask.check 1752764750909342795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1752764750909342795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1752764750909342795 keys moves eq walked)
end EmberLeaf2x6
namespace EmberLeaf2x7
def keys : List Nat := [2329225503212766283, 4724695708372857979979, 9447062191242503193675, 18891795156981793621067, 28336528122721084048459, 37781261088460374475851, 47225994054199664903243, 75560192951417536185419, 94449658882896117040203, 151118056677331859604555, 160562789643071150031947, 170007522608810440459339, 179452255574549730886731, 188896988540289021314123, 198341721506028311741515, 226675920403246183023691, 245565386334724763878475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 187 (v := 2329225503212766283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 50 (v := 4724695708372857979979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 149 (v := 9447062191242503193675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 135 (v := 18891795156981793621067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 0 (v := 28336528122721084048459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 40 (v := 37781261088460374475851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 94 (v := 47225994054199664903243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 90 (v := 75560192951417536185419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 149 (v := 94449658882896117040203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 119 (v := 151118056677331859604555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 113 (v := 160562789643071150031947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 64 (v := 170007522608810440459339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 27 (v := 179452255574549730886731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 37 (v := 188896988540289021314123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 186 (v := 198341721506028311741515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 3 (v := 226675920403246183023691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 48 (v := 245565386334724763878475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 2329225503212766283 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2329225503212766283) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2329225503212766283 keys moves eq walked)
end EmberLeaf2x7
namespace EmberLeaf2x8
def keys : List Nat := [2905686255516189771, 1183497306972927493195, 2364088927690338796619, 4725272169125161403467, 5905863789842572706891, 7086455410559984010315, 9447638651994806617163, 10628230272712217920587, 11808821893429629224011, 18892371617734097044555, 21253554859168919651403, 23614738100603742258251, 25975921342038564865099, 28337104583473387471947, 30698287824908210078795, 37781837549212677899339, 38962429169930089202763, 42504204032082323113035, 47226570514951968326731, 75560769412169839608907, 77921952653604662215755, 80283135895039484822603, 82644319136474307429451, 94450235343648420463691, 96811418585083243070539, 99172601826518065677387, 151118633138084163028043, 153479816379518985634891, 160563366103823453455435, 162924549345258276062283, 170008099069562743882827, 172369282310997566489675, 179452832035302034310219, 181814015276736856917067, 188897565001041324737611, 198342297966780615165003, 226676496863998486447179, 229037680105433309054027, 245565962795477067301963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 48 (v := 2905686255516189771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 82 (v := 1183497306972927493195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 160 (v := 2364088927690338796619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 99 (v := 4725272169125161403467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 114 (v := 5905863789842572706891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 183 (v := 7086455410559984010315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 5 (v := 9447638651994806617163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 15 (v := 10628230272712217920587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 169 (v := 11808821893429629224011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 170 (v := 18892371617734097044555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 187 (v := 21253554859168919651403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 38 (v := 23614738100603742258251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 41 (v := 25975921342038564865099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 40 (v := 28337104583473387471947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 28 (v := 30698287824908210078795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 83 (v := 37781837549212677899339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 6 (v := 38962429169930089202763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 47 (v := 42504204032082323113035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 127 (v := 47226570514951968326731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 137 (v := 75560769412169839608907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 153 (v := 77921952653604662215755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 115 (v := 80283135895039484822603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 35 (v := 82644319136474307429451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 172 (v := 94450235343648420463691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 14 (v := 96811418585083243070539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 123 (v := 99172601826518065677387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 171 (v := 151118633138084163028043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 79 (v := 153479816379518985634891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 160 (v := 160563366103823453455435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 145 (v := 162924549345258276062283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 99 (v := 170008099069562743882827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 151 (v := 172369282310997566489675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 66 (v := 179452832035302034310219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 179 (v := 181814015276736856917067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 79 (v := 188897565001041324737611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 26 (v := 198342297966780615165003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 49 (v := 226676496863998486447179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 74 (v := 229037680105433309054027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 70 (v := 245565962795477067301963) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (592, [(11, 12)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(11, 12)]), (1376, [(0, 10), (1, 12), (2, 9), (3, 4), (5, 7), (6, 8)]), (3360, [(0, 10), (1, 4), (2, 12), (3, 9), (4, 9), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 2905686255516189771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2905686255516189771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2905686255516189771 keys moves eq walked)
end EmberLeaf2x8
namespace EmberLeaf2x9
def keys : List Nat := [3482147007819613259, 2364665388442642220107, 4725848629877464826955, 7087031871312287433803, 9448215112747110040651, 11809398354181932647499, 18892948078486400468043, 21254131319921223074891, 23615314561356045681739, 28337681044225690895435, 30698864285660513502283, 37782414009964981322827, 42504780492834626536523, 47227146975704271750219, 75561345872922143032395, 77922529114356965639243, 80283712355791788246091, 94450811804400723887179, 96811995045835546494027, 99173178287270369100875, 151119209598836466451531, 160563942564575756878923, 170008675530315047306315, 179453408496054337733707, 188898141461793628161099, 198342874427532918588491, 226677073324750789870667, 245566539256229370725451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 105 (v := 3482147007819613259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 25 (v := 2364665388442642220107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 141 (v := 4725848629877464826955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 40 (v := 7087031871312287433803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 56 (v := 9448215112747110040651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 26 (v := 11809398354181932647499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 17 (v := 18892948078486400468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 26 (v := 21254131319921223074891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 64 (v := 23615314561356045681739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 83 (v := 28337681044225690895435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 58 (v := 30698864285660513502283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 126 (v := 37782414009964981322827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 81 (v := 42504780492834626536523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 162 (v := 47227146975704271750219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 184 (v := 75561345872922143032395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 172 (v := 77922529114356965639243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 152 (v := 80283712355791788246091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 2 (v := 94450811804400723887179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 22 (v := 96811995045835546494027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 136 (v := 99173178287270369100875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 31 (v := 151119209598836466451531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 16 (v := 160563942564575756878923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 137 (v := 170008675530315047306315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 107 (v := 179453408496054337733707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 119 (v := 188898141461793628161099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 59 (v := 198342874427532918588491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 96 (v := 226677073324750789870667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 92 (v := 245566539256229370725451) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(11, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 3482147007819613259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3482147007819613259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3482147007819613259 keys moves eq walked)
end EmberLeaf2x9
