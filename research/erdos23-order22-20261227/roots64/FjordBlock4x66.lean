import Batch011
import Batch013
import Batch017
import Batch025
import Batch028
import Batch036
import Batch039
import Batch044
import Batch046
import Batch053
import Batch054
import Batch056
import Batch061
import Batch062
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch099
import Batch101
import Batch104
import Batch105
import Batch118
import Batch119
import Batch125
import Batch131
import Batch135
import Batch140
import Batch144
import Batch170
import Batch171
import Batch174
import Batch183
import Batch184
import Batch190
import Batch191
import Batch199
import Batch200
import Batch204
import Batch205
import Batch208
import Batch216
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch258
import Batch269
import Batch270
import Batch271
import Batch273
import Batch274
import Batch278
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x64
def keys : List Nat := [57647360837010523211, 9502380326576300950603, 18947113292315591377995, 28391846258054881805387, 37836579223794172232779, 47281312189533462660171, 75615511086751333942347, 85060244052490624369739, 94504977018229914797131, 103949709983969205224523, 113394442949708495651915, 151173374812665657361483, 160618107778404947788875, 170062840744144238216267, 179507573709883528643659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 45 (v := 57647360837010523211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 155 (v := 9502380326576300950603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 9 (v := 18947113292315591377995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 113 (v := 28391846258054881805387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 104 (v := 37836579223794172232779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 163 (v := 47281312189533462660171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 183 (v := 75615511086751333942347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 63 (v := 85060244052490624369739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 111 (v := 94504977018229914797131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 31 (v := 103949709983969205224523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 25 (v := 113394442949708495651915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 73 (v := 151173374812665657361483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 50 (v := 160618107778404947788875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 80 (v := 170062840744144238216267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 2 (v := 179507573709883528643659) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12)]), (192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(0, 2), (1, 6), (2, 9), (3, 10), (4, 9), (5, 7), (6, 11), (7, 12), (8, 11), (9, 10), (11, 12)]), (1664, [(0, 2), (1, 9), (2, 10), (3, 6), (4, 10), (5, 7), (6, 11), (7, 12), (8, 9), (9, 11), (11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 57647360837010523211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57647360837010523211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57647360837010523211 keys moves eq walked)
end FjordLeaf4x64
namespace FjordLeaf4x65
def keys : List Nat := [59953203846224217163, 9504686169585514644555, 18949419135324805071947, 37838885066803385926731, 47283618032542676354123, 75617816929760547636299, 85062549895499838063691, 94507282861239128491083, 113396748792717709345867, 151175680655674871055435, 170065146587153451910219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 78 (v := 59953203846224217163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 183 (v := 9504686169585514644555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 33 (v := 18949419135324805071947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 124 (v := 37838885066803385926731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 180 (v := 47283618032542676354123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 10 (v := 75617816929760547636299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 75 (v := 85062549895499838063691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 123 (v := 94507282861239128491083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 34 (v := 113396748792717709345867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 103 (v := 151175680655674871055435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 101 (v := 170065146587153451910219) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1408, [(11, 12)]), (1664, [(0, 2), (1, 7), (2, 9), (3, 10), (4, 9), (5, 6), (6, 11), (7, 12), (8, 12), (9, 10)])]
theorem walked : RowMask.check 59953203846224217163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59953203846224217163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59953203846224217163 keys moves eq walked)
end FjordLeaf4x65
namespace FjordLeaf4x66
def keys : List Nat := [60241434222375928907, 650537244581081580619, 1240833054939787232331, 2421424675657198535755, 3602016296374609839179, 4782607917092021142603, 5963199537809432446027, 7143791158526843749451, 8324382779244255052875, 9504974399961666356299, 10095270210320372008011, 10685566020679077659723, 11866157641396488963147, 13046749262113900266571, 18949707365700956783691, 20130298986418368087115, 21310890607135779390539, 22491482227853190693963, 23672073848570601997387, 24852665469288013300811, 26033257090005424604235, 27213848710722835907659, 28394440331440247211083, 29575031952157658514507, 30755623572875069817931, 31936215193592481121355, 37839173297179537638475, 38429469107538243290187, 40200356538614360245323, 42561539780049182852171, 44922723021484005459019, 47283906262918828065867, 49645089504353650672715, 75618105160136699348043, 76208400970495404999755, 76798696780854110651467, 80340471643006344561739, 81521063263723755865163, 85062838125875989775435, 85653133936234695427147, 86243429746593401078859, 94507571091615280202827, 95688162712332691506251, 99229937574484925416523, 100410529195202336719947, 103952304057354570630219, 105132895678071981933643, 113397037023093861057611, 151175968886051022767179, 152356560506768434070603, 153537152127485845374027, 154717743748203256677451, 155898335368920667980875, 157078926989638079284299, 158259518610355490587723, 159440110231072901891147, 170065434817529603621963, 171246026438247014925387, 172426618058964426228811, 173607209679681837532235, 174787801300399248835659, 177148984541834071442507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 88 (v := 60241434222375928907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 18 (v := 650537244581081580619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 189 (v := 1240833054939787232331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 40 (v := 2421424675657198535755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 113 (v := 3602016296374609839179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 12 (v := 4782607917092021142603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 121 (v := 5963199537809432446027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 76 (v := 7143791158526843749451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 72 (v := 8324382779244255052875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 1 (v := 9504974399961666356299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 90 (v := 10095270210320372008011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 164 (v := 10685566020679077659723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 91 (v := 11866157641396488963147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 172 (v := 13046749262113900266571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 43 (v := 18949707365700956783691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 28 (v := 20130298986418368087115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 37 (v := 21310890607135779390539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 51 (v := 22491482227853190693963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 43 (v := 23672073848570601997387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 115 (v := 24852665469288013300811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 86 (v := 26033257090005424604235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 161 (v := 27213848710722835907659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 132 (v := 28394440331440247211083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 78 (v := 29575031952157658514507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 69 (v := 30755623572875069817931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 46 (v := 31936215193592481121355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 131 (v := 37839173297179537638475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 139 (v := 38429469107538243290187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 35 (v := 40200356538614360245323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 91 (v := 42561539780049182852171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 7 (v := 44922723021484005459019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 186 (v := 47283906262918828065867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 73 (v := 49645089504353650672715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 15 (v := 75618105160136699348043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 107 (v := 76208400970495404999755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 64 (v := 76798696780854110651467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 10 (v := 80340471643006344561739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 152 (v := 81521063263723755865163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 80 (v := 85062838125875989775435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 116 (v := 85653133936234695427147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 111 (v := 86243429746593401078859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 127 (v := 94507571091615280202827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 164 (v := 95688162712332691506251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 88 (v := 99229937574484925416523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 11 (v := 100410529195202336719947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 36 (v := 103952304057354570630219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 145 (v := 105132895678071981933643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 40 (v := 113397037023093861057611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 113 (v := 151175968886051022767179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 91 (v := 152356560506768434070603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 124 (v := 153537152127485845374027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 112 (v := 154717743748203256677451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 149 (v := 155898335368920667980875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 169 (v := 157078926989638079284299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 117 (v := 158259518610355490587723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 47 (v := 159440110231072901891147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 111 (v := 170065434817529603621963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 56 (v := 171246026438247014925387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 123 (v := 172426618058964426228811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 171 (v := 173607209679681837532235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 170 (v := 174787801300399248835659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 175 (v := 177148984541834071442507) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 12), (8, 12), (9, 11), (10, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (448, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 12), (8, 12), (9, 11), (10, 11)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(11, 12)]), (648, [(0, 9), (1, 11), (3, 12), (5, 8), (6, 7), (7, 10), (8, 12), (10, 11), (11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(0, 9), (1, 11), (3, 12), (5, 8), (6, 10), (8, 12), (10, 11), (11, 12)]), (1600, [(0, 2), (1, 9), (2, 10), (3, 6), (4, 10), (5, 7), (6, 12), (7, 11), (8, 9), (9, 12)]), (1664, [(0, 2), (1, 7), (2, 9), (3, 10), (4, 9), (5, 6), (6, 11), (7, 12), (8, 12), (9, 10)]), (1672, [(0, 2), (1, 7), (2, 9), (3, 10), (4, 9), (5, 6), (6, 11), (7, 12), (8, 12), (9, 10)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2384, [(0, 11), (1, 12), (2, 9), (4, 7), (5, 10), (6, 8), (10, 11), (11, 12)]), (2416, [(0, 11), (1, 12), (2, 3), (3, 9), (4, 7), (5, 10), (6, 8), (7, 8), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 60241434222375928907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 60241434222375928907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 60241434222375928907 keys moves eq walked)
end FjordLeaf4x66
