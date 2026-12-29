import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch028
import Batch036
import Batch039
import Batch044
import Batch046
import Batch054
import Batch056
import Batch061
import Batch062
import Batch066
import Batch067
import Batch069
import Batch093
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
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
import Batch210
import Batch216
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch228
import Batch229
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch287
import Batch289
import Batch291
import Batch292
import Batch293
import Batch295
import Batch296
import Batch297
import Batch300
import Batch301
import Batch308
import Batch310
import Batch312
import Batch313
import Batch315
import Batch320
import Batch321
import Batch324
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x0
def keys : List Nat := [1760734220420171, 151115729212562867258443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 13 (v := 1760734220420171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 140 (v := 151115729212562867258443) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 1760734220420171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1760734220420171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1760734220420171 keys moves eq walked)
end FjordLeaf6x0
namespace FjordLeaf6x1
def keys : List Nat := [145875922296276043, 590441686281001927755, 1180737496639707579467, 1771033306998413231179, 2361329117357118882891, 2951624927715824534603, 3541920738074530186315, 4132216548433235838027, 4722512358791941489739, 5312808169150647141451, 5903103979509352793163, 6493399789868058444875, 7083695600226764096587, 7673991410585469748299, 8264287220944175400011, 9444878841661586703435, 10625470462378998006859, 11806062083096409310283, 12986653703813820613707, 14167245324531231917131, 15347836945248643220555, 16528428565966054523979, 17709020186683465827403, 28334344773140167558219, 29514936393857578861643, 30695528014574990165067, 31876119635292401468491, 33056711256009812771915, 34237302876727224075339, 35417894497444635378763, 36598486118162046682187, 37779077738879457985611, 38369373549238163637323, 40140260980314280592459, 40730556790672986244171, 42501444221749103199307, 43091740032107808851019, 44862627463183925806155, 45452923273542631457867, 47223810704618748413003, 49584993946053571019851, 51946177187488393626699, 54307360428923216233547, 66113276636097329267787, 68474459877532151874635, 70835643118966974481483, 73196826360401797088331, 75558009601836619695179, 76148305412195325346891, 80280376084706264908875, 80870671895064970560587, 85002742567575910122571, 89725109050445555336267, 103892208499054490977355, 108614574981924136191051, 113336941464793781404747, 113927237275152487056459, 118059307947663426618443, 118649603758022132270155, 122781674430533071832139, 127504040913402717045835, 141671140362011652686923, 146393506844881297900619, 151115873327750943114315, 151706169138109648766027, 152296464948468354417739, 152886760758827060069451, 153477056569185765721163, 154067352379544471372875, 154657648189903177024587, 155247944000261882676299, 155838239810620588328011, 156428535620979293979723, 157018831431337999631435, 157609127241696705283147, 158199423052055410934859, 158789718862414116586571, 159380014672772822238283, 160560606293490233541707, 161741197914207644845131, 162921789534925056148555, 164102381155642467451979, 165282972776359878755403, 166463564397077290058827, 167644156017794701362251, 168824747638512112665675, 179450072224968814396491, 180630663845686225699915, 181811255466403637003339, 182991847087121048306763, 184172438707838459610187, 185353030328555870913611, 186533621949273282217035, 187714213569990693520459, 188894805190708104823883, 189485101001066810475595, 191255988432142927430731, 191846284242501633082443, 193617171673577750037579, 194207467483936455689291, 195978354915012572644427, 196568650725371278296139, 198339538156447395251275, 200700721397882217858123, 203061904639317040464971, 205423087880751863071819, 217229004087925976106059, 219590187329360798712907, 221951370570795621319755, 226673737053665266533451, 227264032864023972185163, 231396103536534911747147, 231986399346893617398859, 236118470019404556960843, 240840836502274202174539, 255007935950883137815627, 259730302433752783029323, 264452668916622428243019, 265042964726981133894731, 269175035399492073456715, 269765331209850779108427, 273897401882361718670411, 278619768365231363884107, 292786867813840299525195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 63 (v := 145875922296276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 147 (v := 590441686281001927755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 28 (v := 1180737496639707579467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 7 (v := 1771033306998413231179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 68 (v := 2361329117357118882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 68 (v := 2951624927715824534603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 181 (v := 3541920738074530186315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 120 (v := 4132216548433235838027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 148 (v := 4722512358791941489739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 40 (v := 5312808169150647141451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 140 (v := 5903103979509352793163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 128 (v := 6493399789868058444875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 165 (v := 7083695600226764096587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 94 (v := 7673991410585469748299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 153 (v := 8264287220944175400011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 79 (v := 9444878841661586703435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 96 (v := 10625470462378998006859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 175 (v := 11806062083096409310283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 114 (v := 12986653703813820613707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 179 (v := 14167245324531231917131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 103 (v := 15347836945248643220555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 137 (v := 16528428565966054523979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 167 (v := 17709020186683465827403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 165 (v := 28334344773140167558219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 173 (v := 29514936393857578861643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 82 (v := 30695528014574990165067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 78 (v := 31876119635292401468491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 51 (v := 33056711256009812771915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 92 (v := 34237302876727224075339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 47 (v := 35417894497444635378763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 93 (v := 36598486118162046682187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 167 (v := 37779077738879457985611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 149 (v := 38369373549238163637323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 42 (v := 40140260980314280592459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 37 (v := 40730556790672986244171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 12 (v := 42501444221749103199307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 101 (v := 43091740032107808851019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 117 (v := 44862627463183925806155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 8 (v := 45452923273542631457867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 102 (v := 47223810704618748413003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 144 (v := 49584993946053571019851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 119 (v := 51946177187488393626699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 148 (v := 54307360428923216233547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 138 (v := 66113276636097329267787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 108 (v := 68474459877532151874635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 169 (v := 70835643118966974481483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 81 (v := 73196826360401797088331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 30 (v := 75558009601836619695179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 32 (v := 76148305412195325346891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 71 (v := 80280376084706264908875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 21 (v := 80870671895064970560587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 106 (v := 85002742567575910122571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 125 (v := 89725109050445555336267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 95 (v := 103892208499054490977355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 43 (v := 108614574981924136191051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 165 (v := 113336941464793781404747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 54 (v := 113927237275152487056459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 84 (v := 118059307947663426618443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 58 (v := 118649603758022132270155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 134 (v := 122781674430533071832139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 89 (v := 127504040913402717045835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 55 (v := 141671140362011652686923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 140 (v := 146393506844881297900619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 1 (v := 151115873327750943114315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 146 (v := 151706169138109648766027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 187 (v := 152296464948468354417739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 94 (v := 152886760758827060069451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 118 (v := 153477056569185765721163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 130 (v := 154067352379544471372875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 152 (v := 154657648189903177024587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 115 (v := 155247944000261882676299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 124 (v := 155838239810620588328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 156 (v := 156428535620979293979723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 176 (v := 157018831431337999631435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 171 (v := 157609127241696705283147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 181 (v := 158199423052055410934859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 122 (v := 158789718862414116586571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 132 (v := 159380014672772822238283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 50 (v := 160560606293490233541707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 84 (v := 161741197914207644845131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 29 (v := 162921789534925056148555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 168 (v := 164102381155642467451979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 40 (v := 165282972776359878755403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 185 (v := 166463564397077290058827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 60 (v := 167644156017794701362251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 189 (v := 168824747638512112665675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 6 (v := 179450072224968814396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 18 (v := 180630663845686225699915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 96 (v := 181811255466403637003339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 59 (v := 182991847087121048306763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 107 (v := 184172438707838459610187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 80 (v := 185353030328555870913611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 103 (v := 186533621949273282217035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 153 (v := 187714213569990693520459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 170 (v := 188894805190708104823883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 65 (v := 189485101001066810475595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 157 (v := 191255988432142927430731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 46 (v := 191846284242501633082443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 76 (v := 193617171673577750037579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 189 (v := 194207467483936455689291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 45 (v := 195978354915012572644427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 179 (v := 196568650725371278296139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 6 (v := 198339538156447395251275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 160 (v := 200700721397882217858123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 115 (v := 203061904639317040464971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 47 (v := 205423087880751863071819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 7 (v := 217229004087925976106059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 188 (v := 219590187329360798712907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 51 (v := 221951370570795621319755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 137 (v := 226673737053665266533451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 88 (v := 227264032864023972185163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 2 (v := 231396103536534911747147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 127 (v := 231986399346893617398859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 109 (v := 236118470019404556960843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 164 (v := 240840836502274202174539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 60 (v := 255007935950883137815627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 113 (v := 259730302433752783029323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 188 (v := 264452668916622428243019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 190 (v := 265042964726981133894731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 31 (v := 269175035399492073456715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 23 (v := 269765331209850779108427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 32 (v := 273897401882361718670411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 3 (v := 278619768365231363884107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 152 (v := 292786867813840299525195) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(11, 12)]), (1036, [(11, 12)]), (1092, [(11, 12)]), (1100, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2168, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (9, 12), (10, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 145875922296276043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 145875922296276043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 145875922296276043 keys moves eq walked)
end FjordLeaf6x1
