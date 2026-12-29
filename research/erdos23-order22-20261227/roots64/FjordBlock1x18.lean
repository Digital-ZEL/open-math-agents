import Batch004
import Batch005
import Batch015
import Batch016
import Batch022
import Batch027
import Batch031
import Batch032
import Batch038
import Batch045
import Batch049
import Batch050
import Batch055
import Batch059
import Batch062
import Batch064
import Batch067
import Batch070
import Batch073
import Batch079
import Batch085
import Batch088
import Batch091
import Batch093
import Batch096
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch113
import Batch114
import Batch123
import Batch128
import Batch129
import Batch137
import Batch138
import Batch143
import Batch145
import Batch148
import Batch153
import Batch156
import Batch160
import Batch166
import Batch172
import Batch173
import Batch180
import Batch183
import Batch188
import Batch190
import Batch191
import Batch193
import Batch194
import Batch200
import Batch204
import Batch206
import Batch208
import Batch209
import Batch210
import Batch212
import Batch213
import Batch214
import Batch218
import Batch219
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch232
import Batch234
import Batch243
import Batch248
import Batch267
import Batch283
import Batch285
import Batch288
import Batch291
import Batch298
import Batch306
import Batch311
import Batch323
import Batch324
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x16
def keys : List Nat := [8648249806306706507, 1189239870523718009931, 3550423111958540616779, 4731014732675951920203, 5911606353393363223627, 8272789594828185830475, 9453381215545597133899, 10633972836263008437323, 12995156077697831044171, 14175747698415242347595, 15356339319132653651019, 17717522560567476257867, 18898114181284887561291, 20078705802002298864715, 22439889043437121471563, 23620480664154532774987, 24801072284871944078411, 27162255526306766685259, 28342847147024177988683, 29523438767741589292107, 31884622009176411898955, 33065213629893823202379, 34245805250611234505803, 37787580112763468416075, 42509946595633113629771, 47232313078502758843467, 51954679561372404057163, 56677046044242049270859, 61399412527111694484555, 66121779009981339698251, 70844145492850984911947, 76747103596438041429067, 81469470079307686642763, 86191836562177331856459, 90914203045046977070155, 95636569527916622283851, 100358936010786267497547, 105081302493655912711243, 109803668976525557924939, 113345443838677791835211, 118067810321547437048907, 122790176804417082262603, 127512543287286727476299, 132234909770156372689995, 136957276253026017903691, 141679642735895663117387, 146402009218765308331083, 151124375701634953544779, 170013841633113534399563, 188903307564592115254347, 207792773496070696109131, 264461171290506438673483, 283350637221985019528267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 38 (v := 8648249806306706507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 60 (v := 1189239870523718009931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 54 (v := 3550423111958540616779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 151 (v := 4731014732675951920203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 35 (v := 5911606353393363223627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 127 (v := 8272789594828185830475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 66 (v := 9453381215545597133899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 117 (v := 10633972836263008437323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 47 (v := 12995156077697831044171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 98 (v := 14175747698415242347595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 26 (v := 15356339319132653651019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 44 (v := 17717522560567476257867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 114 (v := 18898114181284887561291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 168 (v := 20078705802002298864715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 150 (v := 22439889043437121471563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 26 (v := 23620480664154532774987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 6 (v := 24801072284871944078411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 129 (v := 27162255526306766685259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 38 (v := 28342847147024177988683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 116 (v := 29523438767741589292107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 156 (v := 31884622009176411898955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 53 (v := 33065213629893823202379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 168 (v := 34245805250611234505803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 13 (v := 37787580112763468416075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 61 (v := 42509946595633113629771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 108 (v := 47232313078502758843467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 87 (v := 51954679561372404057163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 190 (v := 56677046044242049270859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 136 (v := 61399412527111694484555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 139 (v := 66121779009981339698251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 103 (v := 70844145492850984911947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 136 (v := 76747103596438041429067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 190 (v := 81469470079307686642763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 190 (v := 86191836562177331856459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 100 (v := 90914203045046977070155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 44 (v := 95636569527916622283851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 151 (v := 100358936010786267497547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 91 (v := 105081302493655912711243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 134 (v := 109803668976525557924939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 179 (v := 113345443838677791835211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 140 (v := 118067810321547437048907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 117 (v := 122790176804417082262603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 168 (v := 127512543287286727476299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 156 (v := 132234909770156372689995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 154 (v := 136957276253026017903691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 164 (v := 141679642735895663117387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 37 (v := 146402009218765308331083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 145 (v := 151124375701634953544779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 36 (v := 170013841633113534399563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 188 (v := 188903307564592115254347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 92 (v := 207792773496070696109131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 163 (v := 264461171290506438673483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 103 (v := 283350637221985019528267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (288, [(4, 5), (9, 10)]), (352, [(4, 5), (9, 10)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (800, [(4, 5), (9, 10)]), (864, [(4, 5), (9, 10)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(4, 5), (9, 10)]), (1344, [(4, 5), (9, 10)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (3072, [(4, 5), (9, 10)]), (3328, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 8648249806306706507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8648249806306706507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8648249806306706507 keys moves eq walked)
end FjordLeaf1x16
namespace FjordLeaf1x17
def keys : List Nat := [13836396577037517899, 9458569362316327945291, 28348035293794908800075, 37792768259534199227467, 47237501225273489654859, 113350631985448522646603, 122795364951187813073995, 151129563848405684356171, 188908495711362846065739, 264466359437277169484875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 143 (v := 13836396577037517899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 78 (v := 9458569362316327945291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 165 (v := 28348035293794908800075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 81 (v := 37792768259534199227467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 66 (v := 47237501225273489654859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 165 (v := 113350631985448522646603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 174 (v := 122795364951187813073995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 38 (v := 151129563848405684356171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 47 (v := 188908495711362846065739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 123 (v := 264466359437277169484875) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1408, [(11, 12)]), (1792, [(7, 8)]), (1920, [(11, 12)]), (3072, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 13836396577037517899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13836396577037517899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13836396577037517899 keys moves eq walked)
end FjordLeaf1x17
namespace FjordLeaf1x18
def keys : List Nat := [14412857329340941387, 1195004478046752244811, 2375596098764163548235, 4736779340198986155083, 9459145823068631368779, 10639737443786042672203, 11820329064503453975627, 14181512305938276582475, 28348611754547212223563, 29529203375264623526987, 30709794995982034830411, 33070978237416857437259, 37793344720286502650955, 40154527961721325257803, 42515711203156147864651, 47238077686025793078347, 49599260927460615685195, 51960444168895438292043, 66127543617504373933131, 70849910100374019146827, 75572276583243664360523, 76752868203961075663947, 80294643066113309574219, 85017009548982954787915, 86197601169700366091339, 89739376031852600001611, 103906475480461535642699, 108628841963331180856395, 113351208446200826070091, 118073574929070471283787, 122795941411940116497483, 127518307894809761711179, 141685407343418697352267, 146407773826288342565963, 151130140309157987779659, 153491323550592810386507, 155852506792027632993355, 188909072172115149489227, 191270255413549972096075, 193631438654984794702923, 226688004035072311198795, 231410370517941956412491, 264466935898029472908363, 269189302380899118122059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 190 (v := 14412857329340941387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 18 (v := 1195004478046752244811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 60 (v := 2375596098764163548235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 152 (v := 4736779340198986155083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 104 (v := 9459145823068631368779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 170 (v := 10639737443786042672203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 116 (v := 11820329064503453975627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 177 (v := 14181512305938276582475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 181 (v := 28348611754547212223563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 139 (v := 29529203375264623526987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 20 (v := 30709794995982034830411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 83 (v := 33070978237416857437259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 126 (v := 37793344720286502650955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 77 (v := 40154527961721325257803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 38 (v := 42515711203156147864651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 92 (v := 47238077686025793078347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 34 (v := 49599260927460615685195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 133 (v := 51960444168895438292043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 177 (v := 66127543617504373933131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 121 (v := 70849910100374019146827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 147 (v := 75572276583243664360523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 47 (v := 76752868203961075663947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 101 (v := 80294643066113309574219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 63 (v := 85017009548982954787915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 20 (v := 86197601169700366091339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 100 (v := 89739376031852600001611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 135 (v := 103906475480461535642699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 174 (v := 108628841963331180856395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 1 (v := 113351208446200826070091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 42 (v := 118073574929070471283787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 187 (v := 122795941411940116497483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 182 (v := 127518307894809761711179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 176 (v := 141685407343418697352267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 47 (v := 146407773826288342565963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 84 (v := 151130140309157987779659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 67 (v := 153491323550592810386507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 23 (v := 155852506792027632993355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 90 (v := 188909072172115149489227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 152 (v := 191270255413549972096075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 67 (v := 193631438654984794702923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 42 (v := 226688004035072311198795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 182 (v := 231410370517941956412491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 145 (v := 264466935898029472908363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 6 (v := 269189302380899118122059) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10), (11, 12)]), (992, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 14412857329340941387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14412857329340941387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14412857329340941387 keys moves eq walked)
end FjordLeaf1x18
