import Batch007
import Batch008
import Batch009
import Batch012
import Batch016
import Batch017
import Batch028
import Batch033
import Batch034
import Batch039
import Batch046
import Batch051
import Batch052
import Batch054
import Batch056
import Batch062
import Batch065
import Batch067
import Batch070
import Batch075
import Batch076
import Batch080
import Batch086
import Batch089
import Batch091
import Batch093
import Batch097
import Batch098
import Batch101
import Batch105
import Batch106
import Batch107
import Batch108
import Batch109
import Batch116
import Batch130
import Batch139
import Batch167
import Batch168
import Batch169
import Batch171
import Batch173
import Batch177
import Batch181
import Batch182
import Batch184
import Batch186
import Batch188
import Batch189
import Batch190
import Batch191
import Batch192
import Batch215
import Batch219
import Batch222
import Batch235
import Batch236
import Batch237
import Batch241
import Batch245
import Batch248
import Batch249
import Batch250
import Batch253
import Batch256
import Batch257
import Batch259
import Batch261
import Batch262
import Batch263
import Batch264
import Batch267
import Batch268
import Batch270
import Batch271
import Batch277
import Batch278
import Batch279
import Batch285
import Batch291
import Batch295
import Batch307
import Batch309
import Batch312
import Batch313
import Batch315
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x30
def keys : List Nat := [20761756187962573899, 4743128239057607787595, 9465494721927253001291, 18910227687666543428683, 28354960653405833856075, 75578625482102285993035, 80300991964971931206731, 85023358447841576420427, 151136489208016609412171, 160581222173755899839563, 170025955139495190266955, 179470688105234480694347, 226694352933930932831307, 236139085899670223258699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 76 (v := 20761756187962573899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 127 (v := 4743128239057607787595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 68 (v := 9465494721927253001291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 73 (v := 18910227687666543428683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 121 (v := 28354960653405833856075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 185 (v := 75578625482102285993035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 49 (v := 80300991964971931206731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 160 (v := 85023358447841576420427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 142 (v := 151136489208016609412171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 149 (v := 160581222173755899839563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 128 (v := 170025955139495190266955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 37 (v := 179470688105234480694347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 61 (v := 226694352933930932831307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 26 (v := 236139085899670223258699) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (1216, [(11, 12)])]
theorem walked : RowMask.check 20761756187962573899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20761756187962573899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20761756187962573899 keys moves eq walked)
end EmberLeaf4x30
namespace EmberLeaf4x31
def keys : List Nat := [23067599197176267851, 9467800564936466695243, 18912533530675757122635, 75580931325111499686987, 85025664290850790114379, 151138795051025823106123, 170028260982504403960907, 226696658776940146525259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 163 (v := 23067599197176267851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 146 (v := 9467800564936466695243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 142 (v := 18912533530675757122635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 77 (v := 75580931325111499686987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 17 (v := 85025664290850790114379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 32 (v := 151138795051025823106123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 0 (v := 170028260982504403960907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 141 (v := 226696658776940146525259) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(384, [(11, 12)])]
theorem walked : RowMask.check 23067599197176267851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23067599197176267851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23067599197176267851 keys moves eq walked)
end EmberLeaf4x31
namespace EmberLeaf4x32
def keys : List Nat := [23355829573327979595, 613651639932033631307, 1203947450290739283019, 3565130691725561889867, 4745722312442973193291, 5926313933160384496715, 8287497174595207103563, 9468088795312618406987, 10058384605671324058699, 10648680416030029710411, 13009863657464852317259, 14190455278182263620683, 15371046898899674924107, 17732230140334497530955, 18912821761051908834379, 20093413381769320137803, 23635188243921554048075, 24815779864638965351499, 28357554726791199261771, 29538146347508610565195, 33079921209660844475467, 34260512830378255778891, 75581219555487651398731, 76171515365846357050443, 76761811176205062702155, 79122994417639885309003, 80303586038357296612427, 81484177659074707915851, 83845360900509530522699, 85025952521226941826123, 85616248331585647477835, 86206544141944353129547, 88567727383379175736395, 151139083281401974817867, 152319674902119386121291, 155861449764271620031563, 157042041384989031334987, 170028549212880555672651, 171209140833597966976075, 226696947007316298237003, 227877538628033709540427, 231419313490185943450699, 232599905110903354754123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 183 (v := 23355829573327979595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 154 (v := 613651639932033631307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 158 (v := 1203947450290739283019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 29 (v := 3565130691725561889867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 189 (v := 4745722312442973193291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 3 (v := 5926313933160384496715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 22 (v := 8287497174595207103563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 159 (v := 9468088795312618406987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 79 (v := 10058384605671324058699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 62 (v := 10648680416030029710411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 128 (v := 13009863657464852317259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 103 (v := 14190455278182263620683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 91 (v := 15371046898899674924107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 80 (v := 17732230140334497530955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 162 (v := 18912821761051908834379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 101 (v := 20093413381769320137803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 21 (v := 23635188243921554048075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 67 (v := 24815779864638965351499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 177 (v := 28357554726791199261771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 7 (v := 29538146347508610565195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 167 (v := 33079921209660844475467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 15 (v := 34260512830378255778891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 96 (v := 75581219555487651398731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 86 (v := 76171515365846357050443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 115 (v := 76761811176205062702155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 39 (v := 79122994417639885309003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 109 (v := 80303586038357296612427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 83 (v := 81484177659074707915851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 88 (v := 83845360900509530522699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 25 (v := 85025952521226941826123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 107 (v := 85616248331585647477835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 53 (v := 86206544141944353129547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 115 (v := 88567727383379175736395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 52 (v := 151139083281401974817867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 45 (v := 152319674902119386121291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 150 (v := 155861449764271620031563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 141 (v := 157042041384989031334987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 20 (v := 170028549212880555672651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 41 (v := 171209140833597966976075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 159 (v := 226696947007316298237003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 11 (v := 227877538628033709540427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 89 (v := 231419313490185943450699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 5 (v := 232599905110903354754123) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5)]), (152, [(11, 12)]), (160, [(4, 5)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5)]), (288, [(4, 5)]), (304, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (352, [(4, 5)]), (368, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (416, [(4, 5)]), (432, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (480, [(4, 5)]), (496, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (1048, [(11, 12)]), (1056, [(4, 5)]), (1064, [(11, 12)]), (1080, [(11, 12)]), (1120, [(4, 5)]), (1176, [(11, 12)]), (1184, [(4, 5)]), (1192, [(11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5)]), (2096, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2144, [(4, 5)]), (2160, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2336, [(4, 5)]), (2352, [(0, 8), (1, 9), (2, 12), (4, 9), (5, 10), (6, 11), (7, 9), (8, 10), (9, 10), (10, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(4, 5)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (3104, [(4, 5)]), (3120, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (3168, [(4, 5)]), (3184, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 23355829573327979595 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23355829573327979595) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23355829573327979595 keys moves eq walked)
end EmberLeaf4x32
namespace EmberLeaf4x33
def keys : List Nat := [36902657252458431563, 75594766383166781850699, 151152630109081105269835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 180 (v := 36902657252458431563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 63 (v := 75594766383166781850699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 33 (v := 151152630109081105269835) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36902657252458431563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36902657252458431563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36902657252458431563 keys moves eq walked)
end EmberLeaf4x33
namespace EmberLeaf4x34
def keys : List Nat := [37190887628610143307, 627486697987315795019, 1217782508346021446731, 3578965749780844053579, 4759557370498255357003, 5940148991215666660427, 8301332232650489267275, 9481923853367900570699, 10662515474085311874123, 13023698715520134480971, 14204290336237545784395, 15384881956954957087819, 17746065198389779694667, 18926656819107190998091, 20107248439824602301515, 22468431681259424908363, 23649023301976836211787, 24829614922694247515211, 27190798164129070122059, 28371389784846481425483, 29551981405563892728907, 31913164646998715335755, 33093756267716126639179, 34274347888433537942603, 36635531129868360549451, 37816122750585771852875, 42538489233455417066571, 47260855716325062280267, 75595054613542933562443, 76185350423901639214155, 76775646234260344865867, 79136829475695167472715, 80317421096412578776139, 81498012717129990079563, 83859195958564812686411, 85039787579282223989835, 86220379199999635293259, 88581562441434457900107, 113373986476500095272011, 118096352959369740485707, 122818719442239385699403, 151152918339457256981579, 152333509960174668285003, 154694693201609490891851, 155875284822326902195275, 157055876443044313498699, 159417059684479136105547, 160597651305196547408971, 161778242925913958712395, 164139426167348781319243, 165320017788066192622667, 166500609408783603926091, 168861792650218426532939, 170042384270935837836363, 171222975891653249139787, 173584159133088071746635, 179487117236675128263755, 180667708857392539567179, 183028892098827362174027, 188931850202414418691147, 193654216685284063904843, 198376583168153709118539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 17 (v := 37190887628610143307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 179 (v := 627486697987315795019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 21 (v := 1217782508346021446731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 65 (v := 3578965749780844053579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 112 (v := 4759557370498255357003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 36 (v := 5940148991215666660427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 44 (v := 8301332232650489267275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 82 (v := 9481923853367900570699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 90 (v := 10662515474085311874123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 147 (v := 13023698715520134480971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 159 (v := 14204290336237545784395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 103 (v := 15384881956954957087819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 84 (v := 17746065198389779694667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 106 (v := 18926656819107190998091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 137 (v := 20107248439824602301515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 32 (v := 22468431681259424908363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 94 (v := 23649023301976836211787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 87 (v := 24829614922694247515211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 152 (v := 27190798164129070122059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 93 (v := 28371389784846481425483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 27 (v := 29551981405563892728907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 26 (v := 31913164646998715335755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 18 (v := 33093756267716126639179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 25 (v := 34274347888433537942603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 154 (v := 36635531129868360549451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 171 (v := 37816122750585771852875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 103 (v := 42538489233455417066571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 184 (v := 47260855716325062280267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 77 (v := 75595054613542933562443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 93 (v := 76185350423901639214155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 138 (v := 76775646234260344865867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 44 (v := 79136829475695167472715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 14 (v := 80317421096412578776139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 99 (v := 81498012717129990079563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 93 (v := 83859195958564812686411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 97 (v := 85039787579282223989835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 59 (v := 86220379199999635293259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 116 (v := 88581562441434457900107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 6 (v := 113373986476500095272011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 148 (v := 118096352959369740485707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 99 (v := 122818719442239385699403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 62 (v := 151152918339457256981579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 69 (v := 152333509960174668285003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 97 (v := 154694693201609490891851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 17 (v := 155875284822326902195275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 159 (v := 157055876443044313498699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 39 (v := 159417059684479136105547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 63 (v := 160597651305196547408971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 9 (v := 161778242925913958712395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 29 (v := 164139426167348781319243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 125 (v := 165320017788066192622667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 51 (v := 166500609408783603926091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 28 (v := 168861792650218426532939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 81 (v := 170042384270935837836363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 49 (v := 171222975891653249139787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 167 (v := 173584159133088071746635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 91 (v := 179487117236675128263755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 86 (v := 180667708857392539567179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 98 (v := 183028892098827362174027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 179 (v := 188931850202414418691147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 107 (v := 193654216685284063904843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 39 (v := 198376583168153709118539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5)]), (136, [(11, 12)]), (152, [(11, 12)]), (160, [(4, 5)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5)]), (288, [(4, 5)]), (352, [(4, 5)]), (416, [(4, 5)]), (480, [(4, 5)]), (520, [(11, 12)]), (648, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1056, [(4, 5)]), (1064, [(11, 12)]), (1080, [(11, 12)]), (1120, [(4, 5)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1184, [(4, 5)]), (1192, [(11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5)]), (2144, [(4, 5)]), (2208, [(4, 5)]), (2272, [(4, 5)]), (2336, [(4, 5)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(4, 5)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2464, [(4, 5)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2512, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(4, 5)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 37190887628610143307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37190887628610143307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37190887628610143307 keys moves eq walked)
end EmberLeaf4x34
