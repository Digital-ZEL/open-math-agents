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
import Batch177
import Batch183
import Batch186
import Batch190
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
import Batch302
import Batch308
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
namespace EmberLeaf1x0
def keys : List Nat := [10292805922915403, 151115737744634569753675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 32 (v := 10292805922915403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 160 (v := 151115737744634569753675) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 10292805922915403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10292805922915403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10292805922915403 keys moves eq walked)
end EmberLeaf1x0
namespace EmberLeaf1x1
def keys : List Nat := [298523182074627147, 590594333540780278859, 1180890143899485930571, 3542073385334308537419, 4722665006051719840843, 5903256626769131144267, 8264439868203953751115, 9445031488921365054539, 10625623109638776357963, 12986806351073598964811, 14167397971791010268235, 15347989592508421571659, 17709172833943244178507, 18889764454660655481931, 20070356075378066785355, 22431539316812889392203, 23612130937530300695627, 24792722558247711999051, 27153905799682534605899, 28334497420399945909323, 29515089041117357212747, 31876272282552179819595, 33056863903269591123019, 34237455523987002426443, 36598638765421825033291, 37779230386139236336715, 42501596869008881550411, 47223963351878526764107, 76738753869813809349707, 81461120352683454563403, 86183486835553099777099, 113337094112053559755851, 118059460594923204969547, 122781827077792850183243, 151116025975010721465419, 152296617595728132768843, 154657800837162955375691, 155838392457880366679115, 157018984078597777982539, 159380167320032600589387, 160560758940750011892811, 161741350561467423196235, 164102533802902245803083, 165283125423619657106507, 166463717044337068409931, 168824900285771891016779, 170005491906489302320203, 171186083527206713623627, 173547266768641536230475, 174727858389358947533899, 175908450010076358837323, 178269633251511181444171, 179450224872228592747595, 180630816492946004051019, 182991999734380826657867, 188894957837967883174987, 193617324320837528388683, 198339690803707173602379, 227854481321642456187979, 232576847804512101401675, 237299214287381746615371, 264452821563882206594123, 269175188046751851807819, 273897554529621497021515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 88 (v := 298523182074627147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 161 (v := 590594333540780278859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 52 (v := 1180890143899485930571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 7 (v := 3542073385334308537419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 171 (v := 4722665006051719840843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 157 (v := 5903256626769131144267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 170 (v := 8264439868203953751115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 100 (v := 9445031488921365054539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 107 (v := 10625623109638776357963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 123 (v := 12986806351073598964811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 6 (v := 14167397971791010268235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 113 (v := 15347989592508421571659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 175 (v := 17709172833943244178507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 119 (v := 18889764454660655481931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 164 (v := 20070356075378066785355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 72 (v := 22431539316812889392203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 68 (v := 23612130937530300695627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 89 (v := 24792722558247711999051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 96 (v := 27153905799682534605899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 182 (v := 28334497420399945909323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 182 (v := 29515089041117357212747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 86 (v := 31876272282552179819595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 63 (v := 33056863903269591123019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 100 (v := 34237455523987002426443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 98 (v := 36598638765421825033291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 187 (v := 37779230386139236336715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 30 (v := 42501596869008881550411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 116 (v := 47223963351878526764107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 123 (v := 76738753869813809349707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 58 (v := 81461120352683454563403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 123 (v := 86183486835553099777099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 181 (v := 113337094112053559755851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 97 (v := 118059460594923204969547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 143 (v := 122781827077792850183243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 26 (v := 151116025975010721465419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 19 (v := 152296617595728132768843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 170 (v := 154657800837162955375691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 147 (v := 155838392457880366679115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 1 (v := 157018984078597777982539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 149 (v := 159380167320032600589387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 71 (v := 160560758940750011892811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 95 (v := 161741350561467423196235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 177 (v := 164102533802902245803083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 59 (v := 165283125423619657106507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 3 (v := 166463717044337068409931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 5 (v := 168824900285771891016779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 51 (v := 170005491906489302320203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 145 (v := 171186083527206713623627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 134 (v := 173547266768641536230475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 186 (v := 174727858389358947533899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 189 (v := 175908450010076358837323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 182 (v := 178269633251511181444171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 23 (v := 179450224872228592747595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 27 (v := 180630816492946004051019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 67 (v := 182991999734380826657867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 190 (v := 188894957837967883174987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 94 (v := 193617324320837528388683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 20 (v := 198339690803707173602379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 114 (v := 227854481321642456187979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 143 (v := 232576847804512101401675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 89 (v := 237299214287381746615371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 11 (v := 264452821563882206594123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 37 (v := 269175188046751851807819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 41 (v := 273897554529621497021515) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5), (9, 10)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5), (9, 10)]), (136, [(11, 12)]), (152, [(11, 12)]), (160, [(4, 5), (9, 10)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5), (9, 10)]), (288, [(4, 5), (9, 10)]), (352, [(4, 5), (9, 10)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (520, [(11, 12)]), (544, [(4, 5), (9, 10)]), (552, [(11, 12)]), (608, [(4, 5), (9, 10)]), (648, [(11, 12)]), (672, [(4, 5), (9, 10)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(11, 12)]), (1048, [(11, 12)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5), (9, 10)]), (2144, [(4, 5), (9, 10)]), (2208, [(4, 5), (9, 10)]), (2272, [(4, 5), (9, 10)]), (2336, [(4, 5), (9, 10)]), (2400, [(4, 5), (9, 10)]), (2464, [(4, 5), (9, 10)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2512, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(4, 5), (9, 10)]), (2592, [(4, 5), (9, 10)]), (2656, [(4, 5), (9, 10)]), (2720, [(4, 5), (9, 10)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(4, 5), (9, 10)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3264, [(4, 5), (9, 10)]), (3280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 298523182074627147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 298523182074627147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 298523182074627147 keys moves eq walked)
end EmberLeaf1x1
namespace EmberLeaf1x2
def keys : List Nat := [586753558226338891, 1181178374275637642315, 2361769994993048945739, 4722953236427871552587, 9445319719297516766283, 14167686202167161979979, 18890052685036807193675, 23612419167906452407371, 28334785650776097621067, 33057152133645742834763, 37779518616515388048459, 42501885099385033262155, 47224251582254678475851, 75558450479472549758027, 80280816962342194971723, 85003183445211840185419, 113337382342429711467595, 118059748825299356681291, 122782115308169001894987, 151116314205386873177163, 153477497446821695784011, 155838680688256518390859, 160561047171126163604555, 165283413653995808818251, 170005780136865454031947, 174728146619735099245643, 179450513102604744459339, 184172879585474389673035, 188895246068344034886731, 193617612551213680100427, 198339979034083325314123, 226674177931301196596299, 231396544414170841809995, 236118910897040487023691, 264453109794258358305867, 269175476277128003519563, 273897842759997648733259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 136 (v := 586753558226338891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 97 (v := 1181178374275637642315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 133 (v := 2361769994993048945739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 21 (v := 4722953236427871552587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 140 (v := 9445319719297516766283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 32 (v := 14167686202167161979979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 154 (v := 18890052685036807193675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 95 (v := 23612419167906452407371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 25 (v := 28334785650776097621067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 80 (v := 33057152133645742834763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 36 (v := 37779518616515388048459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 64 (v := 42501885099385033262155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 143 (v := 47224251582254678475851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 90 (v := 75558450479472549758027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 124 (v := 80280816962342194971723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 138 (v := 85003183445211840185419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 16 (v := 113337382342429711467595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 119 (v := 118059748825299356681291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 155 (v := 122782115308169001894987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 73 (v := 151116314205386873177163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 182 (v := 153477497446821695784011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 188 (v := 155838680688256518390859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 110 (v := 160561047171126163604555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 84 (v := 165283413653995808818251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 85 (v := 170005780136865454031947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 20 (v := 174728146619735099245643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 57 (v := 179450513102604744459339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 133 (v := 184172879585474389673035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 39 (v := 188895246068344034886731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 127 (v := 193617612551213680100427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 47 (v := 198339979034083325314123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 5 (v := 226674177931301196596299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 53 (v := 231396544414170841809995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 141 (v := 236118910897040487023691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 37 (v := 264453109794258358305867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 55 (v := 269175476277128003519563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 53 (v := 273897842759997648733259) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (9, 10), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (288, [(4, 5), (9, 10), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (544, [(4, 5), (9, 10), (11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (672, [(4, 5), (9, 10), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2208, [(4, 5), (9, 10), (11, 12)]), (2272, [(4, 5), (9, 10), (11, 12)]), (2336, [(4, 5), (9, 10), (11, 12)]), (2400, [(4, 5), (9, 10), (11, 12)]), (2464, [(4, 5), (9, 10), (11, 12)]), (2528, [(4, 5), (9, 10), (11, 12)]), (2592, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)]), (2720, [(4, 5), (9, 10), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(4, 5), (9, 10), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 586753558226338891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 586753558226338891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 586753558226338891 keys moves eq walked)
end EmberLeaf1x2
