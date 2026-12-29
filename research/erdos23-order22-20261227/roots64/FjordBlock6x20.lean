import Batch002
import Batch012
import Batch014
import Batch018
import Batch020
import Batch025
import Batch026
import Batch028
import Batch030
import Batch036
import Batch037
import Batch039
import Batch041
import Batch044
import Batch045
import Batch048
import Batch055
import Batch058
import Batch061
import Batch064
import Batch066
import Batch068
import Batch070
import Batch095
import Batch100
import Batch102
import Batch104
import Batch106
import Batch107
import Batch108
import Batch109
import Batch111
import Batch119
import Batch122
import Batch125
import Batch127
import Batch131
import Batch133
import Batch135
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch164
import Batch171
import Batch178
import Batch183
import Batch187
import Batch193
import Batch206
import Batch209
import Batch212
import Batch216
import Batch218
import Batch220
import Batch221
import Batch223
import Batch226
import Batch228
import Batch231
import Batch239
import Batch240
import Batch241
import Batch255
import Batch258
import Batch276
import Batch278
import Batch282
import Batch287
import Batch294
import Batch300
import Batch303
import Batch308
import Batch314
import Batch320
import Batch321
import Batch323
import Batch325
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x19
def keys : List Nat := [3604640436116816971, 593900450794822468683, 1184196261153528120395, 1774492071512233772107, 2364787881870939423819, 2955083692229645075531, 3545379502588350727243, 4135675312947056378955, 4725971123305762030667, 5316266933664467682379, 5906562744023173334091, 6496858554381878985803, 7087154364740584637515, 7677450175099290289227, 8267745985457995940939, 9448337606175407244363, 10628929226892818547787, 11809520847610229851211, 12990112468327641154635, 14170704089045052458059, 15351295709762463761483, 16531887330479875064907, 17712478951197286368331, 28337803537653988099147, 29518395158371399402571, 30698986779088810705995, 31879578399806222009419, 33060170020523633312843, 34240761641241044616267, 35421353261958455919691, 36601944882675867223115, 37782536503393278526539, 38372832313751984178251, 40143719744828101133387, 40734015555186806785099, 42504902986262923740235, 43095198796621629391947, 44866086227697746347083, 45456382038056451998795, 47227269469132568953931, 49588452710567391560779, 51949635952002214167627, 54310819193437036774475, 66116735400611149808715, 68477918642045972415563, 70839101883480795022411, 73200285124915617629259, 75561468366350440236107, 76151764176709145887819, 80283834849220085449803, 80874130659578791101515, 85006201332089730663499, 89728567814959375877195, 103895667263568311518283, 108618033746437956731979, 113340400229307601945675, 113930696039666307597387, 118062766712177247159371, 118653062522535952811083, 122785133195046892373067, 127507499677916537586763, 141674599126525473227851, 146396965609395118441547, 151119332092264763655243, 151709627902623469306955, 152299923712982174958667, 152890219523340880610379, 160564065058004054082635, 161744656678721465386059, 179453530989482634937419, 180634122610200046240843, 188898263955221925364811, 189488559765580631016523, 198342996920961215792203, 217232462852439796646987, 226677195818179087074379, 227267491628537792726091, 236121928783918377501771, 255011394715396958356555, 264456127681136248783947, 265046423491494954435659, 273900860646875539211339, 292790326578354120066123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 115 (v := 3604640436116816971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 50 (v := 593900450794822468683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 99 (v := 1184196261153528120395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 43 (v := 1774492071512233772107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 34 (v := 2364787881870939423819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 118 (v := 2955083692229645075531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 144 (v := 3545379502588350727243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 137 (v := 4135675312947056378955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 148 (v := 4725971123305762030667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 91 (v := 5316266933664467682379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 129 (v := 5906562744023173334091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 150 (v := 6496858554381878985803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 48 (v := 7087154364740584637515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 124 (v := 7677450175099290289227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 56 (v := 8267745985457995940939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 65 (v := 9448337606175407244363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 25 (v := 10628929226892818547787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 35 (v := 11809520847610229851211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 181 (v := 12990112468327641154635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 6 (v := 14170704089045052458059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 179 (v := 15351295709762463761483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 85 (v := 16531887330479875064907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 31 (v := 17712478951197286368331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 91 (v := 28337803537653988099147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 68 (v := 29518395158371399402571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 63 (v := 30698986779088810705995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 132 (v := 31879578399806222009419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 5 (v := 33060170020523633312843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 147 (v := 34240761641241044616267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 145 (v := 35421353261958455919691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 133 (v := 36601944882675867223115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 133 (v := 37782536503393278526539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 17 (v := 38372832313751984178251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 22 (v := 40143719744828101133387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 59 (v := 40734015555186806785099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 87 (v := 42504902986262923740235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 130 (v := 43095198796621629391947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 54 (v := 44866086227697746347083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 25 (v := 45456382038056451998795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 168 (v := 47227269469132568953931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 91 (v := 49588452710567391560779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 44 (v := 51949635952002214167627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 28 (v := 54310819193437036774475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 77 (v := 66116735400611149808715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 184 (v := 68477918642045972415563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 69 (v := 70839101883480795022411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 139 (v := 73200285124915617629259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 1 (v := 75561468366350440236107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 54 (v := 76151764176709145887819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 159 (v := 80283834849220085449803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 32 (v := 80874130659578791101515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 84 (v := 85006201332089730663499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 37 (v := 89728567814959375877195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 34 (v := 103895667263568311518283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 129 (v := 108618033746437956731979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 8 (v := 113340400229307601945675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 77 (v := 113930696039666307597387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 46 (v := 118062766712177247159371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 71 (v := 118653062522535952811083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 48 (v := 122785133195046892373067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 142 (v := 127507499677916537586763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 131 (v := 141674599126525473227851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 12 (v := 146396965609395118441547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 41 (v := 151119332092264763655243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 167 (v := 151709627902623469306955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 90 (v := 152299923712982174958667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 106 (v := 152890219523340880610379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 25 (v := 160564065058004054082635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 136 (v := 161744656678721465386059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 115 (v := 179453530989482634937419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 54 (v := 180634122610200046240843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 126 (v := 188898263955221925364811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 79 (v := 189488559765580631016523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 65 (v := 198342996920961215792203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 131 (v := 217232462852439796646987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 105 (v := 226677195818179087074379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 97 (v := 227267491628537792726091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 87 (v := 236121928783918377501771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 191 (v := 255011394715396958356555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 21 (v := 264456127681136248783947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 4 (v := 265046423491494954435659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 137 (v := 273900860646875539211339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 36 (v := 292790326578354120066123) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1036, [(11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1100, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3604640436116816971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3604640436116816971) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3604640436116816971 keys moves eq walked)
end FjordLeaf6x19
namespace FjordLeaf6x20
def keys : List Nat := [3748755624192672843, 594044565982898324555, 1184340376341603976267, 2364931997059015279691, 2955227807417720931403, 3545523617776426583115, 4726115238493837886539, 5316411048852543538251, 5906706859211249189963, 7087298479928660493387, 7677594290287366145099, 8267890100646071796811, 9448481721363483100235, 10629073342080894403659, 11809664962798305707083, 12990256583515717010507, 14170848204233128313931, 15351439824950539617355, 16532031445667950920779, 17712623066385362224203, 28337947652842063955019, 29518539273559475258443, 30699130894276886561867, 31879722514994297865291, 33060314135711709168715, 34240905756429120472139, 35421497377146531775563, 36602088997863943078987, 37782680618581354382411, 38372976428940060034123, 40143863860016176989259, 40734159670374882640971, 42505047101450999596107, 43095342911809705247819, 44866230342885822202955, 47227413584320644809803, 49588596825755467416651, 51949780067190290023499, 54310963308625112630347, 66116879515799225664587, 68478062757234048271435, 70839245998668870878283, 73200429240103693485131, 75561612481538516091979, 76151908291897221743691, 80283978964408161305675, 80874274774766866957387, 85006345447277806519371, 89728711930147451733067, 103895811378756387374155, 108618177861626032587851, 113340544344495677801547, 113930840154854383453259, 118062910827365323015243, 118653206637724028666955, 122785277310234968228939, 127507643793104613442635, 141674743241713549083723, 146397109724583194297419, 151119476207452839511115, 152300067828170250814539, 160564209173192129938507, 161744800793909541241931, 179453675104670710793291, 180634266725388122096715, 188898408070410001220683, 198343141036149291648075, 217232606967627872502859, 226677339933367162930251, 236122072899106453357643, 255011538830585034212427, 264456271796324324639819, 273901004762063615067211, 292790470693542195921995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 119 (v := 3748755624192672843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 54 (v := 594044565982898324555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 102 (v := 1184340376341603976267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 38 (v := 2364931997059015279691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 122 (v := 2955227807417720931403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 147 (v := 3545523617776426583115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 150 (v := 4726115238493837886539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 93 (v := 5316411048852543538251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 131 (v := 5906706859211249189963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 52 (v := 7087298479928660493387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 128 (v := 7677594290287366145099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 59 (v := 8267890100646071796811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 69 (v := 9448481721363483100235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 27 (v := 10629073342080894403659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 39 (v := 11809664962798305707083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 183 (v := 12990256583515717010507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 8 (v := 14170848204233128313931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 180 (v := 15351439824950539617355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 89 (v := 16532031445667950920779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 32 (v := 17712623066385362224203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 95 (v := 28337947652842063955019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 70 (v := 29518539273559475258443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 66 (v := 30699130894276886561867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 134 (v := 31879722514994297865291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 7 (v := 33060314135711709168715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 148 (v := 34240905756429120472139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 148 (v := 35421497377146531775563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 134 (v := 36602088997863943078987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 135 (v := 37782680618581354382411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 19 (v := 38372976428940060034123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 24 (v := 40143863860016176989259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 61 (v := 40734159670374882640971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 88 (v := 42505047101450999596107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 131 (v := 43095342911809705247819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 56 (v := 44866230342885822202955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 170 (v := 47227413584320644809803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 93 (v := 49588596825755467416651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 45 (v := 51949780067190290023499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 30 (v := 54310963308625112630347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 81 (v := 66116879515799225664587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 187 (v := 68478062757234048271435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 71 (v := 70839245998668870878283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 141 (v := 73200429240103693485131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 3 (v := 75561612481538516091979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 55 (v := 76151908291897221743691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 161 (v := 80283978964408161305675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 33 (v := 80874274774766866957387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 86 (v := 85006345447277806519371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 39 (v := 89728711930147451733067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 36 (v := 103895811378756387374155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 131 (v := 108618177861626032587851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 10 (v := 113340544344495677801547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 79 (v := 113930840154854383453259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 47 (v := 118062910827365323015243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 72 (v := 118653206637724028666955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 50 (v := 122785277310234968228939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 143 (v := 127507643793104613442635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 135 (v := 141674743241713549083723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 14 (v := 146397109724583194297419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 45 (v := 151119476207452839511115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 93 (v := 152300067828170250814539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 29 (v := 160564209173192129938507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 138 (v := 161744800793909541241931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 119 (v := 179453675104670710793291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 56 (v := 180634266725388122096715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 128 (v := 188898408070410001220683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 67 (v := 198343141036149291648075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 135 (v := 217232606967627872502859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 107 (v := 226677339933367162930251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 89 (v := 236122072899106453357643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 1 (v := 255011538830585034212427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 23 (v := 264456271796324324639819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 139 (v := 273901004762063615067211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 39 (v := 292790470693542195921995) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3748755624192672843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3748755624192672843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3748755624192672843 keys moves eq walked)
end FjordLeaf6x20
