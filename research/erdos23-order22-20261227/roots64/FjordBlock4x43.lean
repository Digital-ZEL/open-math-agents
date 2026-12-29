import Batch007
import Batch012
import Batch016
import Batch023
import Batch028
import Batch033
import Batch039
import Batch043
import Batch046
import Batch051
import Batch054
import Batch056
import Batch060
import Batch062
import Batch065
import Batch075
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch097
import Batch101
import Batch103
import Batch105
import Batch106
import Batch115
import Batch116
import Batch119
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch167
import Batch168
import Batch171
import Batch173
import Batch181
import Batch184
import Batch188
import Batch189
import Batch190
import Batch191
import Batch197
import Batch198
import Batch200
import Batch203
import Batch204
import Batch207
import Batch208
import Batch214
import Batch216
import Batch219
import Batch222
import Batch235
import Batch236
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch256
import Batch267
import Batch268
import Batch270
import Batch271
import Batch273
import Batch274
import Batch277
import Batch307
import Batch309
import Batch312
import Batch313
import Batch315
import Batch318
import Batch319
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x40
def keys : List Nat := [20753872689591419979, 4743120355559236633675, 9465486838428881847371, 18910219804168172274763, 28354952769907462702155, 37799685735646753129547, 47244418701386043556939, 75578617598603914839115, 80300984081473560052811, 85023350564343205266507, 94468083530082495693899, 103912816495821786121291, 113357549461561076548683, 122802282427300366976075, 151136481324518238258251, 160581214290257528685643, 170025947255996819113035, 179470680221736109540427, 226694345050432561677387, 236139078016171852104779, 245583810981911142532171, 255028543947650432959563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 62 (v := 20753872689591419979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 114 (v := 4743120355559236633675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 57 (v := 9465486838428881847371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 64 (v := 18910219804168172274763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 112 (v := 28354952769907462702155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 139 (v := 37799685735646753129547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 26 (v := 47244418701386043556939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 171 (v := 75578617598603914839115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 38 (v := 80300984081473560052811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 152 (v := 85023350564343205266507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 175 (v := 94468083530082495693899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 12 (v := 103912816495821786121291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 92 (v := 113357549461561076548683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 51 (v := 122802282427300366976075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 128 (v := 151136481324518238258251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 138 (v := 160581214290257528685643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 119 (v := 170025947255996819113035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 28 (v := 179470680221736109540427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 47 (v := 226694345050432561677387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 18 (v := 236139078016171852104779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 89 (v := 245583810981911142532171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 47 (v := 255028543947650432959563) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 20753872689591419979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20753872689591419979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20753872689591419979 keys moves eq walked)
end FjordLeaf4x40
namespace FjordLeaf4x41
def keys : List Nat := [21906794194198266955, 2383090035629020873803, 4744273277063843480651, 7105456518498666087499, 9466639759933488694347, 11827823001368311301195, 18911372725672779121739, 21272555967107601728587, 28356105691412069549131, 30717288932846892155979, 37800838657151359976523, 40162021898586182583371, 47245571622890650403915, 49606754864325473010763, 75579770520108521686091, 85024503485847812113483, 94469236451587102540875, 103913969417326392968267, 113358702383065683395659, 122803435348804973823051, 151137634246022845105227, 160582367211762135532619, 170027100177501425960011, 179471833143240716387403, 226695497971937168524363, 236140230937676458951755, 245584963903415749379147, 255029696869155039806539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 119 (v := 21906794194198266955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 56 (v := 2383090035629020873803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 166 (v := 4744273277063843480651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 35 (v := 7105456518498666087499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 108 (v := 9466639759933488694347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 35 (v := 11827823001368311301195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 106 (v := 18911372725672779121739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 20 (v := 21272555967107601728587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 151 (v := 28356105691412069549131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 109 (v := 30717288932846892155979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 181 (v := 37800838657151359976523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 20 (v := 40162021898586182583371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 62 (v := 47245571622890650403915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 120 (v := 49606754864325473010763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 36 (v := 75579770520108521686091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 183 (v := 85024503485847812113483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 6 (v := 94469236451587102540875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 30 (v := 103913969417326392968267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 115 (v := 113358702383065683395659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 62 (v := 122803435348804973823051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 183 (v := 151137634246022845105227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 187 (v := 160582367211762135532619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 160 (v := 170027100177501425960011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 65 (v := 179471833143240716387403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 102 (v := 226695497971937168524363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 49 (v := 236140230937676458951755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 111 (v := 245584963903415749379147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 65 (v := 255029696869155039806539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 21906794194198266955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21906794194198266955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21906794194198266955 keys moves eq walked)
end FjordLeaf4x41
namespace FjordLeaf4x42
def keys : List Nat := [23059715698805113931, 9467792681438095541323, 18912525647177385968715, 37801991578655966823499, 47246724544395257250891, 75580923441613128533067, 85025656407352418960459, 94470389373091709387851, 113359855304570290242635, 151138787167527451952203, 170028253099006032806987, 226696650893441775371339, 245586116824920356226123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 153 (v := 23059715698805113931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 139 (v := 9467792681438095541323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 132 (v := 18912525647177385968715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 18 (v := 37801991578655966823499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 89 (v := 47246724544395257250891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 69 (v := 75580923441613128533067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 11 (v := 85025656407352418960459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 23 (v := 94470389373091709387851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 128 (v := 113359855304570290242635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 22 (v := 151138787167527451952203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 182 (v := 170028253099006032806987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 133 (v := 226696650893441775371339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 125 (v := 245586116824920356226123) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 23059715698805113931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23059715698805113931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23059715698805113931 keys moves eq walked)
end FjordLeaf4x42
namespace FjordLeaf4x43
def keys : List Nat := [23347946074956825675, 613643756433662477387, 1203939566792368129099, 2384531187509779432523, 3565122808227190735947, 4745714428944602039371, 5926306049662013342795, 7106897670379424646219, 8287489291096835949643, 9468080911814247253067, 10058376722172952904779, 10648672532531658556491, 11829264153249069859915, 13009855773966481163339, 14190447394683892466763, 18912813877553537680459, 20093405498270948983883, 21273997118988360287307, 22454588739705771590731, 23635180360423182894155, 24815771981140594197579, 25996363601858005501003, 27176955222575416804427, 28357546843292828107851, 29538138464010239411275, 30718730084727650714699, 31899321705445062018123, 33079913326162473321547, 37802279809032118535243, 38392575619390824186955, 40163463050466941142091, 42524646291901763748939, 44885829533336586355787, 47247012774771408962635, 49608196016206231569483, 75581211671989280244811, 76171507482347985896523, 76761803292706691548235, 80303578154858925458507, 81484169775576336761931, 85025944637728570672203, 85616240448087276323915, 86206536258445981975627, 94470677603467861099595, 95651269224185272403019, 99193044086337506313291, 100373635707054917616715, 103915410569207151526987, 105096002189924562830411, 113360143534946441954379, 113950439345305147606091, 118082510017816087168075, 122804876500685732381771, 151139075397903603663947, 152319667018621014967371, 153500258639338426270795, 154680850260055837574219, 155861441880773248877643, 157042033501490660181067, 158222625122208071484491, 159403216742925482787915, 170028541329382184518731, 171209132950099595822155, 172389724570817007125579, 173570316191534418429003, 174750907812251829732427, 175931499432969241035851, 177112091053686652339275, 226696939123817927083083, 227877530744535338386507, 231419305606687572296779, 232599897227404983600203, 245586405055296507937867, 246766996676013919241291, 250308771538166153151563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 182 (v := 23347946074956825675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 153 (v := 613643756433662477387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 157 (v := 1203939566792368129099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 86 (v := 2384531187509779432523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 28 (v := 3565122808227190735947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 188 (v := 4745714428944602039371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 2 (v := 5926306049662013342795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 61 (v := 7106897670379424646219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 21 (v := 8287489291096835949643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 158 (v := 9468080911814247253067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 78 (v := 10058376722172952904779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 61 (v := 10648672532531658556491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 61 (v := 11829264153249069859915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 127 (v := 13009855773966481163339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 102 (v := 14190447394683892466763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 161 (v := 18912813877553537680459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 100 (v := 20093405498270948983883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 38 (v := 21273997118988360287307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 19 (v := 22454588739705771590731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 20 (v := 23635180360423182894155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 66 (v := 24815771981140594197579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 18 (v := 25996363601858005501003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 149 (v := 27176955222575416804427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 176 (v := 28357546843292828107851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 6 (v := 29538138464010239411275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 128 (v := 30718730084727650714699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 15 (v := 31899321705445062018123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 166 (v := 33079913326162473321547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 39 (v := 37802279809032118535243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 107 (v := 38392575619390824186955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 45 (v := 40163463050466941142091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 23 (v := 42524646291901763748939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 103 (v := 44885829533336586355787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 101 (v := 47247012774771408962635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 143 (v := 49608196016206231569483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 95 (v := 75581211671989280244811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 85 (v := 76171507482347985896523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 114 (v := 76761803292706691548235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 108 (v := 80303578154858925458507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 82 (v := 81484169775576336761931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 24 (v := 85025944637728570672203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 106 (v := 85616240448087276323915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 52 (v := 86206536258445981975627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 42 (v := 94470677603467861099595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 95 (v := 95651269224185272403019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 155 (v := 99193044086337506313291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 175 (v := 100373635707054917616715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 44 (v := 103915410569207151526987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 114 (v := 105096002189924562830411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 141 (v := 113360143534946441954379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 95 (v := 113950439345305147606091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 114 (v := 118082510017816087168075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 68 (v := 122804876500685732381771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 51 (v := 151139075397903603663947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 44 (v := 152319667018621014967371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 148 (v := 153500258639338426270795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 78 (v := 154680850260055837574219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 149 (v := 155861441880773248877643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 140 (v := 157042033501490660181067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 32 (v := 158222625122208071484491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 25 (v := 159403216742925482787915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 19 (v := 170028541329382184518731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 40 (v := 171209132950099595822155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 59 (v := 172389724570817007125579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 162 (v := 173570316191534418429003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 82 (v := 174750907812251829732427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 46 (v := 175931499432969241035851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 152 (v := 177112091053686652339275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 158 (v := 226696939123817927083083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 10 (v := 227877530744535338386507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 88 (v := 231419305606687572296779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 4 (v := 232599897227404983600203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 141 (v := 245586405055296507937867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 14 (v := 246766996676013919241291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 9 (v := 250308771538166153151563) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(11, 12)]), (648, [(0, 9), (1, 11), (2, 12), (3, 12), (5, 8), (6, 7), (7, 12), (8, 9), (9, 11), (10, 11), (11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2416, [(0, 12), (1, 8), (2, 6), (3, 11), (6, 11), (7, 8), (8, 9), (9, 12), (10, 11), (11, 12)]), (3408, [(0, 12), (1, 8), (2, 6), (3, 11), (5, 10), (6, 11), (7, 8), (8, 9), (9, 12), (10, 11)])]
theorem walked : RowMask.check 23347946074956825675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23347946074956825675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23347946074956825675 keys moves eq walked)
end FjordLeaf4x43
