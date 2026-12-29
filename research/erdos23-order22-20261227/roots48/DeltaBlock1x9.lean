import Batch003
import Batch004
import Batch014
import Batch015
import Batch020
import Batch021
import Batch027
import Batch048
import Batch049
import Batch055
import Batch058
import Batch059
import Batch062
import Batch072
import Batch073
import Batch079
import Batch082
import Batch083
import Batch085
import Batch095
import Batch096
import Batch100
import Batch102
import Batch112
import Batch113
import Batch122
import Batch137
import Batch142
import Batch164
import Batch165
import Batch172
import Batch175
import Batch177
import Batch187
import Batch190
import Batch191
import Batch196
import Batch200
import Batch201
import Batch202
import Batch206
import Batch208
import Batch212
import Batch213
import Batch216
import Batch217
import Batch221
import Batch223
import Batch231
import Batch232
import Batch233
import Batch242
import Batch255
import Batch259
import Batch266
import Batch270
import Batch283
import Batch284
import Batch288
import Batch294
import Batch296
import Batch304
import Batch305
import Batch309
import Batch314
import Batch315
import Batch317
import Batch319
import Batch323
import Batch324
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf1x5
def keys : List Nat := [5188447488803013707, 1185780068206214317131, 2366371688923625620555, 9449921413228093441099, 10630513033945504744523, 11811104654662916047947, 18894654378967383868491, 20075245999684795171915, 21255837620402206475339, 28339387344706674295883, 30700570586141496902731, 37784120310445964723275, 40145303551880787330123, 47228853276185255150667, 49590036517620077757515, 75563052173403126432843, 76743643794120537736267, 77924235414837949039691, 85007785139142416860235, 87368968380577239467083, 94452518104881707287627, 95633109725599118591051, 96813701346316529894475, 103897251070620997715019, 106258434312055820321867, 113341984036360288142411, 115703167277795110749259, 122786717002099578569803, 125147900243534401176651, 151120915899317449851979, 153482099140752272458827, 170010381830796030706763, 172371565072230853313611, 188899847762274611561547, 191261031003709434168395, 226678779625231773271115, 229039962866666595877963, 245568245556710354125899, 247929428798145176732747, 264457711488188934980683, 266818894729623757587531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 46 (v := 5188447488803013707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 170 (v := 1185780068206214317131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 95 (v := 2366371688923625620555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 150 (v := 9449921413228093441099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 62 (v := 10630513033945504744523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 81 (v := 11811104654662916047947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 127 (v := 18894654378967383868491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 108 (v := 20075245999684795171915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 71 (v := 21255837620402206475339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 139 (v := 28339387344706674295883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 96 (v := 30700570586141496902731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 47 (v := 37784120310445964723275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 58 (v := 40145303551880787330123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 18 (v := 47228853276185255150667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 117 (v := 49590036517620077757515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 102 (v := 75563052173403126432843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 89 (v := 76743643794120537736267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 3 (v := 77924235414837949039691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 112 (v := 85007785139142416860235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 166 (v := 87368968380577239467083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 59 (v := 94452518104881707287627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 21 (v := 95633109725599118591051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 36 (v := 96813701346316529894475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 52 (v := 103897251070620997715019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 171 (v := 106258434312055820321867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 74 (v := 113341984036360288142411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 188 (v := 115703167277795110749259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 68 (v := 122786717002099578569803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 58 (v := 125147900243534401176651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 160 (v := 151120915899317449851979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 116 (v := 153482099140752272458827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 53 (v := 170010381830796030706763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 172 (v := 172371565072230853313611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 33 (v := 188899847762274611561547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 71 (v := 191261031003709434168395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 12 (v := 226678779625231773271115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 85 (v := 229039962866666595877963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 148 (v := 245568245556710354125899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 40 (v := 247929428798145176732747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 78 (v := 264457711488188934980683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 23 (v := 266818894729623757587531) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (304, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1328, [(11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 5188447488803013707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5188447488803013707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5188447488803013707 keys moves eq walked)
end DeltaLeaf1x5
namespace DeltaLeaf1x6
def keys : List Nat := [5764908241106437195, 2366948149675929044043, 9450497873980396864587, 11811681115415219471435, 18895230839719687291979, 21256414081154509898827, 28339963805458977719371, 37784696771198268146763, 40145880012633090753611, 47229429736937558574155, 75563628634155429856331, 77924811875590252463179, 85008361599894720283723, 94453094565634010711115, 96814277807068833317963, 103897827531373301138507, 113342560497112591565899, 115703743738547414172747, 122787293462851881993291, 151121492360069753275467, 170010958291548334130251, 188900424223026914985035, 226679356085984076694603, 245568822017462657549387, 264458287948941238404171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 77 (v := 5764908241106437195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 126 (v := 2366948149675929044043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 176 (v := 9450497873980396864587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 106 (v := 11811681115415219471435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 157 (v := 18895230839719687291979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 100 (v := 21256414081154509898827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 162 (v := 28339963805458977719371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 76 (v := 37784696771198268146763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 78 (v := 40145880012633090753611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 42 (v := 47229429736937558574155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 131 (v := 75563628634155429856331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 17 (v := 77924811875590252463179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 130 (v := 85008361599894720283723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 77 (v := 94453094565634010711115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 44 (v := 96814277807068833317963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 63 (v := 103897827531373301138507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 93 (v := 113342560497112591565899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 190 (v := 115703743738547414172747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 81 (v := 122787293462851881993291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 191 (v := 151121492360069753275467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 83 (v := 170010958291548334130251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 62 (v := 188900424223026914985035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 39 (v := 226679356085984076694603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 164 (v := 245568822017462657549387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 93 (v := 264458287948941238404171) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(416, [(11, 12)]), (672, [(11, 12)]), (1184, [(11, 12)]), (1440, [(11, 12)]), (1696, [(11, 12)])]
theorem walked : RowMask.check 5764908241106437195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5764908241106437195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5764908241106437195 keys moves eq walked)
end DeltaLeaf1x6
namespace DeltaLeaf1x7
def keys : List Nat := [6341368993409860683, 1186932989710821164107, 2367524610428232467531, 3548116231145643770955, 9451074334732700288075, 10631665955450111591499, 11812257576167522894923, 12992849196884934198347, 18895807300471990715467, 20076398921189402018891, 21256990541906813322315, 22437582162624224625739, 28340540266211281142859, 29521131886928692446283, 30701723507646103749707, 37785273231950571570251, 40146456473385394177099, 47230006197689861997643, 49591189439124684604491, 75564205094907733279819, 76744796715625144583243, 77925388336342555886667, 79105979957059967190091, 85008938060647023707211, 86189529681364435010635, 87370121302081846314059, 94453671026386314134603, 95634262647103725438027, 96814854267821136741451, 97995445888538548044875, 103898403992125604561995, 105078995612843015865419, 106259587233560427168843, 113343136957864894989387, 115704320199299717596235, 122787869923604185416779, 125149053165039008023627, 151122068820822056698955, 170011534752300637553739, 188901000683779218408523, 226679932546736380118091, 245569398478214960972875, 264458864409693541827659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 123 (v := 6341368993409860683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 19 (v := 1186932989710821164107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 172 (v := 2367524610428232467531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 33 (v := 3548116231145643770955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 13 (v := 9451074334732700288075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 91 (v := 10631665955450111591499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 135 (v := 11812257576167522894923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 33 (v := 12992849196884934198347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 10 (v := 18895807300471990715467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 137 (v := 20076398921189402018891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 140 (v := 21256990541906813322315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 133 (v := 22437582162624224625739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 186 (v := 28340540266211281142859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 95 (v := 29521131886928692446283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 118 (v := 30701723507646103749707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 118 (v := 37785273231950571570251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 110 (v := 40146456473385394177099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 66 (v := 47230006197689861997643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 135 (v := 49591189439124684604491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 170 (v := 75564205094907733279819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 113 (v := 76744796715625144583243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 31 (v := 77925388336342555886667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 14 (v := 79105979957059967190091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 144 (v := 85008938060647023707211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 178 (v := 86189529681364435010635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 172 (v := 87370121302081846314059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 107 (v := 94453671026386314134603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 32 (v := 95634262647103725438027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 52 (v := 96814854267821136741451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 10 (v := 97995445888538548044875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 73 (v := 103898403992125604561995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 83 (v := 105078995612843015865419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 173 (v := 106259587233560427168843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 117 (v := 113343136957864894989387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 2 (v := 115704320199299717596235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 93 (v := 122787869923604185416779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 60 (v := 125149053165039008023627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 44 (v := 151122068820822056698955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 128 (v := 170011534752300637553739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 103 (v := 188901000683779218408523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 73 (v := 226679932546736380118091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 190 (v := 245569398478214960972875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 113 (v := 264458864409693541827659) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(432, [(11, 12)]), (1200, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 6341368993409860683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6341368993409860683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6341368993409860683 keys moves eq walked)
end DeltaLeaf1x7
namespace DeltaLeaf1x8
def keys : List Nat := [9223672754926978123, 18898689604233507832907, 37788155535712088687691, 75567087398669250397259, 113346019261626412106827, 151124951124583573816395, 188903882987540735525963, 226682814850497897235531, 264461746713455058945099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 57 (v := 9223672754926978123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 131 (v := 18898689604233507832907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 25 (v := 37788155535712088687691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 74 (v := 75567087398669250397259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 186 (v := 113346019261626412106827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 159 (v := 151124951124583573816395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 7 (v := 188903882987540735525963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 168 (v := 226682814850497897235531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 169 (v := 264461746713455058945099) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9223672754926978123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9223672754926978123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9223672754926978123 keys moves eq walked)
end DeltaLeaf1x8
namespace DeltaLeaf1x9
def keys : List Nat := [9800133507230401611, 1190391754224641705035, 2370983374942053008459, 9454533099246520829003, 11815716340681343435851, 18899266064985811256395, 20079857685703222559819, 21260449306420633863243, 28343999030725101683787, 30705182272159924290635, 37788731996464392111179, 40149915237899214718027, 47233464962203682538571, 49594648203638505145419, 75567663859421553820747, 76748255480138965124171, 77928847100856376427595, 85012396825160844248139, 87373580066595666854987, 94457129790900134675531, 96818313032334957282379, 103901862756639425102923, 106263045998074247709771, 113346595722378715530315, 115707778963813538137163, 122791328688118005957707, 125152511929552828564555, 151125527585335877239883, 153486710826770699846731, 160570260551075167667275, 162931443792509990274123, 188904459448293038949451, 191265642689727861556299, 198349192414032329376843, 200710375655467151983691, 226683391311250200659019, 229044574552685023265867, 236128124276989491086411, 238489307518424313693259, 264462323174207362368587, 266823506415642184975435, 273907056139946652795979, 276268239381381475402827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 124 (v := 9800133507230401611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 100 (v := 1190391754224641705035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 79 (v := 2370983374942053008459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 94 (v := 9454533099246520829003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 1 (v := 11815716340681343435851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 178 (v := 18899266064985811256395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 189 (v := 20079857685703222559819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 30 (v := 21260449306420633863243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 57 (v := 28343999030725101683787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 156 (v := 30705182272159924290635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 87 (v := 37788731996464392111179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 169 (v := 40149915237899214718027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 130 (v := 47233464962203682538571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 170 (v := 49594648203638505145419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 130 (v := 75567663859421553820747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 162 (v := 76748255480138965124171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 76 (v := 77928847100856376427595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 184 (v := 85012396825160844248139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 183 (v := 87373580066595666854987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 185 (v := 94457129790900134675531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 83 (v := 96818313032334957282379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 102 (v := 103901862756639425102923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 178 (v := 106263045998074247709771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 31 (v := 113346595722378715530315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 13 (v := 115707778963813538137163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 125 (v := 122791328688118005957707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 63 (v := 125152511929552828564555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 32 (v := 151125527585335877239883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 190 (v := 153486710826770699846731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 91 (v := 160570260551075167667275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 181 (v := 162931443792509990274123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 68 (v := 188904459448293038949451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 115 (v := 191265642689727861556299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 111 (v := 198349192414032329376843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 56 (v := 200710375655467151983691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 31 (v := 226683391311250200659019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 118 (v := 229044574552685023265867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 114 (v := 236128124276989491086411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 142 (v := 238489307518424313693259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 9 (v := 264462323174207362368587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 25 (v := 266823506415642184975435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 151 (v := 273907056139946652795979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 1 (v := 276268239381381475402827) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (304, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1296, [(11, 12)]), (1328, [(11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 9800133507230401611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9800133507230401611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9800133507230401611 keys moves eq walked)
end DeltaLeaf1x9
