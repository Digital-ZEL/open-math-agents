import Batch003
import Batch004
import Batch012
import Batch015
import Batch020
import Batch021
import Batch031
import Batch041
import Batch042
import Batch048
import Batch049
import Batch055
import Batch058
import Batch064
import Batch068
import Batch072
import Batch073
import Batch078
import Batch082
import Batch083
import Batch087
import Batch092
import Batch095
import Batch096
import Batch102
import Batch108
import Batch112
import Batch113
import Batch119
import Batch120
import Batch122
import Batch127
import Batch133
import Batch137
import Batch142
import Batch147
import Batch148
import Batch149
import Batch152
import Batch155
import Batch156
import Batch159
import Batch161
import Batch164
import Batch165
import Batch175
import Batch179
import Batch185
import Batch187
import Batch191
import Batch194
import Batch196
import Batch201
import Batch205
import Batch206
import Batch208
import Batch210
import Batch231
import Batch232
import Batch233
import Batch240
import Batch242
import Batch247
import Batch251
import Batch255
import Batch258
import Batch259
import Batch263
import Batch266
import Batch267
import Batch273
import Batch283
import Batch284
import Batch287
import Batch288
import Batch290
import Batch292
import Batch294
import Batch296
import Batch297
import Batch298
import Batch303
import Batch304
import Batch305
import Batch309
import Batch311
import Batch313
import Batch314
import Batch315
import Batch316
import Batch317
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x7
def keys : List Nat := [4630545260118836299, 9449363510999409263691, 18894096476738699691083, 37783562408217280545867, 75562494271174442255435, 151120357997088765674571, 170009823928567346529355, 188899289860045927384139, 226678221723003089093707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 8 (v := 4630545260118836299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 129 (v := 9449363510999409263691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 91 (v := 18894096476738699691083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 12 (v := 37783562408217280545867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 69 (v := 75562494271174442255435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 123 (v := 151120357997088765674571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 18 (v := 170009823928567346529355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 0 (v := 188899289860045927384139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 172 (v := 226678221723003089093707) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(3, 4), (7, 8), (11, 12)]), (896, [(11, 12)]), (1152, [(11, 12)]), (1280, [(3, 4), (7, 8), (11, 12)]), (1408, [(11, 12)]), (2816, [(3, 4), (7, 8), (11, 12)]), (3328, [(3, 4), (7, 8), (11, 12)])]
theorem walked : RowMask.check 4630545260118836299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4630545260118836299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4630545260118836299 keys moves eq walked)
end EmberLeaf5x7
namespace EmberLeaf5x8
def keys : List Nat := [5783466764725683275, 2366966708199548290123, 4728149949634370896971, 9450516432504016110667, 11811699673938838717515, 14172882915373661324363, 18895249398243306538059, 21256432639678129144907, 23617615881112951751755, 28339982363982596965451, 37784715329721887392843, 40145898571156709999691, 42507081812591532606539, 47229448295461177820235, 56674181261200468247627, 66118914226939758675019, 75563647192679049102411, 77924830434113871709259, 80286013675548694316107, 85008380158418339529803, 94453113124157629957195, 103897846089896920384587, 151121510918593372521547, 155843877401463017735243, 170010976850071953376331, 174733343332941598590027, 188900442781550534231115, 193622809264420179444811, 207789908713029115085899, 226679374644507695940683, 231401741127377341154379, 245568840575986276795467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 101 (v := 5783466764725683275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 150 (v := 2366966708199548290123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 77 (v := 4728149949634370896971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 190 (v := 9450516432504016110667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 120 (v := 11811699673938838717515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 60 (v := 14172882915373661324363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 180 (v := 18895249398243306538059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 122 (v := 21256432639678129144907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 158 (v := 23617615881112951751755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 173 (v := 28339982363982596965451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 96 (v := 37784715329721887392843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 91 (v := 40145898571156709999691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 189 (v := 42507081812591532606539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 53 (v := 47229448295461177820235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 140 (v := 56674181261200468247627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 110 (v := 66118914226939758675019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 151 (v := 75563647192679049102411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 25 (v := 77924830434113871709259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 71 (v := 80286013675548694316107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 139 (v := 85008380158418339529803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 90 (v := 94453113124157629957195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 70 (v := 103897846089896920384587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 22 (v := 151121510918593372521547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 57 (v := 155843877401463017735243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 106 (v := 170010976850071953376331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 4 (v := 174733343332941598590027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 82 (v := 188900442781550534231115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 131 (v := 193622809264420179444811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 45 (v := 207789908713029115085899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 59 (v := 226679374644507695940683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 55 (v := 231401741127377341154379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 177 (v := 245568840575986276795467) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (800, [(3, 4), (7, 8), (11, 12)]), (832, [(3, 4), (5, 6), (7, 8), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(5, 6), (11, 12)]), (1248, [(11, 12)]), (1312, [(3, 4), (7, 8), (11, 12)]), (1344, [(3, 4), (5, 6), (7, 8), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(5, 6), (11, 12)]), (1504, [(11, 12)]), (2880, [(3, 4), (5, 6), (7, 8), (11, 12)]), (3392, [(3, 4), (5, 6), (7, 8), (11, 12)])]
theorem walked : RowMask.check 5783466764725683275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5783466764725683275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5783466764725683275 keys moves eq walked)
end EmberLeaf5x8
namespace EmberLeaf5x9
def keys : List Nat := [8089309773939377227, 2369272551208761984075, 7091639034078407197771, 9452822275513229804619, 11814005516948052411467, 16536371999817697625163, 18897555241252520232011, 21258738482687342838859, 25981104965556988052555, 28342288206991810659403, 30703471448426633266251, 37787021172731101086795, 40148204414165923693643, 44870570897035568907339, 47231754138470391514187, 49592937379905214121035, 56676487104209681941579, 59037670345644504548427, 66121220069948972368971, 68482403311383794975819, 75565953035688262796363, 77927136277123085403211, 82649502759992730616907, 85010686001427553223755, 87371869242862375830603, 94455418967166843651147, 96816602208601666257995, 103900151932906134078539, 106261335174340956685387, 151123816761602586215499, 170013282693081167070283, 188902748624559747925067, 207792214556038328779851, 226681680487516909634635, 245571146418995490489419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 28 (v := 8089309773939377227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 36 (v := 2369272551208761984075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 171 (v := 7091639034078407197771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 61 (v := 9452822275513229804619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 164 (v := 11814005516948052411467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 140 (v := 16536371999817697625163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 104 (v := 18897555241252520232011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 1 (v := 21258738482687342838859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 126 (v := 25981104965556988052555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 35 (v := 28342288206991810659403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 141 (v := 30703471448426633266251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 6 (v := 37787021172731101086795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 142 (v := 40148204414165923693643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 129 (v := 44870570897035568907339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 106 (v := 47231754138470391514187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 155 (v := 49592937379905214121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 185 (v := 56676487104209681941579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 39 (v := 59037670345644504548427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 137 (v := 66121220069948972368971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 22 (v := 68482403311383794975819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 55 (v := 75565953035688262796363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 55 (v := 77927136277123085403211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 80 (v := 82649502759992730616907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 170 (v := 85010686001427553223755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 177 (v := 87371869242862375830603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 160 (v := 94455418967166843651147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 69 (v := 96816602208601666257995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 93 (v := 103900151932906134078539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 175 (v := 106261335174340956685387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 138 (v := 151123816761602586215499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 29 (v := 170013282693081167070283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 182 (v := 188902748624559747925067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 88 (v := 207792214556038328779851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 149 (v := 226681680487516909634635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 47 (v := 245571146418995490489419) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (320, [(5, 6)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (736, [(11, 12)]), (832, [(5, 6)]), (864, [(3, 4), (7, 8), (11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1248, [(11, 12)]), (1344, [(5, 6)]), (1376, [(3, 4), (7, 8), (11, 12)]), (1472, [(5, 6)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 8089309773939377227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8089309773939377227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8089309773939377227 keys moves eq walked)
end EmberLeaf5x9
namespace EmberLeaf5x10
def keys : List Nat := [9530461654697935947, 599826272013403587659, 1190122082372109239371, 2370713703089520542795, 7093080185959165756491, 9454263427393988363339, 10634855048111399666763, 11815446668828810970187, 16537813151698456183883, 18898996393133278790731, 19489292203491984442443, 21260179634568101397579, 25982546117437746611275, 28343729358872569218123, 30704912600307391824971, 35427279083177037038667, 37788462324611859645515, 38378758134970565297227, 38969053945329270948939, 40149645566046682252363, 44872012048916327466059, 47233195290351150072907, 49594378531785972679755, 54316745014655617893451, 56677928256090440500299, 59039111497525263107147, 63761477980394908320843, 66122661221829730927691, 68483844463264553534539, 73206210946134198748235, 75567394187569021355083, 77928577429003843961931, 82650943911873489175627, 85012127153308311782475, 87373310394743134389323, 92095676877612779603019, 94456860119047602209867, 96818043360482424816715, 101540409843352070030411, 103901593084786892637259, 106262776326221715244107, 110985142809091360457803, 151125257913483344774219, 152305849534200756077643, 153486441154918167381067, 158208807637787812594763, 160569990879222635201611, 161750582499940046505035, 162931174120657457808459, 167653540603527103022155, 188904189776440506483787, 190084781397157917787211, 191265373017875329090635, 195987739500744974304331, 198348922742179796911179, 200710105983614619518027, 205432472466484264731723, 226683121639397668193355, 229044304880832490800203, 233766671363702136013899, 236127854605136958620747, 238489037846571781227595, 243211404329441426441291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 116 (v := 9530461654697935947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 87 (v := 599826272013403587659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 92 (v := 1190122082372109239371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 71 (v := 2370713703089520542795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 3 (v := 7093080185959165756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 88 (v := 9454263427393988363339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 130 (v := 10634855048111399666763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 187 (v := 11815446668828810970187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 154 (v := 16537813151698456183883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 170 (v := 18898996393133278790731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 109 (v := 19489292203491984442443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 25 (v := 21260179634568101397579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 138 (v := 25982546117437746611275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 51 (v := 28343729358872569218123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 152 (v := 30704912600307391824971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 174 (v := 35427279083177037038667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 79 (v := 37788462324611859645515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 50 (v := 38378758134970565297227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 60 (v := 38969053945329270948939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 163 (v := 40149645566046682252363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 142 (v := 44872012048916327466059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 124 (v := 47233195290351150072907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 165 (v := 49594378531785972679755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 55 (v := 54316745014655617893451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 9 (v := 56677928256090440500299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 49 (v := 59039111497525263107147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 79 (v := 63761477980394908320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 146 (v := 66122661221829730927691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 27 (v := 68483844463264553534539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 160 (v := 73206210946134198748235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 123 (v := 75567394187569021355083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 72 (v := 77928577429003843961931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 89 (v := 82650943911873489175627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 183 (v := 85012127153308311782475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 182 (v := 87373310394743134389323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 163 (v := 92095676877612779603019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 179 (v := 94456860119047602209867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 80 (v := 96818043360482424816715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 58 (v := 101540409843352070030411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 101 (v := 103901593084786892637259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 177 (v := 106262776326221715244107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 150 (v := 110985142809091360457803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 24 (v := 151125257913483344774219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 154 (v := 152305849534200756077643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 182 (v := 153486441154918167381067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 139 (v := 158208807637787812594763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 85 (v := 160569990879222635201611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 149 (v := 161750582499940046505035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 175 (v := 162931174120657457808459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 125 (v := 167653540603527103022155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 60 (v := 188904189776440506483787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 133 (v := 190084781397157917787211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 109 (v := 191265373017875329090635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 126 (v := 195987739500744974304331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 105 (v := 198348922742179796911179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 51 (v := 200710105983614619518027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 71 (v := 205432472466484264731723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 24 (v := 226683121639397668193355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 114 (v := 229044304880832490800203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 64 (v := 233766671363702136013899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 113 (v := 236127854605136958620747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 141 (v := 238489037846571781227595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 109 (v := 243211404329441426441291) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 8), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(11, 12)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 8), (11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 8), (11, 12)]), (296, [(11, 12)]), (320, [(5, 6)]), (328, [(11, 12)]), (360, [(11, 12)]), (448, [(5, 6)]), (536, [(11, 12)]), (552, [(11, 12)]), (560, [(3, 4), (7, 8), (11, 12)]), (568, [(11, 12)]), (576, [(5, 6)]), (584, [(11, 12)]), (592, [(5, 6)]), (600, [(11, 12)]), (616, [(11, 12)]), (624, [(3, 4), (7, 8), (11, 12)]), (632, [(11, 12)]), (656, [(3, 4), (7, 8), (11, 12)]), (688, [(3, 4), (7, 8), (11, 12)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8), (11, 12)]), (776, [(11, 12)]), (808, [(11, 12)]), (832, [(5, 6)]), (840, [(11, 12)]), (872, [(11, 12)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)]), (2096, [(3, 4), (7, 8), (11, 12)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2160, [(3, 4), (7, 8), (11, 12)]), (2224, [(3, 4), (7, 8), (11, 12)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2288, [(3, 4), (7, 8), (11, 12)]), (2608, [(3, 4), (7, 8), (11, 12)]), (2624, [(5, 6)]), (2640, [(5, 6)]), (2672, [(3, 4), (7, 8), (11, 12)]), (2704, [(3, 4), (7, 8), (11, 12)]), (2736, [(3, 4), (7, 8), (11, 12)]), (2752, [(5, 6)]), (2768, [(5, 6)]), (2800, [(3, 4), (7, 8), (11, 12)]), (3136, [(5, 6)]), (3264, [(5, 6)])]
theorem walked : RowMask.check 9530461654697935947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9530461654697935947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9530461654697935947 keys moves eq walked)
end EmberLeaf5x10
