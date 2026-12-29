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
namespace FjordLeaf1x19
def keys : List Nat := [15565778833947788363, 1196157399551359091787, 3557340640986181698635, 4737932261703593002059, 5918523882421004305483, 9460298744573238215755, 10640890365290649519179, 13002073606725472126027, 14182665227442883429451, 15363256848160294732875, 28349764676051819070539, 29530356296769230373963, 31891539538204052980811, 33072131158921464284235, 34252722779638875587659, 37794497641791109497931, 42516864124660754711627, 47239230607530399925323, 51961597090400045139019, 66128696539008980780107, 70851063021878625993803, 76754021125465682510923, 81476387608335327724619, 86198754091204972938315, 90921120574074618152011, 105088220022683553793099, 109810586505553199006795, 113352361367705432917067, 118074727850575078130763, 122797094333444723344459, 127519460816314368558155, 141686560264923304199243, 146408926747792949412939, 151131293230662594626635, 155853659713532239840331, 188910225093619756336203, 193632591576489401549899, 264468088819534079755339, 269190455302403724969035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 43 (v := 15565778833947788363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 37 (v := 1196157399551359091787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 141 (v := 3557340640986181698635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 0 (v := 4737932261703593002059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 118 (v := 5918523882421004305483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 134 (v := 9460298744573238215755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 184 (v := 10640890365290649519179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 79 (v := 13002073606725472126027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 1 (v := 14182665227442883429451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 49 (v := 15363256848160294732875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 12 (v := 28349764676051819070539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 149 (v := 29530356296769230373963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 170 (v := 31891539538204052980811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 93 (v := 33072131158921464284235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 173 (v := 34252722779638875587659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 168 (v := 37794497641791109497931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 72 (v := 42516864124660754711627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 122 (v := 47239230607530399925323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 144 (v := 51961597090400045139019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 190 (v := 66128696539008980780107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 128 (v := 70851063021878625993803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 58 (v := 76754021125465682510923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 49 (v := 81476387608335327724619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 28 (v := 86198754091204972938315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 102 (v := 90921120574074618152011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 101 (v := 105088220022683553793099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 136 (v := 109810586505553199006795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 28 (v := 113352361367705432917067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 63 (v := 118074727850575078130763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 13 (v := 122797094333444723344459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 188 (v := 127519460816314368558155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 183 (v := 141686560264923304199243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 53 (v := 146408926747792949412939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 128 (v := 151131293230662594626635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 62 (v := 155853659713532239840331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 127 (v := 188910225093619756336203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 96 (v := 193632591576489401549899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 164 (v := 264468088819534079755339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 19 (v := 269190455302403724969035) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (112, [(11, 12)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 15565778833947788363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15565778833947788363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15565778833947788363 keys moves eq walked)
end FjordLeaf1x19
namespace FjordLeaf1x20
def keys : List Nat := [16142239586251211851, 4738508722455896425547, 9460875205325541639243, 14183241688195186852939, 28350341136804122494027, 33072707619673767707723, 37795074102543412921419, 42517440585413058135115, 47239807068282703348811, 51962173551152348562507, 66129272999761284203595, 113352937828457736340555, 118075304311327381554251, 122797670794197026767947, 127520037277066671981643, 141687136725675607622731, 151131869691414898050123, 188910801554372059759691, 264468665280286383178827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 59 (v := 16142239586251211851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 11 (v := 4738508722455896425547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 145 (v := 9460875205325541639243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 10 (v := 14183241688195186852939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 19 (v := 28350341136804122494027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 99 (v := 33072707619673767707723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 180 (v := 37795074102543412921419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 80 (v := 42517440585413058135115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 132 (v := 47239807068282703348811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 151 (v := 51962173551152348562507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 5 (v := 66129272999761284203595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 37 (v := 113352937828457736340555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 69 (v := 118075304311327381554251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 19 (v := 122797670794197026767947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 0 (v := 127520037277066671981643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 187 (v := 141687136725675607622731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 143 (v := 151131869691414898050123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 139 (v := 188910801554372059759691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 171 (v := 264468665280286383178827) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (960, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)]), (3072, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 16142239586251211851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16142239586251211851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16142239586251211851 keys moves eq walked)
end FjordLeaf1x20
namespace FjordLeaf1x21
def keys : List Nat := [16718700338554635339, 1197310321055965938763, 2377901941773377242187, 4739085183208199849035, 5919676803925611152459, 7100268424643022455883, 9461451666077845062731, 10642043286795256366155, 11822634907512667669579, 14183818148947490276427, 15364409769664901579851, 16545001390382312883275, 28350917597556425917515, 29531509218273837220939, 30712100838991248524363, 33073284080426071131211, 34253875701143482434635, 35434467321860893738059, 37795650563295716344907, 40156833804730538951755, 42518017046165361558603, 44879200287600184165451, 47240383529035006772299, 49601566770469829379147, 51962750011904651985995, 54323933253339474592843, 66129849460513587627083, 68491032701948410233931, 70852215943383232840779, 75574582426252878054475, 76755174046970289357899, 80296948909122523268171, 81477540529839934571595, 85019315391992168481867, 86199907012709579785291, 89741681874861813695563, 90922273495579224998987, 103908781323470749336651, 105089372944188160640075, 108631147806340394550347, 113353514289210039764043, 118075880772079684977739, 122798247254949330191435, 127520613737818975405131, 141687713186427911046219, 146410079669297556259915, 151132446152167201473611, 153493629393602024080459, 188911378015124363183179, 191272561256559185790027, 226690309878081524892747, 264469241741038686602315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 77 (v := 16718700338554635339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 49 (v := 1197310321055965938763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 113 (v := 2377901941773377242187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 18 (v := 4739085183208199849035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 127 (v := 5919676803925611152459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 135 (v := 7100268424643022455883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 152 (v := 9461451666077845062731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 1 (v := 10642043286795256366155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 149 (v := 11822634907512667669579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 15 (v := 14183818148947490276427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 57 (v := 15364409769664901579851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 9 (v := 16545001390382312883275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 24 (v := 28350917597556425917515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 156 (v := 29531509218273837220939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 46 (v := 30712100838991248524363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 104 (v := 33073284080426071131211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 179 (v := 34253875701143482434635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 1 (v := 35434467321860893738059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 4 (v := 37795650563295716344907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 113 (v := 40156833804730538951755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 87 (v := 42518017046165361558603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 20 (v := 44879200287600184165451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 139 (v := 47240383529035006772299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 60 (v := 49601566770469829379147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 156 (v := 51962750011904651985995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 75 (v := 54323933253339474592843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 10 (v := 66129849460513587627083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 47 (v := 68491032701948410233931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 134 (v := 70852215943383232840779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 13 (v := 75574582426252878054475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 65 (v := 76755174046970289357899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 144 (v := 80296948909122523268171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 54 (v := 81477540529839934571595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 93 (v := 85019315391992168481867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 33 (v := 86199907012709579785291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 115 (v := 89741681874861813695563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 104 (v := 90922273495579224998987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 158 (v := 103908781323470749336651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 104 (v := 105089372944188160640075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 184 (v := 108631147806340394550347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 46 (v := 113353514289210039764043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 74 (v := 118075880772079684977739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 24 (v := 122798247254949330191435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 4 (v := 127520613737818975405131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 191 (v := 141687713186427911046219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 57 (v := 146410079669297556259915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 158 (v := 151132446152167201473611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 82 (v := 153493629393602024080459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 154 (v := 188911378015124363183179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 161 (v := 191272561256559185790027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 95 (v := 226690309878081524892747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 178 (v := 264469241741038686602315) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (992, [(4, 5), (9, 10), (11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 16718700338554635339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16718700338554635339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16718700338554635339 keys moves eq walked)
end FjordLeaf1x21
