import Batch001
import Batch002
import Batch013
import Batch014
import Batch018
import Batch019
import Batch026
import Batch029
import Batch030
import Batch037
import Batch040
import Batch046
import Batch047
import Batch057
import Batch071
import Batch079
import Batch081
import Batch086
import Batch087
import Batch090
import Batch092
import Batch110
import Batch111
import Batch119
import Batch126
import Batch127
import Batch131
import Batch162
import Batch163
import Batch171
import Batch172
import Batch177
import Batch178
import Batch183
import Batch186
import Batch187
import Batch195
import Batch199
import Batch202
import Batch204
import Batch211
import Batch216
import Batch217
import Batch218
import Batch220
import Batch229
import Batch230
import Batch242
import Batch246
import Batch253
import Batch254
import Batch259
import Batch264
import Batch265
import Batch270
import Batch272
import Batch281
import Batch282
import Batch289
import Batch290
import Batch302
import Batch303
import Batch310
import Batch313
import Batch314
import Batch316
import Batch317
import Batch319
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf2x3
def keys : List Nat := [1154358018205746251, 2362337599453028353099, 4723520840887850959947, 9445887323757496173643, 18890620289496786601035, 23612986772366431814731, 37780086220975367455819, 42502452703845012669515, 75559018083932529165387, 80281384566802174379083, 85003751049671819592779, 94448484015411110020171, 99170850498280755233867, 113337949946889690874955, 118060316429759336088651, 151116881809846852584523, 155839248292716497798219, 160561614775586143011915, 170006347741325433439307, 174728714224195078653003, 188895813672804014294091, 193618180155673659507787, 226674745535761176003659, 231397112018630821217355, 236119478501500466431051, 245564211467239756858443, 250286577950109402072139, 264453677398718337713227, 269176043881587982926923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 2 (v := 1154358018205746251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 191 (v := 2362337599453028353099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 73 (v := 4723520840887850959947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 189 (v := 9445887323757496173643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 1 (v := 18890620289496786601035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 126 (v := 23612986772366431814731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 81 (v := 37780086220975367455819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 102 (v := 42502452703845012669515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 139 (v := 75559018083932529165387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 169 (v := 80281384566802174379083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 164 (v := 85003751049671819592779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 79 (v := 94448484015411110020171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 69 (v := 99170850498280755233867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 39 (v := 113337949946889690874955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 139 (v := 118060316429759336088651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 129 (v := 151116881809846852584523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 47 (v := 155839248292716497798219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 157 (v := 160561614775586143011915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 123 (v := 170006347741325433439307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 50 (v := 174728714224195078653003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 84 (v := 188895813672804014294091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 165 (v := 193618180155673659507787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 53 (v := 226674745535761176003659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 94 (v := 231397112018630821217355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 167 (v := 236119478501500466431051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 172 (v := 245564211467239756858443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 94 (v := 250286577950109402072139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 60 (v := 264453677398718337713227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 73 (v := 269176043881587982926923) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3520, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1154358018205746251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1154358018205746251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1154358018205746251 keys moves eq walked)
end CedarLeaf2x3
namespace CedarLeaf2x4
def keys : List Nat := [1730818770509169739, 1182322439487920473163, 2362914060205331776587, 3543505680922743080011, 4724097301640154383435, 5904688922357565686859, 7085280543074976990283, 9446463784509799597131, 11807647025944622203979, 18891196750249090024523, 20071788370966501327947, 21252379991683912631371, 23613563233118735238219, 24794154853836146541643, 25974746474553557845067, 37780662681727670879307, 38961254302445082182731, 42503029164597316093003, 43683620785314727396427, 75559594544684832588875, 76740186165402243892299, 80281961027554477802571, 81462552648271889105995, 85004327510424123016267, 94449060476163413443659, 95629652096880824747083, 99171426959033058657355, 100352018579750469960779, 113338526407641994298443, 114519118028359405601867, 118060892890511639512139, 119241484511229050815563, 151117458270599156008011, 155839824753468801221707, 160562191236338446435403, 170006924202077736862795, 174729290684947382076491, 188896390133556317717579, 193618756616425962931275, 226675321996513479427147, 231397688479383124640843, 236120054962252769854539, 245564787927992060281931, 250287154410861705495627, 264454253859470641136715, 269176620342340286350411]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 89 (v := 1730818770509169739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 182 (v := 1182322439487920473163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 80 (v := 2362914060205331776587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 84 (v := 3543505680922743080011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 154 (v := 4724097301640154383435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 30 (v := 5904688922357565686859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 107 (v := 7085280543074976990283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 66 (v := 9446463784509799597131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 99 (v := 11807647025944622203979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 68 (v := 18891196750249090024523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 14 (v := 20071788370966501327947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 140 (v := 21252379991683912631371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 180 (v := 23613563233118735238219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 119 (v := 24794154853836146541643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 7 (v := 25974746474553557845067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 151 (v := 37780662681727670879307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 172 (v := 38961254302445082182731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 163 (v := 42503029164597316093003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 178 (v := 43683620785314727396427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 17 (v := 75559594544684832588875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 166 (v := 76740186165402243892299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 36 (v := 80281961027554477802571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 93 (v := 81462552648271889105995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 2 (v := 85004327510424123016267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 115 (v := 94449060476163413443659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 169 (v := 95629652096880824747083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 96 (v := 99171426959033058657355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 117 (v := 100352018579750469960779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 81 (v := 113338526407641994298443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 113 (v := 114519118028359405601867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 172 (v := 118060892890511639512139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 80 (v := 119241484511229050815563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 24 (v := 151117458270599156008011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 128 (v := 155839824753468801221707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 34 (v := 160562191236338446435403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 190 (v := 170006924202077736862795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 104 (v := 174729290684947382076491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 154 (v := 188896390133556317717579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 34 (v := 193618756616425962931275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 122 (v := 226675321996513479427147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 150 (v := 231397688479383124640843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 5 (v := 236120054962252769854539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 14 (v := 245564787927992060281931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 120 (v := 250287154410861705495627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 98 (v := 264454253859470641136715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 99 (v := 269176620342340286350411) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3520, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1730818770509169739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1730818770509169739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1730818770509169739 keys moves eq walked)
end CedarLeaf2x4
namespace CedarLeaf2x5
def keys : List Nat := [2307279522812593227, 4724673762392457806923, 9447040245262103020619, 18891773211001393448011, 37781239142479974302795, 75560171005437136012363, 85004903971176426439755, 94449636936915716867147, 113339102868394297721931, 151118034731351459431499, 160562767697090749858891, 170007500662830040286283, 188896966594308621141067, 226675898457265782850635, 236120631423005073278027, 245565364388744363705419, 264454830320222944560203]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 150 (v := 2307279522812593227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 19 (v := 4724673762392457806923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 116 (v := 9447040245262103020619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 108 (v := 18891773211001393448011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 10 (v := 37781239142479974302795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 64 (v := 75560171005437136012363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 23 (v := 85004903971176426439755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 138 (v := 94449636936915716867147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 115 (v := 113339102868394297721931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 82 (v := 151118034731351459431499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 81 (v := 160562767697090749858891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 37 (v := 170007500662830040286283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 7 (v := 188896966594308621141067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 169 (v := 226675898457265782850635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 26 (v := 236120631423005073278027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 37 (v := 245565364388744363705419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 129 (v := 264454830320222944560203) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (1088, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2307279522812593227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2307279522812593227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2307279522812593227 keys moves eq walked)
end CedarLeaf2x5
namespace CedarLeaf2x6
def keys : List Nat := [2883740275116016715, 1183475360992527320139, 2364066981709938623563, 4725250223144761230411, 5905841843862172533835, 7086433464579583837259, 9447616706014406444107, 11808799947449229050955, 18892349671753696871499, 20072941292471108174923, 21253532913188519478347, 23614716154623342085195, 25975899396058164692043, 37781815603232277726283, 38962407223949689029707, 42504182086101922939979, 75560747466189439435851, 76741339086906850739275, 80283113949059084649547, 85005480431928729863243, 94450213397668020290635, 95630805018385431594059, 113339679329146601145419, 114520270949864012448843, 118062045812016246359115, 151118611192103762854987, 153479794433538585461835, 160563344157843053282379, 162924527399277875889227, 170008077123582343709771, 172369260365017166316619, 188897543055060924564555, 226676474918018086274123, 236121207883757376701515, 245565940849496667128907, 264455406780975247983691]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 20 (v := 2883740275116016715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 55 (v := 1183475360992527320139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 132 (v := 2364066981709938623563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 72 (v := 4725250223144761230411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 87 (v := 5905841843862172533835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 156 (v := 7086433464579583837259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 173 (v := 9447616706014406444107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 145 (v := 11808799947449229050955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 149 (v := 18892349671753696871499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 46 (v := 20072941292471108174923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 168 (v := 21253532913188519478347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 23 (v := 23614716154623342085195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 28 (v := 25975899396058164692043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 59 (v := 37781815603232277726283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 191 (v := 38962407223949689029707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 23 (v := 42504182086101922939979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 111 (v := 75560747466189439435851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 13 (v := 76741339086906850739275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 89 (v := 80283113949059084649547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 45 (v := 85005480431928729863243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 162 (v := 94450213397668020290635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 184 (v := 95630805018385431594059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 150 (v := 113339679329146601145419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 118 (v := 114520270949864012448843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 13 (v := 118062045812016246359115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 143 (v := 151118611192103762854987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 51 (v := 153479794433538585461835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 136 (v := 160563344157843053282379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 121 (v := 162924527399277875889227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 78 (v := 170008077123582343709771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 132 (v := 172369260365017166316619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 55 (v := 188897543055060924564555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 23 (v := 226676474918018086274123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 48 (v := 236121207883757376701515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 60 (v := 245565940849496667128907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 163 (v := 264455406780975247983691) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (592, [(11, 12)]), (1104, [(11, 12)]), (1216, [(0, 6), (4, 12), (5, 11), (9, 10), (10, 12)]), (1344, [(0, 6), (4, 12), (5, 11), (7, 8), (9, 10), (10, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1616, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2883740275116016715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2883740275116016715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2883740275116016715 keys moves eq walked)
end CedarLeaf2x6
