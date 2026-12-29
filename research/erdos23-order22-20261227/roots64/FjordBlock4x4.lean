import Batch000
import Batch001
import Batch011
import Batch013
import Batch018
import Batch025
import Batch026
import Batch029
import Batch036
import Batch040
import Batch044
import Batch046
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch067
import Batch070
import Batch071
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch110
import Batch118
import Batch121
import Batch125
import Batch126
import Batch132
import Batch135
import Batch141
import Batch144
import Batch162
import Batch171
import Batch177
import Batch183
import Batch186
import Batch190
import Batch195
import Batch199
import Batch202
import Batch204
import Batch205
import Batch208
import Batch211
import Batch216
import Batch217
import Batch220
import Batch223
import Batch229
import Batch242
import Batch246
import Batch251
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch270
import Batch272
import Batch274
import Batch275
import Batch278
import Batch279
import Batch281
import Batch288
import Batch289
import Batch292
import Batch293
import Batch296
import Batch302
import Batch310
import Batch313
import Batch316
import Batch319
import Batch320
import Batch322
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x3
def keys : List Nat := [865976735123309643, 591161787093828961355, 1181457597452534613067, 1771753407811240264779, 2362049218169945916491, 2952345028528651568203, 3542640838887357219915, 4723232459604768523339, 5903824080322179826763, 7084415701039591130187, 8265007321757002433611, 9445598942474413737035, 10035894752833119388747, 10626190563191825040459, 11806782183909236343883, 12397077994267941995595, 12987373804626647647307, 14167965425344058950731, 15348557046061470254155, 16529148666778881557579, 18890331908213704164427, 20070923528931115467851, 21251515149648526771275, 22432106770365938074699, 23612698391083349378123, 24793290011800760681547, 25973881632518171984971, 27154473253235583288395, 28335064873952994591819, 29515656494670405895243, 30696248115387817198667, 31876839736105228502091, 33057431356822639805515, 34238022977540051108939, 35418614598257462412363, 37779797839692285019211, 38370093650050990670923, 40140981081127107626059, 40731276891485813277771, 42502164322561930232907, 44863347563996752839755, 47224530805431575446603, 47814826615790281098315, 49585714046866398053451, 50176009857225103705163, 75558729702649446728779, 76149025513008152380491, 76739321323366858032203, 80281096185519091942475, 81461687806236503245899, 85003462668388737156171, 85593758478747442807883, 86184054289106148459595, 94448195634128027583563, 95628787254845438886987, 99170562116997672797259, 100351153737715084100683, 103892928599867318010955, 105073520220584729314379, 113337661565606608438347, 113927957375965314090059, 118060028048476253652043, 122782394531345898865739, 123372690341704604517451, 151116593428563770147915, 153477776669998592754763, 155838959911433415361611, 158200143152868237968459, 160561326394303060575307, 162922509635737883182155, 165283692877172705789003, 167644876118607528395851, 170006059360042351002699, 172367242601477173609547, 174728425842911996216395, 177089609084346818823243, 179450792325781641430091, 181811975567216464036939, 184173158808651286643787, 188895525291520931857483, 191256708532955754464331, 193617891774390577071179, 195979075015825399678027, 198340258257260222284875, 200701441498695044891723, 226674457154478093567051, 231396823637347738780747, 236119190120217383994443, 245563923085956674421835, 250286289568826319635531, 255008656051695964849227, 264453389017435255276619, 269175755500304900490315, 273898121983174545704011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 169 (v := 865976735123309643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 180 (v := 591161787093828961355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 127 (v := 1181457597452534613067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 17 (v := 1771753407811240264779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 166 (v := 2362049218169945916491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 78 (v := 2952345028528651568203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 32 (v := 3542640838887357219915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 51 (v := 4723232459604768523339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 177 (v := 5903824080322179826763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 53 (v := 7084415701039591130187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 190 (v := 8265007321757002433611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 168 (v := 9445598942474413737035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 35 (v := 10035894752833119388747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 122 (v := 10626190563191825040459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 51 (v := 11806782183909236343883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 104 (v := 12397077994267941995595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 137 (v := 12987373804626647647307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 50 (v := 14167965425344058950731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 123 (v := 15348557046061470254155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 186 (v := 16529148666778881557579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 178 (v := 18890331908213704164427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 177 (v := 20070923528931115467851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 105 (v := 21251515149648526771275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 81 (v := 22432106770365938074699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 115 (v := 23612698391083349378123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 98 (v := 24793290011800760681547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 171 (v := 25973881632518171984971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 101 (v := 27154473253235583288395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 48 (v := 28335064873952994591819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 0 (v := 29515656494670405895243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 130 (v := 30696248115387817198667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 95 (v := 31876839736105228502091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 92 (v := 33057431356822639805515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 105 (v := 34238022977540051108939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 77 (v := 35418614598257462412363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 63 (v := 37779797839692285019211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 156 (v := 38370093650050990670923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 91 (v := 40140981081127107626059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 40 (v := 40731276891485813277771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 87 (v := 42502164322561930232907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 161 (v := 44863347563996752839755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 163 (v := 47224530805431575446603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 12 (v := 47814826615790281098315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 181 (v := 49585714046866398053451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 76 (v := 50176009857225103705163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 118 (v := 75558729702649446728779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 36 (v := 76149025513008152380491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 140 (v := 76739321323366858032203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 151 (v := 80281096185519091942475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 72 (v := 81461687806236503245899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 148 (v := 85003462668388737156171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 92 (v := 85593758478747442807883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 129 (v := 86184054289106148459595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 68 (v := 94448195634128027583563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 156 (v := 95628787254845438886987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 61 (v := 99170562116997672797259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 108 (v := 100351153737715084100683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 126 (v := 103892928599867318010955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 53 (v := 105073520220584729314379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 28 (v := 113337661565606608438347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 57 (v := 113927957375965314090059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 130 (v := 118060028048476253652043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 159 (v := 122782394531345898865739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 27 (v := 123372690341704604517451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 105 (v := 151116593428563770147915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 22 (v := 153477776669998592754763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 25 (v := 155838959911433415361611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 67 (v := 158200143152868237968459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 137 (v := 160561326394303060575307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 95 (v := 162922509635737883182155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 99 (v := 165283692877172705789003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 105 (v := 167644876118607528395851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 108 (v := 170006059360042351002699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 120 (v := 172367242601477173609547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 39 (v := 174728425842911996216395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 99 (v := 177089609084346818823243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 79 (v := 179450792325781641430091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 142 (v := 181811975567216464036939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 143 (v := 184173158808651286643787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 66 (v := 188895525291520931857483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 14 (v := 191256708532955754464331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 150 (v := 193617891774390577071179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 89 (v := 195979075015825399678027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 67 (v := 198340258257260222284875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 5 (v := 200701441498695044891723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 33 (v := 226674457154478093567051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 78 (v := 231396823637347738780747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 151 (v := 236119190120217383994443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 164 (v := 245563923085956674421835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 88 (v := 250286289568826319635531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 91 (v := 255008656051695964849227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 49 (v := 264453389017435255276619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 64 (v := 269175755500304900490315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 57 (v := 273898121983174545704011) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (152, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 11), (9, 12), (10, 11), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3520, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 865976735123309643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 865976735123309643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 865976735123309643 keys moves eq walked)
end FjordLeaf4x3
namespace FjordLeaf4x4
def keys : List Nat := [1154207111275021387, 2362337448546097628235, 4723520689980920235083, 9445887172850565448779, 14168253655720210662475, 18890620138589855876171, 23612986621459501089867, 28335353104329146303563, 33057719587198791517259, 37780086070068436730955, 42502452552938081944651, 47224819035807727158347, 75559017933025598440523, 80281384415895243654219, 85003750898764888867915, 94448483864504179295307, 99170850347373824509003, 103893216830243469722699, 113337949795982760150091, 118060316278852405363787, 122782682761722050577483, 151116881658939921859659, 155839248141809567073355, 160561614624679212287051, 165283981107548857500747, 170006347590418502714443, 174728714073288147928139, 179451080556157793141835, 184173447039027438355531, 188895813521897083569227, 193618180004766728782923, 198340546487636373996619, 226674745384854245278795, 231397111867723890492491, 236119478350593535706187, 245564211316332826133579, 250286577799202471347275, 255008944282072116560971, 264453677247811406988363, 269176043730681052202059, 273898410213550697415755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 1 (v := 1154207111275021387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 190 (v := 2362337448546097628235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 72 (v := 4723520689980920235083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 188 (v := 9445887172850565448779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 67 (v := 14168253655720210662475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 0 (v := 18890620138589855876171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 125 (v := 23612986621459501089867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 67 (v := 28335353104329146303563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 108 (v := 33057719587198791517259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 80 (v := 37780086070068436730955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 101 (v := 42502452552938081944651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 179 (v := 47224819035807727158347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 138 (v := 75559017933025598440523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 168 (v := 80281384415895243654219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 163 (v := 85003750898764888867915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 78 (v := 94448483864504179295307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 68 (v := 99170850347373824509003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 138 (v := 103893216830243469722699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 38 (v := 113337949795982760150091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 138 (v := 118060316278852405363787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 167 (v := 122782682761722050577483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 128 (v := 151116881658939921859659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 46 (v := 155839248141809567073355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 156 (v := 160561614624679212287051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 116 (v := 165283981107548857500747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 122 (v := 170006347590418502714443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 49 (v := 174728714073288147928139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 97 (v := 179451080556157793141835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 157 (v := 184173447039027438355531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 83 (v := 188895813521897083569227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 164 (v := 193618180004766728782923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 83 (v := 198340546487636373996619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 52 (v := 226674745384854245278795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 93 (v := 231397111867723890492491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 166 (v := 236119478350593535706187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 171 (v := 245564211316332826133579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 93 (v := 250286577799202471347275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 103 (v := 255008944282072116560971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 59 (v := 264453677247811406988363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 72 (v := 269176043730681052202059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 65 (v := 273898410213550697415755) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3520, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 1154207111275021387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1154207111275021387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1154207111275021387 keys moves eq walked)
end FjordLeaf4x4
