import Batch002
import Batch003
import Batch012
import Batch014
import Batch020
import Batch026
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch054
import Batch055
import Batch058
import Batch061
import Batch062
import Batch064
import Batch066
import Batch068
import Batch072
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch092
import Batch093
import Batch095
import Batch100
import Batch102
import Batch104
import Batch106
import Batch107
import Batch108
import Batch111
import Batch112
import Batch119
import Batch122
import Batch127
import Batch133
import Batch136
import Batch137
import Batch142
import Batch164
import Batch171
import Batch172
import Batch178
import Batch179
import Batch183
import Batch187
import Batch190
import Batch196
import Batch200
import Batch202
import Batch204
import Batch206
import Batch208
import Batch212
import Batch216
import Batch218
import Batch221
import Batch231
import Batch240
import Batch242
import Batch245
import Batch246
import Batch250
import Batch251
import Batch252
import Batch255
import Batch265
import Batch266
import Batch269
import Batch270
import Batch271
import Batch272
import Batch274
import Batch276
import Batch282
import Batch283
import Batch288
import Batch290
import Batch292
import Batch294
import Batch303
import Batch308
import Batch311
import Batch312
import Batch314
import Batch317
import Batch319
import Batch320
import Batch321
import Batch323
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x10
def keys : List Nat := [4036510872792138827, 1184628131590203442251, 2365219752307614745675, 3545811373025026049099, 4726402993742437352523, 5906994614459848655947, 7087586235177259959371, 8268177855894671262795, 9448769476612082566219, 10629361097329493869643, 11809952718046905173067, 12990544338764316476491, 18893502442351372993611, 20074094063068784297035, 21254685683786195600459, 22435277304503606903883, 28338235408090663421003, 29518827028808074724427, 30699418649525486027851, 31880010270242897331275, 37782968373829953848395, 40144151615264776455243, 42505334856699599062091, 44866518098134421668939, 47227701339569244275787, 49588884581004066882635, 75561900236787115557963, 76742491857504526861387, 80284266719656760771659, 81464858340374172075083, 85006633202526405985355, 86187224823243817288779, 94451366168265696412747, 95631957788983107716171, 103896099134004986840139, 105076690754722398143563, 113340832099744277267531, 122785565065483567694923, 151119763962701438977099, 160564496928440729404491, 170009229894180019831883, 179453962859919310259275, 188898695825658600686667, 198343428791397891114059, 226677627688615762396235, 236122360654355052823627, 245567093620094343251019, 255011826585833633678411, 264456559551572924105803, 273901292517312214533195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 130 (v := 4036510872792138827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 112 (v := 1184628131590203442251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 49 (v := 2365219752307614745675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 157 (v := 3545811373025026049099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 158 (v := 4726402993742437352523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 138 (v := 5906994614459848655947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 62 (v := 7087586235177259959371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 68 (v := 8268177855894671262795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 79 (v := 9448769476612082566219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 34 (v := 10629361097329493869643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 49 (v := 11809952718046905173067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 190 (v := 12990544338764316476491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 33 (v := 18893502442351372993611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 73 (v := 20074094063068784297035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 36 (v := 21254685683786195600459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 101 (v := 22435277304503606903883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 105 (v := 28338235408090663421003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 75 (v := 29518827028808074724427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 75 (v := 30699418649525486027851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 138 (v := 31880010270242897331275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 142 (v := 37782968373829953848395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 31 (v := 40144151615264776455243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 92 (v := 42505334856699599062091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 62 (v := 44866518098134421668939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 177 (v := 47227701339569244275787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 100 (v := 49588884581004066882635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 13 (v := 75561900236787115557963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 47 (v := 76742491857504526861387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 168 (v := 80284266719656760771659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 132 (v := 81464858340374172075083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 94 (v := 85006633202526405985355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 160 (v := 86187224823243817288779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 15 (v := 94451366168265696412747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 5 (v := 95631957788983107716171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 44 (v := 103896099134004986840139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 76 (v := 105076690754722398143563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 14 (v := 113340832099744277267531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 52 (v := 122785565065483567694923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 56 (v := 151119763962701438977099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 39 (v := 160564496928440729404491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 153 (v := 170009229894180019831883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 129 (v := 179453962859919310259275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 135 (v := 188898695825658600686667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 74 (v := 198343428791397891114059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 116 (v := 226677627688615762396235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 97 (v := 236122360654355052823627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 104 (v := 245567093620094343251019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 9 (v := 255011826585833633678411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 26 (v := 264456559551572924105803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 141 (v := 273901292517312214533195) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (240, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1600, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 4036510872792138827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4036510872792138827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4036510872792138827 keys moves eq walked)
end FjordLeaf4x10
namespace FjordLeaf4x11
def keys : List Nat := [4612971625095562315, 9449345937364385989707, 18894078903103676417099, 37783544834582257271883, 75562476697539418981451, 94451942629017999836235, 113341408560496580691019, 151120340423453742400587, 170009806354932323255371, 188899272286410904110155, 226678204149368065819723, 245567670080846646674507, 264457136012325227529291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 173 (v := 4612971625095562315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 117 (v := 9449345937364385989707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 65 (v := 18894078903103676417099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 179 (v := 37783544834582257271883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 48 (v := 75562476697539418981451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 32 (v := 94451942629017999836235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 39 (v := 113341408560496580691019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 97 (v := 151120340423453742400587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 184 (v := 170009806354932323255371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 167 (v := 188899272286410904110155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 151 (v := 226678204149368065819723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 121 (v := 245567670080846646674507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 48 (v := 264457136012325227529291) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1152, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 4612971625095562315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4612971625095562315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4612971625095562315 keys moves eq walked)
end FjordLeaf4x11
namespace FjordLeaf4x12
def keys : List Nat := [4901202001247274059, 595197012359952925771, 1185492822718658577483, 2366084443436069880907, 3546676064153481184331, 4727267684870892487755, 5907859305588303791179, 7088450926305715094603, 8269042547023126398027, 9449634167740537701451, 10039929978099243353163, 10630225788457949004875, 11810817409175360308299, 12991409029892771611723, 14172000650610182915147, 15352592271327594218571, 16533183892045005521995, 18894367133479828128843, 20074958754197239432267, 21255550374914650735691, 22436141995632062039115, 23616733616349473342539, 24797325237066884645963, 25977916857784295949387, 27158508478501707252811, 28339100099219118556235, 29519691719936529859659, 30700283340653941163083, 31880874961371352466507, 33061466582088763769931, 34242058202806175073355, 35422649823523586376779, 37783833064958408983627, 38374128875317114635339, 40145016306393231590475, 42506199547828054197323, 44867382789262876804171, 47228566030697699411019, 49589749272132522017867, 75562764927915570693195, 76153060738274276344907, 76743356548632981996619, 80285131410785215906891, 81465723031502627210315, 85007497893654861120587, 86188089514372272424011, 94452230859394151547979, 95632822480111562851403, 99174597342263796761675, 100355188962981208065099, 103896963825133441975371, 105077555445850853278795, 113341696790872732402763, 113931992601231438054475, 118064063273742377616459, 122786429756612022830155, 151120628653829894112331, 152301220274547305415755, 153481811895264716719179, 154662403515982128022603, 155842995136699539326027, 157023586757416950629451, 158204178378134361932875, 159384769998851773236299, 170010094585308474967115, 171190686206025886270539, 172371277826743297573963, 173551869447460708877387, 174732461068178120180811, 175913052688895531484235, 177093644309612942787659, 178274235930330354091083, 188899560516787055821899, 191260743758221878428747, 193621926999656701035595, 195983110241091523642443, 226678492379744217531467, 227859084000461628834891, 231400858862613862745163, 232581450483331274048587, 245567958311222798386251, 246748549931940209689675, 250290324794092443599947, 251470916414809854903371, 264457424242701379241035, 269179790725571024454731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 24 (v := 4901202001247274059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 61 (v := 595197012359952925771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 148 (v := 1185492822718658577483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 76 (v := 2366084443436069880907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 188 (v := 3546676064153481184331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 5 (v := 4727267684870892487755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 173 (v := 5907859305588303791179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 89 (v := 7088450926305715094603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 96 (v := 8269042547023126398027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 141 (v := 9449634167740537701451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 52 (v := 10039929978099243353163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 55 (v := 10630225788457949004875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 74 (v := 11810817409175360308299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 16 (v := 12991409029892771611723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 27 (v := 14172000650610182915147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 190 (v := 15352592271327594218571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 105 (v := 16533183892045005521995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 107 (v := 18894367133479828128843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 93 (v := 20074958754197239432267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 57 (v := 21255550374914650735691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 114 (v := 22436141995632062039115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 94 (v := 23616733616349473342539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 162 (v := 24797325237066884645963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 66 (v := 25977916857784295949387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 116 (v := 27158508478501707252811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 130 (v := 28339100099219118556235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 86 (v := 29519691719936529859659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 89 (v := 30700283340653941163083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 147 (v := 31880874961371352466507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 18 (v := 33061466582088763769931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 155 (v := 34242058202806175073355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 158 (v := 35422649823523586376779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 26 (v := 37783833064958408983627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 25 (v := 38374128875317114635339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 48 (v := 40145016306393231590475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 125 (v := 42506199547828054197323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 79 (v := 44867382789262876804171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 9 (v := 47228566030697699411019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 113 (v := 49589749272132522017867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 84 (v := 75562764927915570693195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 56 (v := 76153060738274276344907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 74 (v := 76743356548632981996619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 9 (v := 80285131410785215906891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 158 (v := 81465723031502627210315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 109 (v := 85007497893654861120587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 171 (v := 86188089514372272424011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 49 (v := 94452230859394151547979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 13 (v := 95632822480111562851403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 157 (v := 99174597342263796761675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 136 (v := 100355188962981208065099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 51 (v := 103896963825133441975371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 80 (v := 105077555445850853278795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 63 (v := 113341696790872732402763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 80 (v := 113931992601231438054475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 67 (v := 118064063273742377616459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 63 (v := 122786429756612022830155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 139 (v := 151120628653829894112331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 104 (v := 152301220274547305415755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 97 (v := 153481811895264716719179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 11 (v := 154662403515982128022603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 179 (v := 155842995136699539326027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 50 (v := 157023586757416950629451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 84 (v := 158204178378134361932875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 167 (v := 159384769998851773236299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 34 (v := 170010094585308474967115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 186 (v := 171190686206025886270539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 158 (v := 172371277826743297573963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 145 (v := 173551869447460708877387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 135 (v := 174732461068178120180811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 20 (v := 175913052688895531484235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 109 (v := 177093644309612942787659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 188 (v := 178274235930330354091083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 14 (v := 188899560516787055821899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 61 (v := 191260743758221878428747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 72 (v := 193621926999656701035595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 99 (v := 195983110241091523642443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 187 (v := 226678492379744217531467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 153 (v := 227859084000461628834891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 0 (v := 231400858862613862745163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 164 (v := 232581450483331274048587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 138 (v := 245567958311222798386251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 3 (v := 246748549931940209689675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 137 (v := 250290324794092443599947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 35 (v := 251470916414809854903371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 69 (v := 264457424242701379241035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 122 (v := 269179790725571024454731) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 4901202001247274059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4901202001247274059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4901202001247274059 keys moves eq walked)
end FjordLeaf4x12
