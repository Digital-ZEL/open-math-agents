import Batch001
import Batch002
import Batch014
import Batch019
import Batch020
import Batch029
import Batch030
import Batch037
import Batch040
import Batch041
import Batch047
import Batch048
import Batch057
import Batch058
import Batch063
import Batch068
import Batch071
import Batch072
import Batch079
import Batch081
import Batch082
import Batch086
import Batch087
import Batch090
import Batch092
import Batch094
import Batch095
import Batch101
import Batch102
import Batch110
import Batch111
import Batch126
import Batch127
import Batch136
import Batch144
import Batch145
import Batch163
import Batch171
import Batch172
import Batch178
import Batch183
import Batch195
import Batch199
import Batch202
import Batch204
import Batch211
import Batch217
import Batch218
import Batch230
import Batch231
import Batch242
import Batch246
import Batch254
import Batch259
import Batch261
import Batch265
import Batch270
import Batch272
import Batch275
import Batch276
import Batch278
import Batch281
import Batch282
import Batch290
import Batch293
import Batch294
import Batch296
import Batch302
import Batch303
import Batch310
import Batch317
import Batch319
import Batch322
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf0x4
def keys : List Nat := [1735314673555145803, 1182326935390966449227, 2362918556108377752651, 4724101797543200359499, 5904693418260611662923, 7085285038978022966347, 9446468280412845573195, 11807651521847668180043, 14168834763282490786891, 16530018004717313393739, 18891201246152136000587, 20071792866869547304011, 21252384487586958607435, 23613567729021781214283, 24794159349739192517707, 25974750970456603821131, 28335934211891426427979, 30697117453326249034827, 37780667177630716855371, 42503033660500362069067, 47225400143370007282763, 51947766626239652496459, 75559599040587878564939, 76740190661305289868363, 80281965523457523778635, 81462557144174935082059, 94449064972066459419723, 95629656592783870723147, 99171431454936104633419, 100352023075653515936843, 113338530903545040274507, 118060897386414685488203, 151117462766502201984075, 155839829249371847197771, 160562195732241492411467, 165284562215111137625163, 170006928697980782838859, 174729295180850428052555, 179451661663720073266251, 188896394629459363693643, 193618761112329008907339, 198341127595198654121035, 203063494078068299334731, 226675326492416525403211, 231397692975286170616907, 245564792423895106257995, 250287158906764751471691, 264454258355373687112779, 269176624838243332326475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 101 (v := 1735314673555145803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 0 (v := 1182326935390966449227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 88 (v := 2362918556108377752651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 166 (v := 4724101797543200359499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 40 (v := 5904693418260611662923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 115 (v := 7085285038978022966347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 75 (v := 9446468280412845573195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 105 (v := 11807651521847668180043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 127 (v := 14168834763282490786891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 40 (v := 16530018004717313393739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 76 (v := 18891201246152136000587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 19 (v := 20071792866869547304011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 145 (v := 21252384487586958607435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 188 (v := 23613567729021781214283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 124 (v := 24794159349739192517707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 12 (v := 25974750970456603821131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 134 (v := 28335934211891426427979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 174 (v := 30697117453326249034827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 161 (v := 37780667177630716855371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 173 (v := 42503033660500362069067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 44 (v := 47225400143370007282763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 190 (v := 51947766626239652496459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 26 (v := 75559599040587878564939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 173 (v := 76740190661305289868363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 45 (v := 80281965523457523778635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 99 (v := 81462557144174935082059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 122 (v := 94449064972066459419723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 173 (v := 95629656592783870723147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 103 (v := 99171431454936104633419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 121 (v := 100352023075653515936843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 91 (v := 113338530903545040274507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 181 (v := 118060897386414685488203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 35 (v := 151117462766502201984075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 139 (v := 155839829249371847197771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 42 (v := 160562195732241492411467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 176 (v := 165284562215111137625163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 5 (v := 170006928697980782838859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 111 (v := 174729295180850428052555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 163 (v := 179451661663720073266251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 162 (v := 188896394629459363693643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 42 (v := 193618761112329008907339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 139 (v := 198341127595198654121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 183 (v := 203063494078068299334731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 131 (v := 226675326492416525403211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 159 (v := 231397692975286170616907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 21 (v := 245564792423895106257995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 127 (v := 250287158906764751471691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 107 (v := 264454258355373687112779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 107 (v := 269176624838243332326475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(0, 4), (1, 4), (2, 9), (3, 11), (4, 7), (5, 12), (6, 12), (8, 9), (9, 11), (10, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1735314673555145803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1735314673555145803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1735314673555145803 keys moves eq walked)
end DeltaLeaf0x4
namespace DeltaLeaf0x5
def keys : List Nat := [2311775425858569291, 4724678258295503782987, 9447044741165148996683, 18891777706904439424075, 28336510672643729851467, 37781243638383020278859, 47225976604122310706251, 75560175501340181988427, 94449641432818762843211, 113339107364297343697995, 151118039227254505407563, 160562772192993795834955, 170007505158733086262347, 179452238124472376689739, 188896971090211667117131, 198341704055950957544523, 226675902953168828826699, 245565368884647409681483, 264454834816125990536267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 165 (v := 2311775425858569291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 32 (v := 4724678258295503782987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 128 (v := 9447044741165148996683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 117 (v := 18891777706904439424075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 180 (v := 28336510672643729851467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 21 (v := 37781243638383020278859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 82 (v := 47225976604122310706251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 73 (v := 75560175501340181988427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 145 (v := 94449641432818762843211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 126 (v := 113339107364297343697995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 97 (v := 151118039227254505407563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 92 (v := 160562772192993795834955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 46 (v := 170007505158733086262347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 15 (v := 179452238124472376689739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 18 (v := 188896971090211667117131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 174 (v := 198341704055950957544523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 178 (v := 226675902953168828826699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 44 (v := 245565368884647409681483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 140 (v := 264454834816125990536267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1344, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 2311775425858569291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2311775425858569291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2311775425858569291 keys moves eq walked)
end DeltaLeaf0x5
namespace DeltaLeaf0x6
def keys : List Nat := [2888236178161992779, 1183479856895573296203, 2364071477612984599627, 4725254719047807206475, 5905846339765218509899, 7086437960482629813323, 9447621201917452420171, 11808804443352275027019, 14169987684787097633867, 16531170926221920240715, 18892354167656742847563, 20072945788374154150987, 21253537409091565454411, 23614720650526388061259, 25975903891961210668107, 28337087133396033274955, 30698270374830855881803, 37781820099135323702347, 42504186582004968916043, 47226553064874614129739, 51948919547744259343435, 75560751962092485411915, 76741343582809896715339, 80283118444962130625611, 94450217893571066266699, 95630809514288477570123, 99172584376440711480395, 113339683825049647121483, 118062050307919292335179, 151118615688006808831051, 153479798929441631437899, 160563348653746099258443, 162924531895180921865291, 170008081619485389685835, 172369264860920212292683, 179452814585224680113227, 181813997826659502720075, 188897547550963970540619, 198342280516703260968011, 226676479413921132250187, 245565945345399713104971, 264455411276878293959755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 31 (v := 2888236178161992779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 66 (v := 1183479856895573296203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 143 (v := 2364071477612984599627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 83 (v := 4725254719047807206475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 98 (v := 5905846339765218509899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 167 (v := 7086437960482629813323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 181 (v := 9447621201917452420171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 153 (v := 11808804443352275027019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 171 (v := 14169987684787097633867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 69 (v := 16531170926221920240715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 157 (v := 18892354167656742847563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 52 (v := 20072945788374154150987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 174 (v := 21253537409091565454411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 28 (v := 23614720650526388061259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 31 (v := 25975903891961210668107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 29 (v := 28337087133396033274955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 18 (v := 30698270374830855881803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 68 (v := 37781820099135323702347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 32 (v := 42504186582004968916043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 114 (v := 47226553064874614129739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 26 (v := 51948919547744259343435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 121 (v := 75560751962092485411915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 19 (v := 76741343582809896715339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 99 (v := 80283118444962130625611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 169 (v := 94450217893571066266699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 188 (v := 95630809514288477570123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 120 (v := 99172584376440711480395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 159 (v := 113339683825049647121483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 20 (v := 118062050307919292335179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 154 (v := 151118615688006808831051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 62 (v := 153479798929441631437899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 144 (v := 160563348653746099258443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 129 (v := 162924531895180921865291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 86 (v := 170008081619485389685835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 138 (v := 172369264860920212292683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 55 (v := 179452814585224680113227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 170 (v := 181813997826659502720075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 64 (v := 188897547550963970540619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 13 (v := 198342280516703260968011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 33 (v := 226676479413921132250187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 67 (v := 245565945345399713104971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 172 (v := 264455411276878293959755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(11, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 2888236178161992779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2888236178161992779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2888236178161992779 keys moves eq walked)
end DeltaLeaf0x6
namespace DeltaLeaf0x7
def keys : List Nat := [3464696930465416267, 2364647938365288023115, 4725831179800110629963, 7087014421234933236811, 9448197662669755843659, 11809380904104578450507, 14170564145539401057355, 18892930628409046271051, 21254113869843868877899, 23615297111278691484747, 28337663594148336698443, 30698846835583159305291, 37782396559887627125835, 42504763042757272339531, 47227129525626917553227, 51949496008496562766923, 75561328422844788835403, 80283694905714434049099, 94450794354323369690187, 99173160837193014903883, 113340260285801950544971, 118062626768671595758667, 151119192148759112254539, 160563925114498402681931, 170008658080237693109323, 179453391045976983536715, 188898124011716273964107, 198342856977455564391499, 226677055874673435673675, 245566521806152016528459, 264455987737630597383243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 86 (v := 3464696930465416267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 6 (v := 2364647938365288023115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 128 (v := 4725831179800110629963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 24 (v := 7087014421234933236811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 37 (v := 9448197662669755843659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 8 (v := 11809380904104578450507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 190 (v := 14170564145539401057355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 1 (v := 18892930628409046271051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 10 (v := 21254113869843868877899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 52 (v := 23615297111278691484747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 68 (v := 28337663594148336698443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 47 (v := 30698846835583159305291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 108 (v := 37782396559887627125835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 68 (v := 42504763042757272339531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 147 (v := 47227129525626917553227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 39 (v := 51949496008496562766923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 168 (v := 75561328422844788835403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 140 (v := 80283694905714434049099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 190 (v := 94450794354323369690187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 133 (v := 99173160837193014903883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 187 (v := 113340260285801950544971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 37 (v := 118062626768671595758667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 12 (v := 151119192148759112254539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 189 (v := 160563925114498402681931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 121 (v := 170008658080237693109323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 92 (v := 179453391045976983536715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 101 (v := 188898124011716273964107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 44 (v := 198342856977455564391499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 80 (v := 226677055874673435673675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 88 (v := 245566521806152016528459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 8 (v := 264455987737630597383243) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)])]
theorem walked : RowMask.check 3464696930465416267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3464696930465416267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3464696930465416267 keys moves eq walked)
end DeltaLeaf0x7
