import Batch002
import Batch003
import Batch014
import Batch020
import Batch026
import Batch030
import Batch031
import Batch037
import Batch045
import Batch048
import Batch055
import Batch058
import Batch061
import Batch064
import Batch066
import Batch072
import Batch079
import Batch082
import Batch087
import Batch095
import Batch100
import Batch104
import Batch106
import Batch107
import Batch111
import Batch112
import Batch122
import Batch127
import Batch136
import Batch137
import Batch145
import Batch148
import Batch153
import Batch156
import Batch160
import Batch164
import Batch172
import Batch179
import Batch183
import Batch187
import Batch190
import Batch193
import Batch194
import Batch196
import Batch202
import Batch206
import Batch208
import Batch209
import Batch210
import Batch212
import Batch218
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch231
import Batch242
import Batch247
import Batch255
import Batch265
import Batch266
import Batch270
import Batch272
import Batch276
import Batch282
import Batch283
import Batch288
import Batch290
import Batch294
import Batch298
import Batch299
import Batch300
import Batch304
import Batch311
import Batch317
import Batch319
import Batch323
import Batch325
import Batch326
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x10
def keys : List Nat := [4036563787879318603, 1184628184505290622027, 3545811425940113228875, 4726403046657524532299, 5906994667374935835723, 8268177908809758442571, 9448769529527169745995, 10629361150244581049419, 12990544391679403656267, 14171136012396814959691, 15351727633114226263115, 28338235461005750600779, 29518827081723161904203, 31880010323157984511051, 33060601943875395814475, 34241193564592807117899, 37782968426745041028171, 42505334909614686241867, 47227701392484331455563, 51950067875353976669259, 66117167323962912310347, 70839533806832557524043, 76742491910419614041163, 81464858393289259254859, 86187224876158904468555, 90909591359028549682251, 105076690807637485323339, 109799057290507130537035, 113340832152659364447307, 118063198635529009661003, 122785565118398654874699, 127507931601268300088395, 141675031049877235729483, 146397397532746880943179, 151119764015616526156875, 160564496981355816584267, 179453962912834397439051, 188898695878573687866443, 198343428844312978293835, 217232894775791559148619, 264456559604488011285579, 273901292570227301712971, 292790758501705882567755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 131 (v := 4036563787879318603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 113 (v := 1184628184505290622027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 158 (v := 3545811425940113228875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 159 (v := 4726403046657524532299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 139 (v := 5906994667374935835723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 69 (v := 8268177908809758442571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 80 (v := 9448769529527169745995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 35 (v := 10629361150244581049419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 191 (v := 12990544391679403656267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 13 (v := 14171136012396814959691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 183 (v := 15351727633114226263115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 106 (v := 28338235461005750600779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 76 (v := 29518827081723161904203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 139 (v := 31880010323157984511051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 12 (v := 33060601943875395814475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 150 (v := 34241193564592807117899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 143 (v := 37782968426745041028171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 93 (v := 42505334909614686241867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 178 (v := 47227701392484331455563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 49 (v := 51950067875353976669259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 87 (v := 66117167323962912310347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 75 (v := 70839533806832557524043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 48 (v := 76742491910419614041163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 133 (v := 81464858393289259254859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 161 (v := 86187224876158904468555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 94 (v := 90909591359028549682251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 77 (v := 105076690807637485323339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 130 (v := 109799057290507130537035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 15 (v := 113340832152659364447307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 50 (v := 118063198635529009661003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 53 (v := 122785565118398654874699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 145 (v := 127507931601268300088395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 138 (v := 141675031049877235729483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 17 (v := 146397397532746880943179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 57 (v := 151119764015616526156875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 40 (v := 160564496981355816584267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 130 (v := 179453962912834397439051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 136 (v := 188898695878573687866443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 75 (v := 198343428844312978293835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 141 (v := 217232894775791559148619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 27 (v := 264456559604488011285579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 142 (v := 273901292570227301712971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 42 (v := 292790758501705882567755) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3072, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3328, [(7, 8)]), (3456, [(4, 5), (9, 10)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 4036563787879318603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4036563787879318603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4036563787879318603 keys moves eq walked)
end FjordLeaf1x10
namespace FjordLeaf1x11
def keys : List Nat := [4613024540182742091, 9449345990279473169483, 18894078956018763596875, 37783544887497344451659, 113341408613411667870795, 151120340476368829580363, 170009806407847410435147, 188899272339325991289931, 264457136065240314709067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 174 (v := 4613024540182742091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 118 (v := 9449345990279473169483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 66 (v := 18894078956018763596875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 180 (v := 37783544887497344451659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 40 (v := 113341408613411667870795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 98 (v := 151120340476368829580363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 185 (v := 170009806407847410435147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 168 (v := 188899272339325991289931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 49 (v := 264457136065240314709067) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1152, [(11, 12)]), (1280, [(7, 8), (11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)]), (2816, [(7, 8), (11, 12)]), (3072, [(4, 5), (9, 10)]), (3328, [(7, 8), (11, 12)]), (3840, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 4613024540182742091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4613024540182742091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4613024540182742091 keys moves eq walked)
end FjordLeaf1x11
namespace FjordLeaf1x12
def keys : List Nat := [5189485292486165579, 1185781106009897469003, 2366372726727308772427, 4727555968162131379275, 9449922451031776592971, 10630514071749187896395, 11811105692466599199819, 14172288933901421806667, 18894655416771067020363, 20075247037488478323787, 21255838658205889627211, 23617021899640712234059, 28339388382510357447755, 33061754865380002661451, 37784121348249647875147, 40145304589684470481995, 42506487831119293088843, 47228854313988938302539, 51951220796858583516235, 56673587279728228729931, 61395953762597873943627, 66118320245467519157323, 70840686728337164371019, 75563053211206809584715, 76743644831924220888139, 80285419694076454798411, 85007786176946100012107, 89730152659815745225803, 94452519142685390439499, 99174885625555035653195, 103897252108424680866891, 108619618591294326080587, 113341985074163971294283, 118064351557033616507979, 122786718039903261721675, 127509084522772906935371, 132231451005642552149067, 136953817488512197362763, 141676183971381842576459, 146398550454251487790155, 151120916937121133003851, 153482100178555955610699, 155843283419990778217547, 170010382868599713858635, 172371566110034536465483, 174732749351469359072331, 188899848800078294713419, 191261032041513117320267, 193622215282947939927115, 207789314731556875568203, 212511681214426520781899, 226678780663035456422987, 231401147145905101636683, 245568246594514037277771, 250290613077383682491467, 264457712525992618132555, 269180079008862263346251, 283347178457471198987339, 288069544940340844201035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 51 (v := 5189485292486165579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 175 (v := 1185781106009897469003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 100 (v := 2366372726727308772427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 30 (v := 4727555968162131379275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 155 (v := 9449922451031776592971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 66 (v := 10630514071749187896395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 86 (v := 11811105692466599199819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 36 (v := 14172288933901421806667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 132 (v := 18894655416771067020363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 113 (v := 20075247037488478323787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 76 (v := 21255838658205889627211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 116 (v := 23617021899640712234059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 142 (v := 28339388382510357447755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 22 (v := 33061754865380002661451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 51 (v := 37784121348249647875147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 61 (v := 40145304589684470481995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 149 (v := 42506487831119293088843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 21 (v := 47228854313988938302539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 61 (v := 51951220796858583516235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 121 (v := 56673587279728228729931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 97 (v := 61395953762597873943627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 97 (v := 66118320245467519157323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 81 (v := 70840686728337164371019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 107 (v := 75563053211206809584715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 92 (v := 76743644831924220888139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 30 (v := 80285419694076454798411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 117 (v := 85007786176946100012107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 51 (v := 89730152659815745225803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 64 (v := 94452519142685390439499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 169 (v := 99174885625555035653195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 55 (v := 103897252108424680866891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 139 (v := 108619618591294326080587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 78 (v := 113341985074163971294283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 79 (v := 118064351557033616507979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 71 (v := 122786718039903261721675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 151 (v := 127509084522772906935371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 126 (v := 132231451005642552149067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 134 (v := 136953817488512197362763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 142 (v := 141676183971381842576459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 21 (v := 146398550454251487790155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 165 (v := 151120916937121133003851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 121 (v := 153482100178555955610699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 11 (v := 155843283419990778217547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 58 (v := 170010382868599713858635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 177 (v := 172371566110034536465483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 156 (v := 174732749351469359072331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 37 (v := 188899848800078294713419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 74 (v := 191261032041513117320267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 91 (v := 193622215282947939927115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 27 (v := 207789314731556875568203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 113 (v := 212511681214426520781899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 17 (v := 226678780663035456422987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 17 (v := 231401147145905101636683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 153 (v := 245568246594514037277771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 146 (v := 250290613077383682491467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 81 (v := 264457712525992618132555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 127 (v := 269180079008862263346251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 75 (v := 283347178457471198987339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 132 (v := 288069544940340844201035) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (672, [(4, 5), (9, 10), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (800, [(4, 5), (7, 8), (9, 10), (11, 12)]), (864, [(4, 5), (9, 10), (11, 12)]), (928, [(4, 5), (9, 10), (11, 12)]), (992, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1232, [(11, 12)]), (1296, [(7, 8), (11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1488, [(11, 12)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2400, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)]), (2848, [(4, 5), (7, 8), (9, 10), (11, 12)]), (2912, [(4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 5189485292486165579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5189485292486165579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5189485292486165579 keys moves eq walked)
end FjordLeaf1x12
