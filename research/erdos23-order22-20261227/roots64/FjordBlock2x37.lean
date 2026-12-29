import Batch009
import Batch012
import Batch017
import Batch024
import Batch028
import Batch035
import Batch036
import Batch039
import Batch043
import Batch046
import Batch052
import Batch056
import Batch060
import Batch062
import Batch066
import Batch067
import Batch069
import Batch070
import Batch098
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch117
import Batch119
import Batch124
import Batch130
import Batch131
import Batch134
import Batch140
import Batch144
import Batch146
import Batch147
import Batch157
import Batch158
import Batch159
import Batch161
import Batch162
import Batch169
import Batch173
import Batch182
import Batch184
import Batch189
import Batch191
import Batch194
import Batch207
import Batch208
import Batch210
import Batch215
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch237
import Batch239
import Batch241
import Batch244
import Batch245
import Batch257
import Batch259
import Batch260
import Batch261
import Batch277
import Batch278
import Batch279
import Batch286
import Batch287
import Batch289
import Batch295
import Batch296
import Batch300
import Batch301
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x36
def keys : List Nat := [39344925603952362571, 629640735962658014283, 1219936546321363665995, 2400528167038774969419, 3581119787756186272843, 4761711408473597576267, 5352007218832303227979, 5942303029191008879691, 7122894649908420183115, 8303486270625831486539, 9484077891343242789963, 10664669512060654093387, 11845261132778065396811, 13025852753495476700235, 14206444374212888003659, 15387035994930299307083, 16567627615647710610507, 17748219236365121913931, 28373543822821823644747, 29554135443539234948171, 30734727064256646251595, 31915318684974057555019, 33095910305691468858443, 34276501926408880161867, 35457093547126291465291, 36637685167843702768715, 37818276788561114072139, 38408572598919819723851, 40179460029995936678987, 42540643271430759285835, 43130939081789464937547, 44901826512865581892683, 47263009754300404499531, 49624192995735227106379, 51985376237170049713227, 54346559478604872320075, 66152475685778985354315, 68513658927213807961163, 70874842168648630568011, 73236025410083453174859, 75597208651518275781707, 76777800272235687085131, 80319575134387920995403, 81500166755105332298827, 85041941617257566209099, 86222533237974977512523, 89764308100127211422795, 90944899720844622726219, 103931407548736147063883, 105111999169453558367307, 108653774031605792277579, 109834365652323203581003, 113376140514475437491275, 118098506997345082704971, 122820873480214727918667, 127543239963084373132363, 141710339411693308773451, 146432705894562953987147, 151155072377432599200843, 151745368187791304852555, 152335663998150010504267, 153516255618867421807691, 154696847239584833111115, 160599805343171889628235, 161780396963889300931659, 162960988584606712235083, 164141580205324123538507, 179489271274650470483019, 180669862895367881786443, 181850454516085293089867, 183031046136802704393291, 188934004240389760910411, 189524300050748466562123, 191295187481824583517259, 198378737206129051337803, 200739920447563873944651, 217268203137607632192587, 219629386379042454799435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 133 (v := 39344925603952362571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 191 (v := 629640735962658014283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 74 (v := 1219936546321363665995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 70 (v := 2400528167038774969419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 83 (v := 3581119787756186272843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 23 (v := 4761711408473597576267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 130 (v := 5352007218832303227979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 54 (v := 5942303029191008879691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 160 (v := 7122894649908420183115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 53 (v := 8303486270625831486539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 168 (v := 9484077891343242789963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 101 (v := 10664669512060654093387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 167 (v := 11845261132778065396811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 153 (v := 13025852753495476700235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 9 (v := 14206444374212888003659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 112 (v := 15387035994930299307083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 124 (v := 16567627615647710610507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 89 (v := 17748219236365121913931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 163 (v := 28373543822821823644747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 37 (v := 29554135443539234948171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 1 (v := 30734727064256646251595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 32 (v := 31915318684974057555019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 43 (v := 33095910305691468858443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 32 (v := 34276501926408880161867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 77 (v := 35457093547126291465291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 159 (v := 36637685167843702768715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 69 (v := 37818276788561114072139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 126 (v := 38408572598919819723851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 149 (v := 40179460029995936678987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 154 (v := 42540643271430759285835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 156 (v := 43130939081789464937547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 155 (v := 44901826512865581892683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 42 (v := 47263009754300404499531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 16 (v := 49624192995735227106379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 68 (v := 51985376237170049713227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 144 (v := 54346559478604872320075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 190 (v := 66152475685778985354315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 131 (v := 68513658927213807961163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 35 (v := 70874842168648630568011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 16 (v := 73236025410083453174859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 153 (v := 75597208651518275781707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 174 (v := 76777800272235687085131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 80 (v := 80319575134387920995403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 114 (v := 81500166755105332298827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 143 (v := 85041941617257566209099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 68 (v := 86222533237974977512523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 36 (v := 89764308100127211422795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 115 (v := 90944899720844622726219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 145 (v := 103931407548736147063883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 122 (v := 105111999169453558367307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 85 (v := 108653774031605792277579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 143 (v := 109834365652323203581003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 61 (v := 113376140514475437491275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 177 (v := 118098506997345082704971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 123 (v := 122820873480214727918667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 49 (v := 127543239963084373132363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 74 (v := 141710339411693308773451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 102 (v := 146432705894562953987147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 175 (v := 151155072377432599200843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 182 (v := 151745368187791304852555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 75 (v := 152335663998150010504267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 33 (v := 153516255618867421807691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 101 (v := 154696847239584833111115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 143 (v := 160599805343171889628235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 11 (v := 161780396963889300931659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 119 (v := 162960988584606712235083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 30 (v := 164141580205324123538507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 154 (v := 179489271274650470483019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 87 (v := 180669862895367881786443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 43 (v := 181850454516085293089867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 99 (v := 183031046136802704393291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 73 (v := 188934004240389760910411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 86 (v := 189524300050748466562123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 1 (v := 191295187481824583517259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 83 (v := 198378737206129051337803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 92 (v := 200739920447563873944651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 172 (v := 217268203137607632192587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 43 (v := 219629386379042454799435) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (24, [(2, 3), (4, 5), (9, 10), (11, 12)]), (28, [(11, 12)]), (36, [(11, 12)]), (40, [(2, 3), (4, 5), (9, 10), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (88, [(2, 3), (4, 5), (9, 10), (11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(2, 3), (4, 5), (9, 10), (11, 12)]), (616, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1108, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2072, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2088, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2600, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)])]
theorem walked : RowMask.check 39344925603952362571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39344925603952362571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39344925603952362571 keys moves eq walked)
end FjordLeaf2x36
namespace FjordLeaf2x37
def keys : List Nat := [39777271168179930187, 1220368891885591233611, 2400960512603002537035, 4762143754037825143883, 5942735374755236447307, 7123326995472647750731, 9484510236907470357579, 10665101857624881661003, 11845693478342292964427, 14206876719777115571275, 28373976168386051212363, 29554567789103462515787, 30735159409820873819211, 33096342651255696426059, 37818709134125341639755, 40179892375560164246603, 42541075616994986853451, 44902258858429809460299, 47263442099864632067147, 49624625341299454673995, 51985808582734277280843, 66152908031343212921931, 68514091272778035528779, 70875274514212858135627, 75597640997082503349323, 76778232617799914652747, 80320007479952148563019, 81500599100669559866443, 85042373962821793776715, 86222965583539205080139, 89764740445691438990411, 103931839894300374631499, 105112431515017785934923, 108654206377170019845195, 113376572860039665058891, 118098939342909310272587, 122821305825778955486283, 127543672308648600699979, 141710771757257536341067, 146433138240127181554763, 151155504722996826768459, 153516687964431649375307, 160600237688736117195851, 162961420930170939802699, 179489703620214698050635, 181850886861649520657483, 188934436585953988478027, 191295619827388811084875, 198379169551693278905419, 200740352793128101512267, 217268635483171859760203, 219629818724606682367051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 141 (v := 39777271168179930187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 82 (v := 1220368891885591233611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 78 (v := 2400960512603002537035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 31 (v := 4762143754037825143883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 62 (v := 5942735374755236447307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 168 (v := 7123326995472647750731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 175 (v := 9484510236907470357579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 106 (v := 10665101857624881661003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 174 (v := 11845693478342292964427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 14 (v := 14206876719777115571275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 169 (v := 28373976168386051212363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 42 (v := 29554567789103462515787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 6 (v := 30735159409820873819211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 48 (v := 33096342651255696426059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 75 (v := 37818709134125341639755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 154 (v := 40179892375560164246603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 160 (v := 42541075616994986853451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 160 (v := 44902258858429809460299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 47 (v := 47263442099864632067147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 21 (v := 49624625341299454673995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 72 (v := 51985808582734277280843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 3 (v := 66152908031343212921931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 135 (v := 68514091272778035528779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 40 (v := 70875274514212858135627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 161 (v := 75597640997082503349323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 180 (v := 76778232617799914652747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 87 (v := 80320007479952148563019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 119 (v := 81500599100669559866443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 150 (v := 85042373962821793776715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 71 (v := 86222965583539205080139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 41 (v := 89764740445691438990411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 151 (v := 103931839894300374631499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 125 (v := 105112431515017785934923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 90 (v := 108654206377170019845195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 67 (v := 113376572860039665058891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 182 (v := 118098939342909310272587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 128 (v := 122821305825778955486283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 53 (v := 127543672308648600699979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 79 (v := 141710771757257536341067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 107 (v := 146433138240127181554763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 183 (v := 151155504722996826768459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 41 (v := 153516687964431649375307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 150 (v := 160600237688736117195851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 126 (v := 162961420930170939802699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 160 (v := 179489703620214698050635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 48 (v := 181850886861649520657483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 79 (v := 188934436585953988478027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 6 (v := 191295619827388811084875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 88 (v := 198379169551693278905419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 97 (v := 200740352793128101512267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 177 (v := 217268635483171859760203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 47 (v := 219629818724606682367051) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(2, 3), (4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (736, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)])]
theorem walked : RowMask.check 39777271168179930187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39777271168179930187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39777271168179930187 keys moves eq walked)
end FjordLeaf2x37
