import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch026
import Batch028
import Batch029
import Batch036
import Batch039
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
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch118
import Batch121
import Batch125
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
import Batch192
import Batch205
import Batch209
import Batch211
import Batch216
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch229
import Batch239
import Batch242
import Batch244
import Batch246
import Batch249
import Batch251
import Batch252
import Batch253
import Batch259
import Batch261
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch288
import Batch289
import Batch291
import Batch292
import Batch293
import Batch296
import Batch297
import Batch300
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch313
import Batch315
import Batch320
import Batch321
import Batch322
import Batch324
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x4
def keys : List Nat := [722336674599699531, 591018147033305351243, 1181313957392011002955, 1771609767750716654667, 2361905578109422306379, 2952201388468127958091, 3542497198826833609803, 4132793009185539261515, 4723088819544244913227, 5313384629902950564939, 5903680440261656216651, 6493976250620361868363, 7084272060979067520075, 7674567871337773171787, 8264863681696478823499, 9445455302413890126923, 10626046923131301430347, 11806638543848712733771, 12987230164566124037195, 14167821785283535340619, 15348413406000946644043, 16529005026718357947467, 17709596647435769250891, 28334921233892470981707, 29515512854609882285131, 30696104475327293588555, 31876696096044704891979, 33057287716762116195403, 34237879337479527498827, 35418470958196938802251, 36599062578914350105675, 37779654199631761409099, 38369950009990467060811, 40140837441066584015947, 40731133251425289667659, 42502020682501406622795, 43092316492860112274507, 44863203923936229229643, 45453499734294934881355, 47224387165371051836491, 49585570406805874443339, 51946753648240697050187, 54307936889675519657035, 66113853096849632691275, 68475036338284455298123, 70836219579719277904971, 73197402821154100511819, 75558586062588923118667, 76148881872947628770379, 80280952545458568332363, 80871248355817273984075, 85003319028328213546059, 89725685511197858759755, 103892784959806794400843, 108615151442676439614539, 113337517925546084828235, 113927813735904790479947, 118059884408415730041931, 118650180218774435693643, 122782250891285375255627, 127504617374155020469323, 141671716822763956110411, 146394083305633601324107, 151116449788503246537803, 151706745598861952189515, 153477633029938069144651, 154067928840296774796363, 155838816271372891751499, 156429112081731597403211, 158199999512807714358347, 158790295323166420010059, 160561182754242536965195, 162922365995677359572043, 165283549237112182178891, 167644732478547004785739, 179450648685721117819979, 181811831927155940426827, 184173015168590763033675, 186534198410025585640523, 188895381651460408247371, 189485677461819113899083, 191256564892895230854219, 191846860703253936505931, 193617748134330053461067, 194208043944688759112779, 195978931375764876067915, 196569227186123581719627, 198340114617199698674763, 200701297858634521281611, 203062481100069343888459, 205423664341504166495307, 217229580548678279529547, 219590763790113102136395, 221951947031547924743243, 226674313514417569956939, 227264609324776275608651, 231396679997287215170635, 231986975807645920822347, 236119046480156860384331, 240841412963026505598027, 255008512411635441239115, 259730878894505086452811, 264453245377374731666507, 265043541187733437318219, 269175611860244376880203, 269765907670603082531915, 273897978343114022093899, 278620344825983667307595, 292787444274592602948683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 165 (v := 722336674599699531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 176 (v := 591018147033305351243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 124 (v := 1181313957392011002955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 13 (v := 1771609767750716654667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 162 (v := 2361905578109422306379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 74 (v := 2952201388468127958091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 29 (v := 3542497198826833609803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 123 (v := 4132793009185539261515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 48 (v := 4723088819544244913227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 44 (v := 5313384629902950564939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 174 (v := 5903680440261656216651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 132 (v := 6493976250620361868363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 49 (v := 7084272060979067520075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 98 (v := 7674567871337773171787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 187 (v := 8264863681696478823499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 164 (v := 9445455302413890126923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 120 (v := 10626046923131301430347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 47 (v := 11806638543848712733771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 135 (v := 12987230164566124037195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 47 (v := 14167821785283535340619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 121 (v := 15348413406000946644043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 182 (v := 16529005026718357947467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 184 (v := 17709596647435769250891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 45 (v := 28334921233892470981707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 191 (v := 29515512854609882285131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 128 (v := 30696104475327293588555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 94 (v := 31876696096044704891979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 90 (v := 33057287716762116195403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 104 (v := 34237879337479527498827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 75 (v := 35418470958196938802251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 103 (v := 36599062578914350105675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 61 (v := 37779654199631761409099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 153 (v := 38369950009990467060811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 90 (v := 40140837441066584015947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 38 (v := 40731133251425289667659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 85 (v := 42502020682501406622795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 103 (v := 43092316492860112274507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 160 (v := 44863203923936229229643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 9 (v := 45453499734294934881355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 160 (v := 47224387165371051836491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 179 (v := 49585570406805874443339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 148 (v := 51946753648240697050187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 167 (v := 54307936889675519657035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 166 (v := 66113853096849632691275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 124 (v := 68475036338284455298123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 189 (v := 70836219579719277904971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 94 (v := 73197402821154100511819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 115 (v := 75558586062588923118667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 35 (v := 76148881872947628770379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 148 (v := 80280952545458568332363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 22 (v := 80871248355817273984075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 145 (v := 85003319028328213546059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 152 (v := 89725685511197858759755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 124 (v := 103892784959806794400843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 64 (v := 108615151442676439614539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 27 (v := 113337517925546084828235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 55 (v := 113927813735904790479947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 129 (v := 118059884408415730041931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 59 (v := 118650180218774435693643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 158 (v := 122782250891285375255627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 101 (v := 127504617374155020469323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 70 (v := 141671716822763956110411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 154 (v := 146394083305633601324107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 101 (v := 151116449788503246537803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 153 (v := 151706745598861952189515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 18 (v := 153477633029938069144651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 135 (v := 154067928840296774796363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 22 (v := 155838816271372891751499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 159 (v := 156429112081731597403211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 63 (v := 158199999512807714358347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 125 (v := 158790295323166420010059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 133 (v := 160561182754242536965195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 91 (v := 162922365995677359572043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 96 (v := 165283549237112182178891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 101 (v := 167644732478547004785739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 76 (v := 179450648685721117819979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 140 (v := 181811831927155940426827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 141 (v := 184173015168590763033675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 121 (v := 186534198410025585640523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 64 (v := 188895381651460408247371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 69 (v := 189485677461819113899083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 13 (v := 191256564892895230854219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 47 (v := 191846860703253936505931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 148 (v := 193617748134330053461067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 191 (v := 194208043944688759112779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 88 (v := 195978931375764876067915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 180 (v := 196569227186123581719627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 64 (v := 198340114617199698674763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 3 (v := 200701297858634521281611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 144 (v := 203062481100069343888459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 62 (v := 205423664341504166495307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 33 (v := 217229580548678279529547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 10 (v := 219590763790113102136395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 67 (v := 221951947031547924743243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 30 (v := 226674313514417569956939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 91 (v := 227264609324776275608651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 76 (v := 231396679997287215170635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 128 (v := 231986975807645920822347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 148 (v := 236119046480156860384331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 188 (v := 240841412963026505598027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 89 (v := 255008512411635441239115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 129 (v := 259730878894505086452811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 48 (v := 264453245377374731666507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 191 (v := 265043541187733437318219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 63 (v := 269175611860244376880203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 24 (v := 269765907670603082531915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 56 (v := 273897978343114022093899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 13 (v := 278620344825983667307595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 167 (v := 292787444274592602948683) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1036, [(11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1100, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (9, 12), (10, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 722336674599699531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 722336674599699531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 722336674599699531 keys moves eq walked)
end FjordLeaf6x4
