import Batch002
import Batch012
import Batch014
import Batch020
import Batch025
import Batch026
import Batch030
import Batch036
import Batch037
import Batch041
import Batch044
import Batch045
import Batch048
import Batch058
import Batch064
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
import Batch102
import Batch106
import Batch108
import Batch111
import Batch119
import Batch120
import Batch122
import Batch125
import Batch127
import Batch131
import Batch132
import Batch133
import Batch135
import Batch136
import Batch137
import Batch142
import Batch145
import Batch147
import Batch148
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch156
import Batch158
import Batch159
import Batch160
import Batch161
import Batch163
import Batch164
import Batch178
import Batch187
import Batch193
import Batch196
import Batch202
import Batch206
import Batch209
import Batch231
import Batch240
import Batch255
import Batch265
import Batch269
import Batch276
import Batch282
import Batch287
import Batch294
import Batch297
import Batch298
import Batch300
import Batch303
import Batch314
import Batch317
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x12
def keys : List Nat := [3478749653304902731, 2364661991088127509579, 4725845232522950116427, 7087028473957772723275, 9448211715392595330123, 11809394956827417936971, 14170578198262240543819, 18892944681131885757515, 21254127922566708364363, 23615311164001530971211, 28337677646871176184907, 30698860888305998791755, 33060044129740821398603, 37782410612610466612299, 40143593854045289219147, 42504777095480111825995, 47227143578349757039691, 49588326819784579646539, 51949510061219402253387, 56671876544089047467083, 59033059785523870073931, 61394243026958692680779, 66116609509828337894475, 68477792751263160501323, 70838975992697983108171, 75561342475567628321867, 80283708958437273535563, 85006075441306918749259, 89728441924176563962955, 94450808407046209176651, 99173174889915854390347, 103895541372785499604043, 108617907855655144817739, 151119206201481951741003, 160563939167221242168395, 170008672132960532595787, 179453405098699823023179, 188898138064439113450571, 198342871030178403877963, 207787603995917694305355, 217232336961656984732747, 226677069927396275160139, 236121802893135565587531, 245566535858874856014923, 255011268824614146442315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 102 (v := 3478749653304902731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 22 (v := 2364661991088127509579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 139 (v := 4725845232522950116427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 37 (v := 7087028473957772723275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 53 (v := 9448211715392595330123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 23 (v := 11809394956827417936971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 1 (v := 14170578198262240543819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 15 (v := 18892944681131885757515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 24 (v := 21254127922566708364363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 62 (v := 23615311164001530971211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 80 (v := 28337677646871176184907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 55 (v := 30698860888305998791755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 2 (v := 33060044129740821398603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 123 (v := 37782410612610466612299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 13 (v := 40143593854045289219147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 79 (v := 42504777095480111825995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 159 (v := 47227143578349757039691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 84 (v := 49588326819784579646539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 42 (v := 51949510061219402253387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 87 (v := 56671876544089047467083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 187 (v := 59033059785523870073931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 80 (v := 61394243026958692680779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 71 (v := 66116609509828337894475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 180 (v := 68477792751263160501323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 66 (v := 70838975992697983108171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 181 (v := 75561342475567628321867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 150 (v := 80283708958437273535563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 79 (v := 85006075441306918749259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 34 (v := 89728441924176563962955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 0 (v := 94450808407046209176651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 134 (v := 99173174889915854390347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 30 (v := 103895541372785499604043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 126 (v := 108617907855655144817739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 28 (v := 151119206201481951741003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 13 (v := 160563939167221242168395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 135 (v := 170008672132960532595787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 104 (v := 179453405098699823023179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 116 (v := 188898138064439113450571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 56 (v := 198342871030178403877963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 189 (v := 207787603995917694305355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 125 (v := 217232336961656984732747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 93 (v := 226677069927396275160139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 82 (v := 236121802893135565587531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 90 (v := 245566535858874856014923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 187 (v := 255011268824614146442315) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 3478749653304902731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3478749653304902731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3478749653304902731 keys moves eq walked)
end FjordLeaf5x12
namespace FjordLeaf5x13
def keys : List Nat := [3766980029456614475, 594062790388162266187, 1184358600746867917899, 2364950221464279221323, 2955246031822984873035, 3545541842181690524747, 4726133462899101828171, 5316429273257807479883, 5906725083616513131595, 7087316704333924435019, 7677612514692630086731, 8267908325051335738443, 9448499945768747041867, 11809683187203569648715, 14170866428638392255563, 16532049670073214862411, 18893232911508037469259, 20073824532225448772683, 21254416152942860076107, 22435007773660271379531, 23615599394377682682955, 24796191015095093986379, 25976782635812505289803, 27157374256529916593227, 28337965877247327896651, 30699149118682150503499, 33060332360116973110347, 35421515601551795717195, 37782698842986618324043, 38372994653345323975755, 38963290463704029627467, 40143882084421440930891, 40734177894780146582603, 41324473705138852234315, 42505065325856263537739, 43095361136214969189451, 43685656946573674841163, 44866248567291086144587, 46046840188008497448011, 47227431808725908751435, 49588615050160731358283, 51949798291595553965131, 54310981533030376571979, 56672164774465199178827, 57852756395182610482251, 59033348015900021785675, 60213939636617433089099, 61394531257334844392523, 62575122878052255695947, 63755714498769666999371, 64936306119487078302795, 66116897740204489606219, 68478080981639312213067, 70839264223074134819915, 73200447464508957426763, 75561630705943780033611, 80283997188813425247307, 85006363671683070461003, 89728730154552715674699, 94451096637422360888395, 99173463120292006102091, 103895829603161651315787, 108618196086031296529483, 151119494431858103452747, 152300086052575514756171, 160564227397597393880139, 170008960363336684307531, 171189551984054095610955, 179453693329075974734923, 188898426294815265162315, 190079017915532676465739, 198343159260554555589707, 207787892226293846017099, 208968483847011257320523, 217232625192033136444491, 226677358157772426871883, 236122091123511717299275, 245566824089251007726667, 255011557054990298154059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 124 (v := 3766980029456614475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 58 (v := 594062790388162266187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 107 (v := 1184358600746867917899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 43 (v := 2364950221464279221323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 124 (v := 2955246031822984873035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 152 (v := 3545541842181690524747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 153 (v := 4726133462899101828171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 95 (v := 5316429273257807479883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 134 (v := 5906725083616513131595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 56 (v := 7087316704333924435019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 129 (v := 7677612514692630086731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 63 (v := 8267908325051335738443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 74 (v := 9448499945768747041867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 44 (v := 11809683187203569648715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 11 (v := 14170866428638392255563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 93 (v := 16532049670073214862411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 30 (v := 18893232911508037469259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 70 (v := 20073824532225448772683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 35 (v := 21254416152942860076107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 100 (v := 22435007773660271379531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 71 (v := 23615599394377682682955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 146 (v := 24796191015095093986379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 48 (v := 25976782635812505289803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 114 (v := 27157374256529916593227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 100 (v := 28337965877247327896651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 71 (v := 30699149118682150503499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 10 (v := 33060332360116973110347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 152 (v := 35421515601551795717195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 139 (v := 37782698842986618324043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 23 (v := 38372994653345323975755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 13 (v := 38963290463704029627467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 28 (v := 40143882084421440930891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 63 (v := 40734177894780146582603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 117 (v := 41324473705138852234315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 90 (v := 42505065325856263537739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 133 (v := 43095361136214969189451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 3 (v := 43685656946573674841163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 59 (v := 44866248567291086144587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 56 (v := 46046840188008497448011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 175 (v := 47227431808725908751435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 98 (v := 49588615050160731358283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 48 (v := 51949798291595553965131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 34 (v := 54310981533030376571979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 95 (v := 56672164774465199178827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 41 (v := 57852756395182610482251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 0 (v := 59033348015900021785675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 180 (v := 60213939636617433089099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 84 (v := 61394531257334844392523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 155 (v := 62575122878052255695947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 53 (v := 63755714498769666999371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 131 (v := 64936306119487078302795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 84 (v := 66116897740204489606219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 190 (v := 68478080981639312213067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 73 (v := 70839264223074134819915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 144 (v := 73200447464508957426763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 7 (v := 75561630705943780033611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 163 (v := 80283997188813425247307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 89 (v := 85006363671683070461003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 41 (v := 89728730154552715674699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 12 (v := 94451096637422360888395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 143 (v := 99173463120292006102091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 39 (v := 103895829603161651315787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 133 (v := 108618196086031296529483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 50 (v := 151119494431858103452747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 98 (v := 152300086052575514756171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 34 (v := 160564227397597393880139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 150 (v := 170008960363336684307531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 182 (v := 171189551984054095610955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 124 (v := 179453693329075974734923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 132 (v := 188898426294815265162315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 116 (v := 190079017915532676465739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 72 (v := 198343159260554555589707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 5 (v := 207787892226293846017099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 189 (v := 208968483847011257320523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 138 (v := 217232625192033136444491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 110 (v := 226677358157772426871883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 92 (v := 236122091123511717299275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 101 (v := 245566824089251007726667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 4 (v := 255011557054990298154059) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (120, [(11, 12)]), (536, [(11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (632, [(11, 12)])]
theorem walked : RowMask.check 3766980029456614475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3766980029456614475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3766980029456614475 keys moves eq walked)
end FjordLeaf5x13
namespace FjordLeaf5x14
def keys : List Nat := [4055210405608326219, 1184646831123019629643, 2365238451840430933067, 3545830072557842236491, 4726421693275253539915, 5907013313992664843339, 7087604934710076146763, 8268196555427487450187, 9448788176144898753611, 11809971417579721360459, 14171154659014543967307, 16532337900449366574155, 18893521141884189181003, 20074112762601600484427, 21254704383319011787851, 22435296004036423091275, 23615887624753834394699, 24796479245471245698123, 25977070866188657001547, 28338254107623479608395, 30699437349058302215243, 33060620590493124822091, 35421803831927947428939, 37782987073362770035787, 38963578694080181339211, 40144170314797592642635, 41324761935515003946059, 42505353556232415249483, 43685945176949826552907, 44866536797667237856331, 47227720039102060463179, 49588903280536883070027, 51950086521971705676875, 54311269763406528283723, 56672453004841350890571, 57853044625558762193995, 59033636246276173497419, 60214227866993584800843, 61394819487710996104267, 62575411108428407407691, 63756002729145818711115, 66117185970580641317963, 68478369212015463924811, 70839552453450286531659, 73200735694885109138507, 75561918936319931745355, 80284285419189576959051, 85006651902059222172747, 89729018384928867386443, 94451384867798512600139, 99173751350668157813835, 103896117833537803027531, 108618484316407448241227, 151119782662234255164491, 160564515627973545591883, 170009248593712836019275, 179453981559452126446667, 188898714525191416874059, 198343447490930707301451, 207788180456669997728843, 217232913422409288156235, 226677646388148578583627, 236122379353887869011019, 245567112319627159438411, 255011845285366449865803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 157 (v := 4055210405608326219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 134 (v := 1184646831123019629643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 65 (v := 2365238451840430933067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 176 (v := 3545830072557842236491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 184 (v := 4726421693275253539915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 160 (v := 5907013313992664843339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 78 (v := 7087604934710076146763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 84 (v := 8268196555427487450187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 101 (v := 9448788176144898753611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 63 (v := 11809971417579721360459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 20 (v := 14171154659014543967307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 100 (v := 16532337900449366574155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 52 (v := 18893521141884189181003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 85 (v := 20074112762601600484427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 49 (v := 21254704383319011787851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 111 (v := 22435296004036423091275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 85 (v := 23615887624753834394699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 155 (v := 24796479245471245698123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 59 (v := 25977070866188657001547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 121 (v := 28338254107623479608395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 83 (v := 30699437349058302215243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 17 (v := 33060620590493124822091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 156 (v := 35421803831927947428939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 166 (v := 37782987073362770035787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 18 (v := 38963578694080181339211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 40 (v := 40144170314797592642635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 119 (v := 41324761935515003946059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 115 (v := 42505353556232415249483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 7 (v := 43685945176949826552907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 71 (v := 44866536797667237856331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 1 (v := 47227720039102060463179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 107 (v := 49588903280536883070027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 56 (v := 51950086521971705676875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 38 (v := 54311269763406528283723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 104 (v := 56672453004841350890571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 44 (v := 57853044625558762193995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 4 (v := 59033636246276173497419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 181 (v := 60214227866993584800843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 90 (v := 61394819487710996104267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 157 (v := 62575411108428407407691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 57 (v := 63756002729145818711115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 93 (v := 66117185970580641317963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 3 (v := 68478369212015463924811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 80 (v := 70839552453450286531659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 148 (v := 73200735694885109138507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 34 (v := 75561918936319931745355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 189 (v := 80284285419189576959051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 101 (v := 85006651902059222172747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 46 (v := 89729018384928867386443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 23 (v := 94451384867798512600139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 148 (v := 99173751350668157813835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 48 (v := 103896117833537803027531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 138 (v := 108618484316407448241227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 81 (v := 151119782662234255164491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 61 (v := 160564515627973545591883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 171 (v := 170009248593712836019275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 145 (v := 179453981559452126446667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 154 (v := 188898714525191416874059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 89 (v := 198343447490930707301451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 12 (v := 207788180456669997728843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 147 (v := 217232913422409288156235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 137 (v := 226677646388148578583627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 104 (v := 236122379353887869011019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 112 (v := 245567112319627159438411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 13 (v := 255011845285366449865803) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(368, [(11, 12)]), (624, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 4055210405608326219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4055210405608326219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4055210405608326219 keys moves eq walked)
end FjordLeaf5x14
