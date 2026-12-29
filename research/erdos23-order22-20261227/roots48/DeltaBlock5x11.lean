import Batch002
import Batch003
import Batch014
import Batch020
import Batch026
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch055
import Batch058
import Batch061
import Batch062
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
import Batch111
import Batch112
import Batch122
import Batch127
import Batch133
import Batch164
import Batch174
import Batch178
import Batch179
import Batch185
import Batch187
import Batch191
import Batch196
import Batch201
import Batch202
import Batch205
import Batch206
import Batch208
import Batch212
import Batch216
import Batch218
import Batch220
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
import Batch303
import Batch309
import Batch310
import Batch313
import Batch314
import Batch317
import Batch319
import Batch320
import Batch321
import Batch323
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x9
def keys : List Nat := [4036097730224260171, 1184627718447635563595, 2365219339165046867019, 3545810959882458170443, 4726402580599869473867, 5906994201317280777291, 7087585822034692080715, 8268177442752103384139, 9448769063469514687563, 10629360684186925990987, 11809952304904337294411, 12990543925621748597835, 28338234994948095542347, 29518826615665506845771, 30699418236382918149195, 31880009857100329452619, 37782967960687385969739, 40144151202122208576587, 42505334443557031183435, 44866517684991853790283, 75561899823644547679307, 77923083065079370286155, 80284266306514192893003, 82645449547949015499851, 85006632789383838106699, 87367816030818660713547, 103896098720862418961483, 106257281962297241568331, 113340831686601709388875, 115702014928036531995723, 118063198169471354602571, 120424381410906177209419, 151119763549558871098443, 160564496515298161525835, 179453962446776742380619, 188898695412516032808011, 226677627275473194517579, 236122360241212484944971, 255011826172691065799755, 264456559138430356227147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 128 (v := 4036097730224260171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 111 (v := 1184627718447635563595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 47 (v := 2365219339165046867019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 156 (v := 3545810959882458170443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 156 (v := 4726402580599869473867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 137 (v := 5906994201317280777291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 60 (v := 7087585822034692080715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 67 (v := 8268177442752103384139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 77 (v := 9448769063469514687563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 33 (v := 10629360684186925990987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 47 (v := 11809952304904337294411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 189 (v := 12990543925621748597835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 103 (v := 28338234994948095542347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 74 (v := 29518826615665506845771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 73 (v := 30699418236382918149195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 137 (v := 31880009857100329452619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 141 (v := 37782967960687385969739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 30 (v := 40144151202122208576587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 91 (v := 42505334443557031183435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 61 (v := 44866517684991853790283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 11 (v := 75561899823644547679307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 179 (v := 77923083065079370286155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 166 (v := 80284266306514192893003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 42 (v := 82645449547949015499851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 92 (v := 85006632789383838106699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 159 (v := 87367816030818660713547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 42 (v := 103896098720862418961483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 168 (v := 106257281962297241568331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 13 (v := 113340831686601709388875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 184 (v := 115702014928036531995723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 49 (v := 118063198169471354602571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 104 (v := 120424381410906177209419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 54 (v := 151119763549558871098443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 37 (v := 160564496515298161525835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 127 (v := 179453962446776742380619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 134 (v := 188898695412516032808011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 114 (v := 226677627275473194517579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 95 (v := 236122360241212484944971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 7 (v := 255011826172691065799755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 25 (v := 264456559138430356227147) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 4036097730224260171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4036097730224260171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4036097730224260171 keys moves eq walked)
end DeltaLeaf5x9
namespace DeltaLeaf5x10
def keys : List Nat := [4612558482527683659, 9449345524221818111051, 18894078489961108538443, 37783544421439689393227, 75562476284396851102795, 113341408147354012812363, 151120340010311174521931, 170009805941789755376715, 188899271873268336231499, 226678203736225497941067, 264457135599182659650635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 171 (v := 4612558482527683659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 115 (v := 9449345524221818111051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 63 (v := 18894078489961108538443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 178 (v := 37783544421439689393227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 46 (v := 75562476284396851102795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 38 (v := 113341408147354012812363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 95 (v := 151120340010311174521931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 182 (v := 170009805941789755376715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 166 (v := 188899271873268336231499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 149 (v := 226678203736225497941067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 47 (v := 264457135599182659650635) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1152, [(11, 12)]), (1280, [(7, 8), (11, 12)]), (1408, [(11, 12)]), (3328, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 4612558482527683659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4612558482527683659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4612558482527683659 keys moves eq walked)
end DeltaLeaf5x10
namespace DeltaLeaf5x11
def keys : List Nat := [4900788858679395403, 1185492409576090698827, 2366084030293502002251, 3546675651010913305675, 4727267271728324609099, 5907858892445735912523, 7088450513163147215947, 8269042133880558519371, 9449633754597969822795, 10630225375315381126219, 11810816996032792429643, 12991408616750203733067, 18894366720337260250187, 20074958341054671553611, 21255549961772082857035, 22436141582489494160459, 23616733203206905463883, 24797324823924316767307, 25977916444641728070731, 27158508065359139374155, 37783832651815841104971, 40145015893250663711819, 42506199134685486318667, 44867382376120308925515, 75562764514773002814539, 77923947756207825421387, 80285130997642648028235, 82646314239077470635083, 85007497480512293241931, 87368680721947115848779, 94452230446251583669323, 96813413687686406276171, 99174596929121228883019, 101535780170556051489867, 113341696377730164524107, 115702879619164987130955, 151120628240687326233675, 152301219861404737537099, 153481811482122148840523, 154662403102839560143947, 155842994723556971447371, 157023586344274382750795, 158204177964991794054219, 159384769585709205357643, 170010094172165907088459, 171190685792883318391883, 172371277413600729695307, 173551869034318140998731, 174732460655035552302155, 175913052275752963605579, 177093643896470374909003, 178274235517187786212427, 188899560103644487943243, 191260743345079310550091, 193621926586514133156939, 195983109827948955763787, 226678491966601649652811, 229039675208036472259659, 231400858449471294866507, 233762041690906117473355, 245567957898080230507595, 247929141139515053114443, 250290324380949875721291, 252651507622384698328139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 22 (v := 4900788858679395403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 146 (v := 1185492409576090698827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 74 (v := 2366084030293502002251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 186 (v := 3546675651010913305675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 3 (v := 4727267271728324609099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 171 (v := 5907858892445735912523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 87 (v := 7088450513163147215947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 94 (v := 8269042133880558519371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 139 (v := 9449633754597969822795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 53 (v := 10630225375315381126219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 72 (v := 11810816996032792429643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 15 (v := 12991408616750203733067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 105 (v := 18894366720337260250187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 91 (v := 20074958341054671553611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 55 (v := 21255549961772082857035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 113 (v := 22436141582489494160459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 92 (v := 23616733203206905463883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 160 (v := 24797324823924316767307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 64 (v := 25977916444641728070731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 115 (v := 27158508065359139374155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 25 (v := 37783832651815841104971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 47 (v := 40145015893250663711819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 124 (v := 42506199134685486318667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 78 (v := 44867382376120308925515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 82 (v := 75562764514773002814539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 188 (v := 77923947756207825421387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 7 (v := 80285130997642648028235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 51 (v := 82646314239077470635083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 107 (v := 85007497480512293241931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 163 (v := 87368680721947115848779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 47 (v := 94452230446251583669323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 32 (v := 96813413687686406276171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 155 (v := 99174596929121228883019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 41 (v := 101535780170556051489867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 62 (v := 113341696377730164524107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 186 (v := 115702879619164987130955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 137 (v := 151120628240687326233675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 102 (v := 152301219861404737537099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 95 (v := 153481811482122148840523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 9 (v := 154662403102839560143947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 177 (v := 155842994723556971447371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 48 (v := 157023586344274382750795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 82 (v := 158204177964991794054219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 165 (v := 159384769585709205357643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 32 (v := 170010094172165907088459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 184 (v := 171190685792883318391883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 156 (v := 172371277413600729695307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 144 (v := 173551869034318140998731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 133 (v := 174732460655035552302155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 18 (v := 175913052275752963605579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 107 (v := 177093643896470374909003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 187 (v := 178274235517187786212427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 13 (v := 188899560103644487943243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 60 (v := 191260743345079310550091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 71 (v := 193621926586514133156939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 98 (v := 195983109827948955763787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 185 (v := 226678491966601649652811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 78 (v := 229039675208036472259659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 190 (v := 231400858449471294866507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 44 (v := 233762041690906117473355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 136 (v := 245567957898080230507595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 37 (v := 247929141139515053114443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 135 (v := 250290324380949875721291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 52 (v := 252651507622384698328139) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (208, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (224, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (240, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (400, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (432, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (464, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (480, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (496, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1248, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (1632, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3616, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3680, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4900788858679395403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4900788858679395403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4900788858679395403 keys moves eq walked)
end DeltaLeaf5x11
