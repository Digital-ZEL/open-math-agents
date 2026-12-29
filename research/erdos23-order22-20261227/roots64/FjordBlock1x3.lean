import Batch000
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
import Batch069
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch118
import Batch121
import Batch126
import Batch131
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
import Batch155
import Batch158
import Batch159
import Batch161
import Batch162
import Batch171
import Batch177
import Batch183
import Batch186
import Batch190
import Batch192
import Batch194
import Batch205
import Batch208
import Batch209
import Batch210
import Batch211
import Batch216
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch229
import Batch241
import Batch242
import Batch245
import Batch246
import Batch251
import Batch253
import Batch259
import Batch261
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch288
import Batch289
import Batch292
import Batch293
import Batch296
import Batch297
import Batch300
import Batch301
import Batch302
import Batch310
import Batch313
import Batch315
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x2
def keys : List Nat := [577799274058777675, 1181169419991470081099, 2361761040708881384523, 4722944282143703991371, 9445310765013349205067, 14167677247882994418763, 28334776696491930059851, 33057143179361575273547, 37779509662231220487243, 42501876145100865700939, 47224242627970510914635, 51946609110840156128331, 66113708559449091769419, 70836075042318736983115, 75558441525188382196811, 80280808008058027410507, 85003174490927672624203, 89725540973797317837899, 103892640422406253478987, 108615006905275898692683, 113337373388145543906379, 118059739871015189120075, 122782106353884834333771, 127504472836754479547467, 141671572285363415188555, 146393938768233060402251, 151116305251102705615947, 153477488492537528222795, 155838671733972350829643, 160561038216841996043339, 165283404699711641257035, 179450504148320576898123, 184172870631190222111819, 188895237114059867325515, 193617603596929512539211, 198339970079799157752907, 203062336562668802966603, 217229436011277738607691, 221951802494147383821387, 226674168977017029035083, 231396535459886674248779, 236118901942756319462475, 240841268425625964676171, 255008367874234900317259, 259730734357104545530955, 264453100839974190744651, 269175467322843835958347, 273897833805713481172043, 278620200288583126385739, 292787299737192062026827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 118 (v := 577799274058777675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 82 (v := 1181169419991470081099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 115 (v := 2361761040708881384523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 5 (v := 4722944282143703991371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 128 (v := 9445310765013349205067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 22 (v := 14167677247882994418763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 15 (v := 28334776696491930059851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 75 (v := 33057143179361575273547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 21 (v := 37779509662231220487243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 50 (v := 42501876145100865700939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 135 (v := 47224242627970510914635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 136 (v := 51946609110840156128331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 154 (v := 66113708559449091769419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 180 (v := 70836075042318736983115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 74 (v := 75558441525188382196811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 110 (v := 80280808008058027410507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 131 (v := 85003174490927672624203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 142 (v := 89725540973797317837899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 114 (v := 103892640422406253478987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 56 (v := 108615006905275898692683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 1 (v := 113337373388145543906379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 106 (v := 118059739871015189120075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 149 (v := 122782106353884834333771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 96 (v := 127504472836754479547467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 64 (v := 141671572285363415188555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 148 (v := 146393938768233060402251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 55 (v := 151116305251102705615947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 164 (v := 153477488492537528222795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 172 (v := 155838671733972350829643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 98 (v := 160561038216841996043339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 74 (v := 165283404699711641257035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 47 (v := 179450504148320576898123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 128 (v := 184172870631190222111819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 24 (v := 188895237114059867325515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 113 (v := 193617603596929512539211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 39 (v := 198339970079799157752907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 132 (v := 203062336562668802966603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 22 (v := 217229436011277738607691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 60 (v := 221951802494147383821387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 181 (v := 226674168977017029035083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 39 (v := 231396535459886674248779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 134 (v := 236118901942756319462475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 179 (v := 240841268425625964676171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 79 (v := 255008367874234900317259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 121 (v := 259730734357104545530955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 22 (v := 264453100839974190744651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 42 (v := 269175467322843835958347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 47 (v := 273897833805713481172043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 8 (v := 278620200288583126385739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 161 (v := 292787299737192062026827) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (9, 10), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (544, [(4, 5), (9, 10), (11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (672, [(4, 5), (9, 10), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10), (11, 12)]), (992, [(4, 5), (9, 10), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(11, 12)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2208, [(4, 5), (9, 10), (11, 12)]), (2272, [(4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2464, [(4, 5), (9, 10), (11, 12)]), (2528, [(4, 5), (9, 10), (11, 12)]), (2592, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)]), (2720, [(4, 5), (9, 10), (11, 12)]), (2784, [(4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (2976, [(4, 5), (9, 10), (11, 12)]), (3040, [(4, 5), (9, 10), (11, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 577799274058777675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 577799274058777675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 577799274058777675 keys moves eq walked)
end FjordLeaf1x2
namespace FjordLeaf1x3
def keys : List Nat := [866029650210489419, 591161840008916141131, 1181457650367621792843, 1771753460726327444555, 2362049271085033096267, 2952345081443738747979, 3542640891802444399691, 4723232512519855703115, 5313528322878561354827, 5903824133237267006539, 7084415753954678309963, 8265007374672089613387, 9445598995389500916811, 10626190616106912220235, 11806782236824323523659, 12987373857541734827083, 14167965478259146130507, 15348557098976557433931, 16529148719693968737355, 17709740340411380040779, 28335064926868081771595, 29515656547585493075019, 30696248168302904378443, 31876839789020315681867, 33057431409737726985291, 34238023030455138288715, 35418614651172549592139, 36599206271889960895563, 37779797892607372198987, 38370093702966077850699, 40140981134042194805835, 42502164375477017412683, 43092460185835723064395, 44863347616911840019531, 47224530858346662626379, 49585714099781485233227, 51946897341216307840075, 54308080582651130446923, 66113996789825243481163, 68475180031260066088011, 70836363272694888694859, 73197546514129711301707, 75558729755564533908555, 76149025565923239560267, 76739321376281945211979, 80281096238434179122251, 80871392048792884773963, 81461687859151590425675, 85003462721303824335947, 86184054342021235639371, 89725829204173469549643, 90906420824890880853067, 103892928652782405190731, 105073520273499816494155, 108615295135652050404427, 109795886756369461707851, 113337661618521695618123, 113927957428880401269835, 118060028101391340831819, 118650323911750046483531, 122782394584260986045515, 127504761067130631259211, 141671860515739566900299, 146394226998609212113995, 151116593481478857327691, 153477776722913679934539, 155838959964348502541387, 158200143205783325148235, 160561326447218147755083, 162922509688652970361931, 165283692930087792968779, 167644876171522615575627, 179450792378696728609867, 181811975620131551216715, 184173158861566373823563, 186534342103001196430411, 188895525344436019037259, 191256708585870841644107, 193617891827305664250955, 195979075068740486857803, 198340258310175309464651, 200701441551610132071499, 203062624793044954678347, 205423808034479777285195, 217229724241653890319435, 219590907483088712926283, 221952090724523535533131, 224313273965958358139979, 226674457207393180746827, 231396823690262825960523, 236119190173132471174219, 240841556656002116387915, 255008656104611052029003, 259731022587480697242699, 264453389070350342456395, 269175755553219987670091, 273898122036089632883787, 278620488518959278097483, 292787587967568213738571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 170 (v := 866029650210489419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 181 (v := 591161840008916141131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 128 (v := 1181457650367621792843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 18 (v := 1771753460726327444555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 167 (v := 2362049271085033096267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 79 (v := 2952345081443738747979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 33 (v := 3542640891802444399691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 52 (v := 4723232512519855703115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 47 (v := 5313528322878561354827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 178 (v := 5903824133237267006539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 54 (v := 7084415753954678309963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 191 (v := 8265007374672089613387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 169 (v := 9445598995389500916811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 123 (v := 10626190616106912220235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 52 (v := 11806782236824323523659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 138 (v := 12987373857541734827083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 51 (v := 14167965478259146130507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 124 (v := 15348557098976557433931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 187 (v := 16529148719693968737355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 186 (v := 17709740340411380040779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 49 (v := 28335064926868081771595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 1 (v := 29515656547585493075019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 131 (v := 30696248168302904378443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 96 (v := 31876839789020315681867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 93 (v := 33057431409737726985291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 106 (v := 34238023030455138288715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 78 (v := 35418614651172549592139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 104 (v := 36599206271889960895563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 64 (v := 37779797892607372198987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 157 (v := 38370093702966077850699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 92 (v := 40140981134042194805835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 88 (v := 42502164375477017412683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 104 (v := 43092460185835723064395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 162 (v := 44863347616911840019531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 164 (v := 47224530858346662626379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 182 (v := 49585714099781485233227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 149 (v := 51946897341216307840075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 169 (v := 54308080582651130446923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 169 (v := 66113996789825243481163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 126 (v := 68475180031260066088011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 191 (v := 70836363272694888694859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 96 (v := 73197546514129711301707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 119 (v := 75558729755564533908555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 37 (v := 76149025565923239560267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 141 (v := 76739321376281945211979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 152 (v := 80281096238434179122251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 23 (v := 80871392048792884773963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 73 (v := 81461687859151590425675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 149 (v := 85003462721303824335947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 130 (v := 86184054342021235639371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 155 (v := 89725829204173469549643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 82 (v := 90906420824890880853067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 127 (v := 103892928652782405190731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 54 (v := 105073520273499816494155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 66 (v := 108615295135652050404427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 119 (v := 109795886756369461707851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 29 (v := 113337661618521695618123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 58 (v := 113927957428880401269835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 131 (v := 118060028101391340831819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 60 (v := 118650323911750046483531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 160 (v := 122782394584260986045515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 102 (v := 127504761067130631259211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 73 (v := 141671860515739566900299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 156 (v := 146394226998609212113995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 106 (v := 151116593481478857327691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 23 (v := 153477776722913679934539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 26 (v := 155838959964348502541387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 68 (v := 158200143205783325148235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 138 (v := 160561326447218147755083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 96 (v := 162922509688652970361931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 100 (v := 165283692930087792968779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 106 (v := 167644876171522615575627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 80 (v := 179450792378696728609867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 143 (v := 181811975620131551216715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 144 (v := 184173158861566373823563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 123 (v := 186534342103001196430411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 67 (v := 188895525344436019037259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 15 (v := 191256708585870841644107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 151 (v := 193617891827305664250955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 90 (v := 195979075068740486857803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 68 (v := 198340258310175309464651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 6 (v := 200701441551610132071499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 145 (v := 203062624793044954678347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 64 (v := 205423808034479777285195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 36 (v := 217229724241653890319435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 12 (v := 219590907483088712926283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 69 (v := 221952090724523535533131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 129 (v := 224313273965958358139979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 34 (v := 226674457207393180746827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 79 (v := 231396823690262825960523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 152 (v := 236119190173132471174219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 190 (v := 240841556656002116387915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 92 (v := 255008656104611052029003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 131 (v := 259731022587480697242699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 50 (v := 264453389070350342456395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 65 (v := 269175755553219987670091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 58 (v := 273898122036089632883787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 14 (v := 278620488518959278097483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 170 (v := 292787587967568213738571) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (88, [(11, 12)]), (104, [(4, 5), (9, 10), (11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(4, 5), (9, 10), (11, 12)]), (616, [(4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1048, [(11, 12)]), (1112, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 866029650210489419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 866029650210489419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 866029650210489419 keys moves eq walked)
end FjordLeaf1x3
