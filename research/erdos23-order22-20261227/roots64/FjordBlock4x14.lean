import Batch003
import Batch012
import Batch014
import Batch015
import Batch020
import Batch025
import Batch027
import Batch031
import Batch038
import Batch041
import Batch045
import Batch048
import Batch054
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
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
import Batch112
import Batch119
import Batch122
import Batch127
import Batch133
import Batch137
import Batch141
import Batch142
import Batch164
import Batch171
import Batch172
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
import Batch223
import Batch231
import Batch242
import Batch247
import Batch251
import Batch266
import Batch270
import Batch271
import Batch272
import Batch274
import Batch283
import Batch288
import Batch290
import Batch292
import Batch304
import Batch311
import Batch317
import Batch319
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x13
def keys : List Nat := [5189432377398985803, 1185781053094810289227, 2366372673812221592651, 4727555915247044199499, 7088739156681866806347, 9449922398116689413195, 10630514018834100716619, 11811105639551512020043, 14172288880986334626891, 18894655363855979840587, 20075246984573391144011, 21255838605290802447435, 23617021846725625054283, 25978205088160447661131, 28339388329595270267979, 30700571571030092874827, 33061754812464915481675, 37784121295334560695371, 40145304536769383302219, 42506487778204205909067, 44867671019639028515915, 47228854261073851122763, 49590037502508673729611, 75563053158291722404939, 76743644779009133708363, 80285419641161367618635, 85007786124031012832331, 94452519089770303259723, 95633110710487714563147, 99174885572639948473419, 103897252055509593687115, 113341985021248884114507, 118064351504118529328203, 122786717986988174541899, 151120916884206045824075, 153482100125640868430923, 155843283367075691037771, 158204466608510513644619, 170010382815684626678859, 172371566057119449285707, 174732749298554271892555, 177093932539989094499403, 188899848747163207533643, 191261031988598030140491, 193622215230032852747339, 195983398471467675354187, 226678780610120369243211, 231401147092990014456907, 245568246541598950097995, 250290613024468595311691, 264457712473077530952779, 269180078955947176166475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 50 (v := 5189432377398985803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 174 (v := 1185781053094810289227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 99 (v := 2366372673812221592651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 29 (v := 4727555915247044199499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 110 (v := 7088739156681866806347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 154 (v := 9449922398116689413195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 65 (v := 10630514018834100716619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 85 (v := 11811105639551512020043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 35 (v := 14172288880986334626891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 131 (v := 18894655363855979840587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 112 (v := 20075246984573391144011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 75 (v := 21255838605290802447435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 115 (v := 23617021846725625054283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 81 (v := 25978205088160447661131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 141 (v := 28339388329595270267979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 98 (v := 30700571571030092874827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 21 (v := 33061754812464915481675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 50 (v := 37784121295334560695371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 60 (v := 40145304536769383302219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 148 (v := 42506487778204205909067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 90 (v := 44867671019639028515915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 20 (v := 47228854261073851122763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 118 (v := 49590037502508673729611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 106 (v := 75563053158291722404939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 91 (v := 76743644779009133708363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 29 (v := 80285419641161367618635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 116 (v := 85007786124031012832331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 63 (v := 94452519089770303259723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 23 (v := 95633110710487714563147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 168 (v := 99174885572639948473419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 54 (v := 103897252055509593687115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 77 (v := 113341985021248884114507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 78 (v := 118064351504118529328203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 70 (v := 122786717986988174541899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 164 (v := 151120916884206045824075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 120 (v := 153482100125640868430923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 10 (v := 155843283367075691037771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 105 (v := 158204466608510513644619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 57 (v := 170010382815684626678859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 176 (v := 172371566057119449285707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 155 (v := 174732749298554271892555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 124 (v := 177093932539989094499403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 36 (v := 188899848747163207533643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 73 (v := 191261031988598030140491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 90 (v := 193622215230032852747339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 109 (v := 195983398471467675354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 16 (v := 226678780610120369243211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 16 (v := 231401147092990014456907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 152 (v := 245568246541598950097995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 145 (v := 250290613024468595311691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 80 (v := 264457712473077530952779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 126 (v := 269180078955947176166475) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 5189432377398985803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5189432377398985803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5189432377398985803 keys moves eq walked)
end FjordLeaf4x13
namespace FjordLeaf4x14
def keys : List Nat := [5477662753550697547, 595773473112256349259, 1186069283470962000971, 2366660904188373304395, 2956956714547078956107, 3547252524905784607819, 4727844145623195911243, 5908435766340607214667, 7089027387058018518091, 8269619007775429821515, 9450210628492841124939, 10040506438851546776651, 10630802249210252428363, 11811393869927663731787, 12991985490645075035211, 14172577111362486338635, 15353168732079897642059, 16533760352797308945483, 18894943594232131552331, 20075535214949542855755, 21256126835666954159179, 22436718456384365462603, 23617310077101776766027, 24797901697819188069451, 25978493318536599372875, 27159084939254010676299, 28339676559971421979723, 29520268180688833283147, 30700859801406244586571, 31881451422123655889995, 33062043042841067193419, 34242634663558478496843, 35423226284275889800267, 37784409525710712407115, 38374705336069418058827, 40145592767145535013963, 42506776008580357620811, 44867959250015180227659, 47229142491450002834507, 47819438301808708486219, 49590325732884825441355, 75563341388667874116683, 76153637199026579768395, 76743933009385285420107, 80285707871537519330379, 81466299492254930633803, 85008074354407164544075, 85598370164765870195787, 86188665975124575847499, 94452807320146454971467, 95633398940863866274891, 99175173803016100185163, 100355765423733511488587, 103897540285885745398859, 105078131906603156702283, 113342273251625035826251, 113932569061983741477963, 118064639734494681039947, 122787006217364326253643, 123377302027723031905355, 151121205114582197535819, 153482388356017020142667, 155843571597451842749515, 158204754838886665356363, 170010671046060778390603, 172371854287495600997451, 174733037528930423604299, 177094220770365246211147, 188900136977539359245387, 191261320218974181852235, 193622503460409004459083, 195983686701843827065931, 226679068840496520954955, 231401435323366166168651, 245568534771975101809739, 250290901254844747023435, 264458000703453682664523, 269180367186323327878219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 72 (v := 5477662753550697547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 71 (v := 595773473112256349259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 2 (v := 1186069283470962000971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 121 (v := 2366660904188373304395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 126 (v := 2956956714547078956107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 16 (v := 3547252524905784607819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 49 (v := 4727844145623195911243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 1 (v := 5908435766340607214667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 125 (v := 7089027387058018518091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 113 (v := 8269619007775429821515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 171 (v := 9450210628492841124939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 59 (v := 10040506438851546776651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 81 (v := 10630802249210252428363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 102 (v := 11811393869927663731787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 24 (v := 12991985490645075035211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 47 (v := 14172577111362486338635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 5 (v := 15353168732079897642059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 116 (v := 16533760352797308945483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 153 (v := 18894943594232131552331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 126 (v := 20075535214949542855755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 96 (v := 21256126835666954159179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 124 (v := 22436718456384365462603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 133 (v := 23617310077101776766027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 173 (v := 24797901697819188069451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 93 (v := 25978493318536599372875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 123 (v := 27159084939254010676299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 158 (v := 28339676559971421979723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 90 (v := 29520268180688833283147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 108 (v := 30700859801406244586571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 151 (v := 31881451422123655889995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 29 (v := 33062043042841067193419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 158 (v := 34242634663558478496843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 162 (v := 35423226284275889800267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 71 (v := 37784409525710712407115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 35 (v := 38374705336069418058827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 75 (v := 40145592767145535013963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 166 (v := 42506776008580357620811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 99 (v := 44867959250015180227659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 37 (v := 47229142491450002834507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 25 (v := 47819438301808708486219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 127 (v := 49590325732884825441355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 126 (v := 75563341388667874116683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 59 (v := 76153637199026579768395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 104 (v := 76743933009385285420107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 48 (v := 80285707871537519330379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 173 (v := 81466299492254930633803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 127 (v := 85008074354407164544075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 99 (v := 85598370164765870195787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 175 (v := 86188665975124575847499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 76 (v := 94452807320146454971467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 26 (v := 95633398940863866274891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 179 (v := 99175173803016100185163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 143 (v := 100355765423733511488587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 62 (v := 103897540285885745398859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 81 (v := 105078131906603156702283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 91 (v := 113342273251625035826251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 84 (v := 113932569061983741477963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 91 (v := 118064639734494681039947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 79 (v := 122787006217364326253643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 32 (v := 123377302027723031905355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 186 (v := 151121205114582197535819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 142 (v := 153482388356017020142667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 30 (v := 155843571597451842749515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 120 (v := 158204754838886665356363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 79 (v := 170010671046060778390603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 5 (v := 172371854287495600997451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 172 (v := 174733037528930423604299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 136 (v := 177094220770365246211147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 57 (v := 188900136977539359245387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 88 (v := 191261320218974181852235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 108 (v := 193622503460409004459083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 118 (v := 195983686701843827065931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 36 (v := 226679068840496520954955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 33 (v := 231401435323366166168651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 163 (v := 245568534771975101809739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 153 (v := 250290901254844747023435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 91 (v := 264458000703453682664523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 136 (v := 269180367186323327878219) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(2, 3), (7, 8), (9, 11), (10, 12)]), (56, [(11, 12)]), (152, [(2, 3), (7, 8), (9, 11), (10, 12)]), (168, [(2, 3), (7, 8), (9, 11), (10, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(2, 3), (7, 8), (9, 11), (10, 12)]), (680, [(2, 3), (7, 8), (9, 11), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(2, 3), (7, 8), (9, 11), (10, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 5477662753550697547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5477662753550697547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5477662753550697547 keys moves eq walked)
end FjordLeaf4x14
