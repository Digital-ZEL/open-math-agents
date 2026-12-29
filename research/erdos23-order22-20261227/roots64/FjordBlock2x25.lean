import Batch006
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch050
import Batch055
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch069
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch109
import Batch114
import Batch115
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch145
import Batch147
import Batch156
import Batch157
import Batch159
import Batch160
import Batch167
import Batch173
import Batch180
import Batch184
import Batch188
import Batch191
import Batch193
import Batch194
import Batch206
import Batch208
import Batch209
import Batch210
import Batch214
import Batch219
import Batch222
import Batch223
import Batch224
import Batch226
import Batch227
import Batch228
import Batch234
import Batch243
import Batch248
import Batch285
import Batch288
import Batch291
import Batch306
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x23
def keys : List Nat := [15565919571436143691, 1196157540288847447115, 3557340781723670053963, 4737932402441081357387, 5918524023158492660811, 9460298885310726571083, 10640890506028137874507, 13002073747462960481355, 14182665368180371784779, 15363256988897783088203, 28349764816789307425867, 29530356437506718729291, 31891539678941541336139, 33072131299658952639563, 34252722920376363942987, 37794497782528597853259, 42516864265398243066955, 47239230748267888280651, 51961597231137533494347, 66128696679746469135435, 70851063162616114349131, 76754021266203170866251, 81476387749072816079947, 86198754231942461293643, 90921120714812106507339, 105088220163421042148427, 109810586646290687362123, 113352361508442921272395, 118074727991312566486091, 122797094474182211699787, 127519460957051856913483, 141686560405660792554571, 146408926888530437768267, 151131293371400082981963, 155853659854269728195659, 188910225234357244691531, 193632591717226889905227, 264468088960271568110667, 269190455443141213324363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 44 (v := 15565919571436143691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 38 (v := 1196157540288847447115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 142 (v := 3557340781723670053963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 1 (v := 4737932402441081357387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 119 (v := 5918524023158492660811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 135 (v := 9460298885310726571083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 185 (v := 10640890506028137874507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 80 (v := 13002073747462960481355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 2 (v := 14182665368180371784779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 50 (v := 15363256988897783088203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 13 (v := 28349764816789307425867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 150 (v := 29530356437506718729291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 171 (v := 31891539678941541336139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 94 (v := 33072131299658952639563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 174 (v := 34252722920376363942987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 169 (v := 37794497782528597853259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 73 (v := 42516864265398243066955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 123 (v := 47239230748267888280651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 145 (v := 51961597231137533494347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 191 (v := 66128696679746469135435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 129 (v := 70851063162616114349131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 59 (v := 76754021266203170866251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 50 (v := 81476387749072816079947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 29 (v := 86198754231942461293643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 103 (v := 90921120714812106507339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 102 (v := 105088220163421042148427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 137 (v := 109810586646290687362123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 29 (v := 113352361508442921272395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 64 (v := 118074727991312566486091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 14 (v := 122797094474182211699787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 189 (v := 127519460957051856913483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 184 (v := 141686560405660792554571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 54 (v := 146408926888530437768267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 129 (v := 151131293371400082981963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 63 (v := 155853659854269728195659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 128 (v := 188910225234357244691531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 97 (v := 193632591717226889905227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 165 (v := 264468088960271568110667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 20 (v := 269190455443141213324363) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(2, 3), (4, 5), (9, 10)]), (96, [(2, 3), (4, 5), (9, 10)]), (112, [(11, 12)]), (160, [(2, 3), (4, 5), (9, 10)]), (224, [(2, 3), (4, 5), (9, 10)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(2, 3), (4, 5), (9, 10)]), (480, [(2, 3), (4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(2, 3), (4, 5), (9, 10)]), (608, [(2, 3), (4, 5), (9, 10)]), (672, [(2, 3), (4, 5), (9, 10)]), (736, [(2, 3), (4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(2, 3), (4, 5), (9, 10)]), (992, [(2, 3), (4, 5), (9, 10)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(2, 3), (4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (3072, [(2, 3), (4, 5), (9, 10)]), (3136, [(2, 3), (4, 5), (9, 10)])]
theorem walked : RowMask.check 15565919571436143691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15565919571436143691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15565919571436143691 keys moves eq walked)
end FjordLeaf2x23
namespace FjordLeaf2x24
def keys : List Nat := [16142380323739567179, 4738508863193384780875, 9460875346063029994571, 14183241828932675208267, 28350341277541610849355, 33072707760411256063051, 37795074243280901276747, 42517440726150546490443, 47239807209020191704139, 51962173691889836917835, 66129273140498772558923, 113352937969195224695883, 118075304452064869909579, 122797670934934515123275, 127520037417804160336971, 141687136866413095978059, 151131869832152386405451, 188910801695109548115019, 264468665421023871534155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 60 (v := 16142380323739567179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 12 (v := 4738508863193384780875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 146 (v := 9460875346063029994571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 11 (v := 14183241828932675208267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 20 (v := 28350341277541610849355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 100 (v := 33072707760411256063051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 181 (v := 37795074243280901276747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 81 (v := 42517440726150546490443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 133 (v := 47239807209020191704139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 152 (v := 51962173691889836917835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 6 (v := 66129273140498772558923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 38 (v := 113352937969195224695883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 70 (v := 118075304452064869909579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 20 (v := 122797670934934515123275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 1 (v := 127520037417804160336971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 188 (v := 141687136866413095978059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 144 (v := 151131869832152386405451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 140 (v := 188910801695109548115019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 172 (v := 264468665421023871534155) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (960, [(11, 12)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)]), (3072, [(2, 3), (4, 5), (9, 10)])]
theorem walked : RowMask.check 16142380323739567179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16142380323739567179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16142380323739567179 keys moves eq walked)
end FjordLeaf2x24
namespace FjordLeaf2x25
def keys : List Nat := [16718841076042990667, 1197310461793454294091, 2377902082510865597515, 4739085323945688204363, 5919676944663099507787, 7100268565380510811211, 9461451806815333418059, 10642043427532744721483, 11822635048250156024907, 14183818289684978631755, 15364409910402389935179, 16545001531119801238603, 28350917738293914272843, 29531509359011325576267, 30712100979728736879691, 33073284221163559486539, 34253875841880970789963, 35434467462598382093387, 37795650704033204700235, 40156833945468027307083, 42518017186902849913931, 44879200428337672520779, 47240383669772495127627, 49601566911207317734475, 51962750152642140341323, 54323933394076962948171, 66129849601251075982411, 68491032842685898589259, 70852216084120721196107, 75574582566990366409803, 76755174187707777713227, 80296949049860011623499, 81477540670577422926923, 85019315532729656837195, 86199907153447068140619, 89741682015599302050891, 90922273636316713354315, 103908781464208237691979, 105089373084925648995403, 108631147947077882905675, 113353514429947528119371, 118075880912817173333067, 122798247395686818546763, 127520613878556463760459, 141687713327165399401547, 146410079810035044615243, 151132446292904689828939, 153493629534339512435787, 188911378155861851538507, 191272561397296674145355, 226690310018819013248075, 264469241881776174957643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 78 (v := 16718841076042990667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 50 (v := 1197310461793454294091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 114 (v := 2377902082510865597515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 19 (v := 4739085323945688204363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 128 (v := 5919676944663099507787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 136 (v := 7100268565380510811211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 153 (v := 9461451806815333418059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 2 (v := 10642043427532744721483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 150 (v := 11822635048250156024907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 16 (v := 14183818289684978631755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 58 (v := 15364409910402389935179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 10 (v := 16545001531119801238603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 25 (v := 28350917738293914272843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 157 (v := 29531509359011325576267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 47 (v := 30712100979728736879691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 105 (v := 33073284221163559486539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 180 (v := 34253875841880970789963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 2 (v := 35434467462598382093387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 5 (v := 37795650704033204700235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 114 (v := 40156833945468027307083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 88 (v := 42518017186902849913931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 21 (v := 44879200428337672520779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 140 (v := 47240383669772495127627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 61 (v := 49601566911207317734475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 157 (v := 51962750152642140341323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 76 (v := 54323933394076962948171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 11 (v := 66129849601251075982411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 48 (v := 68491032842685898589259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 135 (v := 70852216084120721196107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 14 (v := 75574582566990366409803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 66 (v := 76755174187707777713227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 145 (v := 80296949049860011623499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 55 (v := 81477540670577422926923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 94 (v := 85019315532729656837195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 34 (v := 86199907153447068140619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 116 (v := 89741682015599302050891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 105 (v := 90922273636316713354315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 159 (v := 103908781464208237691979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 105 (v := 105089373084925648995403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 185 (v := 108631147947077882905675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 47 (v := 113353514429947528119371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 75 (v := 118075880912817173333067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 25 (v := 122798247395686818546763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 5 (v := 127520613878556463760459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 0 (v := 141687713327165399401547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 58 (v := 146410079810035044615243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 159 (v := 151132446292904689828939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 83 (v := 153493629534339512435787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 155 (v := 188911378155861851538507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 162 (v := 191272561397296674145355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 96 (v := 226690310018819013248075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 179 (v := 264469241881776174957643) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 16718841076042990667 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16718841076042990667) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16718841076042990667 keys moves eq walked)
end FjordLeaf2x25
