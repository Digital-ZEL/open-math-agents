import Batch000
import Batch011
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch036
import Batch044
import Batch046
import Batch054
import Batch061
import Batch063
import Batch066
import Batch069
import Batch070
import Batch078
import Batch085
import Batch086
import Batch090
import Batch093
import Batch094
import Batch099
import Batch104
import Batch105
import Batch107
import Batch109
import Batch110
import Batch126
import Batch135
import Batch162
import Batch171
import Batch176
import Batch177
import Batch183
import Batch186
import Batch190
import Batch192
import Batch210
import Batch211
import Batch217
import Batch220
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch250
import Batch252
import Batch253
import Batch258
import Batch260
import Batch261
import Batch263
import Batch264
import Batch269
import Batch271
import Batch272
import Batch273
import Batch274
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch289
import Batch293
import Batch301
import Batch302
import Batch308
import Batch309
import Batch310
import Batch312
import Batch313
import Batch315
import Batch322
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x0
def keys : List Nat := [9169105039328331, 151115736620933686166603]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 28 (v := 9169105039328331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 156 (v := 151115736620933686166603) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 9169105039328331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9169105039328331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9169105039328331 keys moves eq walked)
end EmberLeaf4x0
namespace EmberLeaf4x1
def keys : List Nat := [297399481191040075, 590593209839896691787, 1180889020198602343499, 3542072261633424950347, 4722663882350836253771, 5903255503068247557195, 8264438744503070164043, 9445030365220481467467, 10625621985937892770891, 12986805227372715377739, 14167396848090126681163, 15347988468807537984587, 17709171710242360591435, 18889763330959771894859, 20070354951677183198283, 22431538193112005805131, 23612129813829417108555, 24792721434546828411979, 27153904675981651018827, 28334496296699062322251, 29515087917416473625675, 31876271158851296232523, 33056862779568707535947, 34237454400286118839371, 36598637641720941446219, 37779229262438352749643, 42501595745307997963339, 47223962228177643177035, 75558161125395514459211, 76738752746112925762635, 79099935987547748369483, 80280527608265159672907, 81461119228982570976331, 83822302470417393583179, 85002894091134804886603, 86183485711852216190027, 88544668953287038796875, 113337092988352676168779, 118059459471222321382475, 122781825954091966596171, 151116024851309837878347, 152296616472027249181771, 154657799713462071788619, 155838391334179483092043, 157018982954896894395467, 159380166196331717002315, 160560757817049128305739, 161741349437766539609163, 164102532679201362216011, 165283124299918773519435, 166463715920636184822859, 168824899162071007429707, 170005490782788418733131, 171186082403505830036555, 173547265644940652643403, 174727857265658063946827, 175908448886375475250251, 178269632127810297857099, 179450223748527709160523, 180630815369245120463947, 182991998610679943070795, 188894956714266999587915, 193617323197136644801611, 198339689680006290015307, 226673888577224161297483, 227854480197941572600907, 230215663439376395207755, 231396255060093806511179, 232576846680811217814603, 234938029922246040421451, 236118621542963451724875, 237299213163680863028299, 239660396405115685635147, 264452820440181323007051, 269175186923050968220747, 273897553405920613434443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 85 (v := 297399481191040075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 160 (v := 590593209839896691787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 49 (v := 1180889020198602343499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 6 (v := 3542072261633424950347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 168 (v := 4722663882350836253771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 156 (v := 5903255503068247557195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 169 (v := 8264438744503070164043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 97 (v := 9445030365220481467467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 106 (v := 10625621985937892770891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 122 (v := 12986805227372715377739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 3 (v := 14167396848090126681163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 112 (v := 15347988468807537984587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 174 (v := 17709171710242360591435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 116 (v := 18889763330959771894859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 163 (v := 20070354951677183198283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 71 (v := 22431538193112005805131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 65 (v := 23612129813829417108555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 88 (v := 24792721434546828411979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 95 (v := 27153904675981651018827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 179 (v := 28334496296699062322251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 181 (v := 29515087917416473625675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 85 (v := 31876271158851296232523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 62 (v := 33056862779568707535947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 99 (v := 34237454400286118839371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 97 (v := 36598637641720941446219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 184 (v := 37779229262438352749643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 27 (v := 42501595745307997963339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 113 (v := 47223962228177643177035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 47 (v := 75558161125395514459211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 122 (v := 76738752746112925762635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 181 (v := 79099935987547748369483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 86 (v := 80280527608265159672907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 57 (v := 81461119228982570976331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 60 (v := 83822302470417393583179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 117 (v := 85002894091134804886603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 122 (v := 86183485711852216190027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 104 (v := 88544668953287038796875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 179 (v := 113337092988352676168779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 95 (v := 118059459471222321382475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 141 (v := 122781825954091966596171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 23 (v := 151116024851309837878347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 16 (v := 152296616472027249181771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 169 (v := 154657799713462071788619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 144 (v := 155838391334179483092043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 0 (v := 157018982954896894395467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 148 (v := 159380166196331717002315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 68 (v := 160560757817049128305739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 94 (v := 161741349437766539609163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 176 (v := 164102532679201362216011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 56 (v := 165283124299918773519435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 2 (v := 166463715920636184822859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 4 (v := 168824899162071007429707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 48 (v := 170005490782788418733131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 144 (v := 171186082403505830036555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 133 (v := 173547265644940652643403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 183 (v := 174727857265658063946827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 188 (v := 175908448886375475250251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 181 (v := 178269632127810297857099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 20 (v := 179450223748527709160523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 26 (v := 180630815369245120463947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 66 (v := 182991998610679943070795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 187 (v := 188894956714266999587915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 91 (v := 193617323197136644801611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 17 (v := 198339689680006290015307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 154 (v := 226673888577224161297483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 113 (v := 227854480197941572600907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 177 (v := 230215663439376395207755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 16 (v := 231396255060093806511179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 142 (v := 232576846680811217814603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 100 (v := 234938029922246040421451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 120 (v := 236118621542963451724875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 88 (v := 237299213163680863028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 161 (v := 239660396405115685635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 9 (v := 264452820440181323007051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 36 (v := 269175186923050968220747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 39 (v := 273897553405920613434443) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5)]), (136, [(11, 12)]), (152, [(11, 12)]), (160, [(4, 5)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5)]), (288, [(4, 5)]), (352, [(4, 5)]), (416, [(4, 5)]), (480, [(4, 5)]), (520, [(11, 12)]), (648, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1032, [(11, 12)]), (1048, [(11, 12)]), (1056, [(4, 5)]), (1064, [(11, 12)]), (1080, [(11, 12)]), (1120, [(4, 5)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1184, [(4, 5)]), (1192, [(11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5)]), (2144, [(4, 5)]), (2208, [(4, 5)]), (2272, [(4, 5)]), (2336, [(4, 5)]), (2400, [(4, 5)]), (2464, [(4, 5)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2512, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(4, 5)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3104, [(4, 5)]), (3168, [(4, 5)]), (3232, [(4, 5)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3296, [(4, 5)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 297399481191040075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 297399481191040075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 297399481191040075 keys moves eq walked)
end EmberLeaf4x1
namespace EmberLeaf4x2
def keys : List Nat := [585629857342751819, 1181177250574754055243, 2361768871292165358667, 4722952112726987965515, 9445318595596633179211, 14167685078466278392907, 18890051561335923606603, 23612418044205568820299, 28334784527075214033995, 33057151009944859247691, 37779517492814504461387, 42501883975684149675083, 47224250458553794888779, 75558449355771666170955, 80280815838641311384651, 85003182321510956598347, 113337381218728827880523, 118059747701598473094219, 122782114184468118307915, 151116313081685989590091, 153477496323120812196939, 155838679564555634803787, 160561046047425280017483, 165283412530294925231179, 170005779013164570444875, 174728145496034215658571, 179450511978903860872267, 184172878461773506085963, 188895244944643151299659, 193617611427512796513355, 198339977910382441727051, 226674176807600313009227, 231396543290469958222923, 236118909773339603436619, 264453108670557474718795, 269175475153427119932491, 273897841636296765146187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 134 (v := 585629857342751819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 95 (v := 1181177250574754055243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 131 (v := 2361768871292165358667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 19 (v := 4722952112726987965515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 139 (v := 9445318595596633179211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 30 (v := 14167685078466278392907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 153 (v := 18890051561335923606603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 94 (v := 23612418044205568820299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 24 (v := 28334784527075214033995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 79 (v := 33057151009944859247691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 34 (v := 37779517492814504461387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 62 (v := 42501883975684149675083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 142 (v := 47224250458553794888779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 88 (v := 75558449355771666170955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 122 (v := 80280815838641311384651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 137 (v := 85003182321510956598347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 14 (v := 113337381218728827880523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 117 (v := 118059747701598473094219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 154 (v := 122782114184468118307915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 71 (v := 151116313081685989590091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 180 (v := 153477496323120812196939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 186 (v := 155838679564555634803787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 109 (v := 160561046047425280017483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 82 (v := 165283412530294925231179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 84 (v := 170005779013164570444875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 19 (v := 174728145496034215658571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 56 (v := 179450511978903860872267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 132 (v := 184172878461773506085963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 37 (v := 188895244944643151299659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 125 (v := 193617611427512796513355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 46 (v := 198339977910382441727051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 3 (v := 226674176807600313009227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 51 (v := 231396543290469958222923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 140 (v := 236118909773339603436619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 35 (v := 264453108670557474718795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 53 (v := 269175475153427119932491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 52 (v := 273897841636296765146187) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (288, [(4, 5), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1040, [(11, 12)]), (1056, [(4, 5), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1168, [(11, 12)]), (1184, [(4, 5), (11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (11, 12)]), (2208, [(4, 5), (11, 12)]), (2272, [(4, 5), (11, 12)]), (2336, [(4, 5), (11, 12)]), (2400, [(4, 5), (11, 12)]), (2464, [(4, 5), (11, 12)]), (2528, [(4, 5), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3104, [(4, 5), (11, 12)]), (3168, [(4, 5), (11, 12)]), (3232, [(4, 5), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3296, [(4, 5), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 585629857342751819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 585629857342751819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 585629857342751819 keys moves eq walked)
end EmberLeaf4x2
