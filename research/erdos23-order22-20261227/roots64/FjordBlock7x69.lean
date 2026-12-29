import Batch010
import Batch011
import Batch017
import Batch018
import Batch024
import Batch025
import Batch035
import Batch036
import Batch039
import Batch044
import Batch053
import Batch054
import Batch061
import Batch066
import Batch069
import Batch077
import Batch078
import Batch081
import Batch090
import Batch091
import Batch099
import Batch107
import Batch118
import Batch121
import Batch131
import Batch132
import Batch140
import Batch146
import Batch150
import Batch151
import Batch154
import Batch158
import Batch161
import Batch170
import Batch171
import Batch174
import Batch176
import Batch182
import Batch183
import Batch184
import Batch186
import Batch190
import Batch192
import Batch194
import Batch195
import Batch199
import Batch200
import Batch204
import Batch205
import Batch208
import Batch210
import Batch215
import Batch216
import Batch220
import Batch222
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch238
import Batch239
import Batch244
import Batch249
import Batch252
import Batch258
import Batch260
import Batch262
import Batch263
import Batch287
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x65
def keys : List Nat := [48999518411115496523, 1229591139128526799947, 2410182759845938103371, 4771366001280760710219, 5951957621998172013643, 7132549242715583317067, 9493732484150405923915, 11854915725585228530763, 14216098967020051137611, 16577282208454873744459, 18938465449889696351307, 20119057070607107654731, 23660831932759341565003, 24841423553476752868427, 28383198415628986778699, 33105564898498631992395, 37827931381368277206091, 39008523002085688509515, 42550297864237922419787, 43730889484955333723211, 47272664347107567633483, 51995030829977212847179, 56717397312846858060875, 57897988933564269364299, 61439763795716503274571, 66162130278586148488267, 70884496761455793701963, 75606863244325438915659, 76787454865042850219083, 77968046485760261522507, 80329229727195084129355, 81509821347912495432779, 82690412968629906736203, 85051596210064729343051, 87412779451499551949899, 89773962692934374556747, 92135145934369197163595, 94496329175804019770443, 95676920796521431073867, 99218695658673664984139, 100399287279391076287563, 103941062141543310197835, 108663428624412955411531, 113385795107282600625227, 114566386728000011928651, 118108161590152245838923, 119288753210869657142347, 122830528073021891052619, 127552894555891536266315, 132275261038761181480011, 133455852659478592783435, 136997627521630826693707, 141719994004500471907403, 146442360487370117121099, 151164726970239762334795, 153525910211674584941643, 160609459935979052762187, 162970643177413875369035, 188943658833196924044363, 198388391798936214471755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 135 (v := 48999518411115496523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 155 (v := 1229591139128526799947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 183 (v := 2410182759845938103371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 145 (v := 4771366001280760710219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 106 (v := 5951957621998172013643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 49 (v := 7132549242715583317067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 105 (v := 9493732484150405923915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 58 (v := 11854915725585228530763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 61 (v := 14216098967020051137611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 144 (v := 16577282208454873744459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 167 (v := 18938465449889696351307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 13 (v := 20119057070607107654731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 26 (v := 23660831932759341565003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 109 (v := 24841423553476752868427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 70 (v := 28383198415628986778699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 70 (v := 33105564898498631992395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 31 (v := 37827931381368277206091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 25 (v := 39008523002085688509515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 55 (v := 42550297864237922419787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 111 (v := 43730889484955333723211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 122 (v := 47272664347107567633483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 91 (v := 51995030829977212847179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 125 (v := 56717397312846858060875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 121 (v := 57897988933564269364299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 98 (v := 61439763795716503274571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 26 (v := 66162130278586148488267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 50 (v := 70884496761455793701963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 108 (v := 75606863244325438915659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 39 (v := 76787454865042850219083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 140 (v := 77968046485760261522507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 166 (v := 80329229727195084129355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 141 (v := 81509821347912495432779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 43 (v := 82690412968629906736203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 28 (v := 85051596210064729343051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 90 (v := 87412779451499551949899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 58 (v := 89773962692934374556747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 15 (v := 92135145934369197163595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 86 (v := 94496329175804019770443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 154 (v := 95676920796521431073867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 80 (v := 99218695658673664984139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 9 (v := 100399287279391076287563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 0 (v := 103941062141543310197835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 100 (v := 108663428624412955411531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 171 (v := 113385795107282600625227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 159 (v := 114566386728000011928651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 31 (v := 118108161590152245838923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 94 (v := 119288753210869657142347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 169 (v := 122830528073021891052619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 62 (v := 127552894555891536266315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 38 (v := 132275261038761181480011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 91 (v := 133455852659478592783435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 9 (v := 136997627521630826693707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 92 (v := 141719994004500471907403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 117 (v := 146442360487370117121099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 169 (v := 151164726970239762334795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 97 (v := 153525910211674584941643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 28 (v := 160609459935979052762187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 153 (v := 162970643177413875369035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 25 (v := 188943658833196924044363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 127 (v := 198388391798936214471755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (848, [(11, 12)]), (1072, [(11, 12)]), (1136, [(11, 12)]), (1872, [(11, 12)])]
theorem walked : RowMask.check 48999518411115496523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48999518411115496523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48999518411115496523 keys moves eq walked)
end FjordLeaf7x65
namespace FjordLeaf7x66
def keys : List Nat := [50728900668025766987, 9495461866407316194379, 18940194832146606621771, 37829660763625187476555, 47274393729364477903947, 56719126695103768331339, 75608592626582349186123, 94498058558060930040907, 113387524489539510895691, 132276990421018091750475, 151166456352496672605259, 188945388215453834314827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 153 (v := 50728900668025766987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 119 (v := 9495461866407316194379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 179 (v := 18940194832146606621771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 45 (v := 37829660763625187476555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 131 (v := 47274393729364477903947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 129 (v := 56719126695103768331339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 120 (v := 75608592626582349186123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 95 (v := 94498058558060930040907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 182 (v := 113387524489539510895691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 41 (v := 132276990421018091750475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 184 (v := 151166456352496672605259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 37 (v := 188945388215453834314827) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(11, 12)]), (1152, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1664, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 50728900668025766987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50728900668025766987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50728900668025766987 keys moves eq walked)
end FjordLeaf7x66
namespace FjordLeaf7x67
def keys : List Nat := [53034743677239460939, 4775401226546884674635, 9497767709416529888331, 14220134192286175102027, 18942500675155820315723, 23664867158025465529419, 37831966606634401170507, 42554333089504046384203, 47276699572373691597899, 51999066055243336811595, 56721432538112982025291, 61443799020982627238987, 75610898469591562880075, 80333264952461208093771, 94500364401070143734859, 99222730883939788948555, 113389830332548724589643, 118112196815418369803339, 132279296264027305444427, 137001662746896950658123, 151168762195505886299211, 188947694058463048008779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 175 (v := 53034743677239460939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 160 (v := 4775401226546884674635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 136 (v := 9497767709416529888331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 69 (v := 14220134192286175102027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 187 (v := 18942500675155820315723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 30 (v := 23664867158025465529419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 65 (v := 37831966606634401170507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 67 (v := 42554333089504046384203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 148 (v := 47276699572373691597899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 96 (v := 51999066055243336811595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 131 (v := 56721432538112982025291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 100 (v := 61443799020982627238987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 142 (v := 75610898469591562880075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 177 (v := 80333264952461208093771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 103 (v := 94500364401070143734859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 82 (v := 99222730883939788948555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 4 (v := 113389830332548724589643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 38 (v := 118112196815418369803339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 42 (v := 132279296264027305444427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 10 (v := 137001662746896950658123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 14 (v := 151168762195505886299211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 57 (v := 188947694058463048008779) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(11, 12)]), (1152, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1216, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1664, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1728, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1920, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 53034743677239460939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 53034743677239460939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 53034743677239460939 keys moves eq walked)
end FjordLeaf7x67
namespace FjordLeaf7x68
def keys : List Nat := [64563958723307930699, 18954029890201888785483, 56732961753159050495051, 75622427684637631349835, 94511893616116212204619, 132290825479073373914187, 151180291410551954768971]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 101 (v := 64563958723307930699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 55 (v := 18954029890201888785483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 147 (v := 56732961753159050495051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 20 (v := 75622427684637631349835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 132 (v := 94511893616116212204619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 51 (v := 132290825479073373914187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 123 (v := 151180291410551954768971) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(512, [(8, 9)]), (1536, [(8, 9)])]
theorem walked : RowMask.check 64563958723307930699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 64563958723307930699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 64563958723307930699 keys moves eq walked)
end FjordLeaf7x68
namespace FjordLeaf7x69
def keys : List Nat := [65140419475611354187, 1245732040193022657611, 2426323660910433961035, 4787506902345256567883, 7148690143780079174731, 9509873385214901781579, 11871056626649724388427, 14232239868084546995275, 16593423109519369602123, 18954606350954192208971, 20135197971671603512395, 23676972833823837422667, 28399339316693482636363, 33121705799563127850059, 56733538213911353918539, 57914129834628765221963, 61455904696780999132235, 66178271179650644345931, 70900637662520289559627, 75623004145389934773323, 76803595766107346076747, 77984187386824757380171, 80345370628259579987019, 82706553869694402593867, 85067737111129225200715, 87428920352564047807563, 89790103593998870414411, 92151286835433693021259, 94512470076868515628107, 95693061697585926931531, 99234836559738160841803, 103957203042607806055499, 108679569525477451269195, 132291401939825677337675, 133471993560543088641099, 137013768422695322551371, 141736134905564967765067, 146458501388434612978763, 151180867871304258192459, 153542051112739080799307, 155903234354173903406155, 158264417595608726013003, 160625600837043548619851, 162986784078478371226699, 165347967319913193833547, 167709150561348016440395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 104 (v := 65140419475611354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 2 (v := 1245732040193022657611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 45 (v := 2426323660910433961035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 23 (v := 4787506902345256567883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 79 (v := 7148690143780079174731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 11 (v := 9509873385214901781579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 95 (v := 11871056626649724388427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 89 (v := 14232239868084546995275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 155 (v := 16593423109519369602123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 58 (v := 18954606350954192208971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 32 (v := 20135197971671603512395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 49 (v := 23676972833823837422667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 141 (v := 28399339316693482636363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 84 (v := 33121705799563127850059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 149 (v := 56733538213911353918539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 123 (v := 57914129834628765221963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 106 (v := 61455904696780999132235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 51 (v := 66178271179650644345931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 57 (v := 70900637662520289559627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 22 (v := 75623004145389934773323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 66 (v := 76803595766107346076747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 165 (v := 77984187386824757380171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 15 (v := 80345370628259579987019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 51 (v := 82706553869694402593867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 84 (v := 85067737111129225200715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 101 (v := 87428920352564047807563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 72 (v := 89790103593998870414411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 18 (v := 92151286835433693021259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 134 (v := 94512470076868515628107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 165 (v := 95693061697585926931531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 91 (v := 99234836559738160841803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 40 (v := 103957203042607806055499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 111 (v := 108679569525477451269195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 53 (v := 132291401939825677337675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 92 (v := 133471993560543088641099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 15 (v := 137013768422695322551371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 111 (v := 141736134905564967765067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 122 (v := 146458501388434612978763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 126 (v := 151180867871304258192459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 127 (v := 153542051112739080799307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 152 (v := 155903234354173903406155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 120 (v := 158264417595608726013003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 74 (v := 160625600837043548619851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 165 (v := 162986784078478371226699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 182 (v := 165347967319913193833547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 186 (v := 167709150561348016440395) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (848, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1360, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(11, 12)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1872, [(11, 12)])]
theorem walked : RowMask.check 65140419475611354187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 65140419475611354187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 65140419475611354187 keys moves eq walked)
end FjordLeaf7x69
