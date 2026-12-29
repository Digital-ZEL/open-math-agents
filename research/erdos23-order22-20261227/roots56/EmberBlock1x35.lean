import Batch009
import Batch012
import Batch017
import Batch018
import Batch024
import Batch025
import Batch028
import Batch034
import Batch035
import Batch039
import Batch043
import Batch046
import Batch052
import Batch054
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch076
import Batch077
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch098
import Batch101
import Batch103
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch117
import Batch119
import Batch124
import Batch125
import Batch130
import Batch134
import Batch140
import Batch141
import Batch144
import Batch169
import Batch171
import Batch173
import Batch182
import Batch184
import Batch189
import Batch190
import Batch191
import Batch215
import Batch219
import Batch222
import Batch237
import Batch244
import Batch249
import Batch252
import Batch257
import Batch260
import Batch262
import Batch263
import Batch268
import Batch271
import Batch277
import Batch279
import Batch286
import Batch289
import Batch291
import Batch292
import Batch295
import Batch296
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x34
def keys : List Nat := [37768472081797153867, 628064282440502805579, 1218360092799208457291, 1808655903157914109003, 2398951713516619760715, 2989247523875325412427, 3579543334234031064139, 4760134954951442367563, 5940726575668853670987, 7121318196386264974411, 8301909817103676277835, 9482501437821087581259, 10072797248179793232971, 10663093058538498884683, 11843684679255910188107, 13024276299973321491531, 14204867920690732794955, 15385459541408144098379, 16566051162125555401803, 17746642782842966705227, 18927234403560378008651, 20107826024277789312075, 21288417644995200615499, 22469009265712611918923, 23649600886430023222347, 24830192507147434525771, 26010784127864845829195, 27191375748582257132619, 28371967369299668436043, 29552558990017079739467, 30733150610734491042891, 31913742231451902346315, 33094333852169313649739, 34274925472886724953163, 35455517093604136256587, 36636108714321547560011, 37816700335038958863435, 38406996145397664515147, 40177883576473781470283, 40768179386832487121995, 42539066817908604077131, 44900250059343426683979, 47261433300778249290827, 47851729111136954942539, 49622616542213071897675, 75595632197996120573003, 76185928008354826224715, 76776223818713531876427, 80317998680865765786699, 81498590301583177090123, 85040365163735411000395, 85630660974094116652107, 86220956784452822303819, 113374564060953282282571, 118096930543822927496267, 122819297026692572709963, 151153495923910443992139, 153514679165345266598987, 155875862406780089205835, 158237045648214911812683, 160598228889649734419531, 162959412131084557026379, 165320595372519379633227, 167681778613954202240075, 170042961855389024846923, 172404145096823847453771, 179487694821128315274315, 181848878062563137881163, 188932427786867605701707, 191293611028302428308555, 193654794269737250915403, 196015977511172073522251, 198377160752606896129099, 200738343994041718735947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 57 (v := 37768472081797153867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 187 (v := 628064282440502805579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 59 (v := 1218360092799208457291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 59 (v := 1808655903157914109003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 40 (v := 2398951713516619760715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 168 (v := 2989247523875325412427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 72 (v := 3579543334234031064139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 149 (v := 4760134954951442367563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 42 (v := 5940726575668853670987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 151 (v := 7121318196386264974411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 50 (v := 8301909817103676277835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 114 (v := 9482501437821087581259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 84 (v := 10072797248179793232971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 95 (v := 10663093058538498884683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 160 (v := 11843684679255910188107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 152 (v := 13024276299973321491531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 181 (v := 14204867920690732794955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 108 (v := 15385459541408144098379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 119 (v := 16566051162125555401803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 88 (v := 17746642782842966705227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 138 (v := 18927234403560378008651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 140 (v := 20107826024277789312075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 131 (v := 21288417644995200615499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 35 (v := 22469009265712611918923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 120 (v := 23649600886430023222347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 90 (v := 24830192507147434525771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 57 (v := 26010784127864845829195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 155 (v := 27191375748582257132619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 119 (v := 28371967369299668436043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 32 (v := 29552558990017079739467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 190 (v := 30733150610734491042891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 31 (v := 31913742231451902346315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 32 (v := 33094333852169313649739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 30 (v := 34274925472886724953163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 76 (v := 35455517093604136256587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 158 (v := 36636108714321547560011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 14 (v := 37816700335038958863435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 124 (v := 38406996145397664515147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 146 (v := 40177883576473781470283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 87 (v := 40768179386832487121995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 135 (v := 42539066817908604077131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 153 (v := 44900250059343426683979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 14 (v := 47261433300778249290827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 37 (v := 47851729111136954942539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 14 (v := 49622616542213071897675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 102 (v := 75595632197996120573003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 97 (v := 76185928008354826224715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 162 (v := 76776223818713531876427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 37 (v := 80317998680865765786699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 104 (v := 81498590301583177090123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 114 (v := 85040365163735411000395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 112 (v := 85630660974094116652107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 64 (v := 86220956784452822303819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 27 (v := 113374564060953282282571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 166 (v := 118096930543822927496267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 111 (v := 122819297026692572709963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 101 (v := 151153495923910443992139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 31 (v := 153514679165345266598987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 53 (v := 155875862406780089205835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 86 (v := 158237045648214911812683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 90 (v := 160598228889649734419531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 117 (v := 162959412131084557026379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 144 (v := 165320595372519379633227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 177 (v := 167681778613954202240075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 112 (v := 170042961855389024846923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 91 (v := 172404145096823847453771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 112 (v := 179487694821128315274315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 42 (v := 181848878062563137881163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 22 (v := 188932427786867605701707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 0 (v := 191293611028302428308555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 138 (v := 193654794269737250915403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 169 (v := 196015977511172073522251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 59 (v := 198377160752606896129099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 91 (v := 200738343994041718735947) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (152, [(11, 12)]), (168, [(4, 5), (9, 10), (11, 12)]), (184, [(11, 12)]), (680, [(4, 5), (9, 10), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(0, 3), (1, 11), (2, 12), (4, 6), (5, 8), (7, 10), (8, 11), (9, 12), (10, 11)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(0, 10), (1, 8), (2, 12), (3, 12), (4, 5), (5, 11), (6, 9), (7, 12), (8, 10), (9, 10), (10, 11)]), (1672, [(0, 10), (1, 8), (2, 12), (3, 12), (4, 5), (5, 11), (6, 9), (7, 12), (8, 10), (9, 10), (10, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 37768472081797153867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37768472081797153867) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37768472081797153867 keys moves eq walked)
end EmberLeaf1x34
namespace EmberLeaf1x35
def keys : List Nat := [39786084714859136075, 1220377705432270439499, 2400969326149681742923, 4762152567584504349771, 5942744188301915653195, 7123335809019326956619, 9484519050454149563467, 10665110671171560866891, 11845702291888972170315, 18929252016193439990859, 20109843636910851294283, 21290435257628262597707, 28373984981932730418251, 29554576602650141721675, 30735168223367553025099, 37818717947672020845643, 40179901189106843452491, 42541084430541666059339, 44902267671976488666187, 47263450913411311273035, 49624634154846133879883, 75597649810629182555211, 76778241431346593858635, 85042382776368472982603, 86222974397085884286027, 113376581673586344264779, 122821314639325634692171, 151155513536543505974347, 153516696777978328581195, 160600246502282796401739, 162961429743717619008587, 170044979468022086829131, 172406162709456909435979, 179489712433761377256523, 181850895675196199863371, 188934445399500667683915, 191295628640935490290763, 198379178365239958111307, 200740361606674780718155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 149 (v := 39786084714859136075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 90 (v := 1220377705432270439499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 86 (v := 2400969326149681742923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 39 (v := 4762152567584504349771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 70 (v := 5942744188301915653195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 176 (v := 7123335809019326956619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 182 (v := 9484519050454149563467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 110 (v := 10665110671171560866891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 181 (v := 11845702291888972170315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 14 (v := 18929252016193439990859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 159 (v := 20109843636910851294283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 142 (v := 21290435257628262597707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 174 (v := 28373984981932730418251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 45 (v := 29554576602650141721675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 10 (v := 30735168223367553025099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 83 (v := 37818717947672020845643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 157 (v := 40179901189106843452491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 167 (v := 42541084430541666059339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 162 (v := 44902267671976488666187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 52 (v := 47263450913411311273035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 23 (v := 49624634154846133879883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 169 (v := 75597649810629182555211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 188 (v := 76778241431346593858635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 153 (v := 85042382776368472982603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 74 (v := 86222974397085884286027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 75 (v := 113376581673586344264779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 131 (v := 122821314639325634692171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 191 (v := 151155513536543505974347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 49 (v := 153516696777978328581195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 156 (v := 160600246502282796401739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 132 (v := 162961429743717619008587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 179 (v := 170044979468022086829131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 98 (v := 172406162709456909435979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 165 (v := 179489712433761377256523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 52 (v := 181850895675196199863371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 87 (v := 188934445399500667683915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 9 (v := 191295628640935490290763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 93 (v := 198379178365239958111307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 99 (v := 200740361606674780718155) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1600, [(0, 2), (1, 10), (2, 6), (3, 9), (4, 6), (5, 7), (6, 12), (7, 11), (9, 10), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 39786084714859136075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39786084714859136075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39786084714859136075 keys moves eq walked)
end EmberLeaf1x35
