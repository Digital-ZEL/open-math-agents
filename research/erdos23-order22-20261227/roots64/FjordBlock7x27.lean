import Batch004
import Batch012
import Batch015
import Batch021
import Batch027
import Batch031
import Batch038
import Batch041
import Batch042
import Batch045
import Batch049
import Batch058
import Batch059
import Batch064
import Batch068
import Batch073
import Batch078
import Batch079
import Batch088
import Batch091
import Batch096
import Batch106
import Batch113
import Batch119
import Batch120
import Batch128
import Batch132
import Batch137
import Batch145
import Batch149
import Batch151
import Batch153
import Batch154
import Batch156
import Batch160
import Batch165
import Batch172
import Batch175
import Batch177
import Batch179
import Batch184
import Batch185
import Batch186
import Batch187
import Batch191
import Batch193
import Batch194
import Batch196
import Batch200
import Batch203
import Batch204
import Batch206
import Batch209
import Batch213
import Batch216
import Batch218
import Batch220
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch232
import Batch233
import Batch240
import Batch242
import Batch243
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch259
import Batch262
import Batch263
import Batch284
import Batch287
import Batch290
import Batch292
import Batch294
import Batch297
import Batch304
import Batch305
import Batch308
import Batch309
import Batch311
import Batch312
import Batch313
import Batch314
import Batch315
import Batch316
import Batch324
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x25
def keys : List Nat := [9223726502179275851, 18898689657980760130635, 37788155589459340985419, 75567087452416502694987, 151124951178330826114123, 188903883041287987823691, 226682814904245149533259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 59 (v := 9223726502179275851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 133 (v := 18898689657980760130635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 27 (v := 37788155589459340985419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 76 (v := 75567087452416502694987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 161 (v := 151124951178330826114123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 9 (v := 188903883041287987823691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 170 (v := 226682814904245149533259) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(768, [(11, 12)]), (1280, [(11, 12)]), (1536, [(8, 9), (11, 12)]), (1792, [(11, 12)]), (3584, [(8, 9), (11, 12)])]
theorem walked : RowMask.check 9223726502179275851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9223726502179275851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9223726502179275851 keys moves eq walked)
end FjordLeaf7x25
namespace FjordLeaf7x26
def keys : List Nat := [9511956878330987595, 599807767237036639307, 1190103577595742291019, 2370695198313153594443, 3551286819030564897867, 4731878439747976201291, 5912470060465387504715, 7093061681182798808139, 8273653301900210111563, 9454244922617621414987, 11815428164052444021835, 14176611405487266628683, 16537794646922089235531, 18898977888356911842379, 19489273698715617494091, 20079569509074323145803, 23621344371226557056075, 24801935991943968359499, 28343710854096202269771, 33066077336965847483467, 37788443819835492697163, 38378739630194198348875, 38969035440552904000587, 42510810302705137910859, 43691401923422549214283, 47233176785574783124555, 51955543268444428338251, 56677909751314073551947, 57858501372031484855371, 61400276234183718765643, 62580867854901130069067, 66122642717053363979339, 70845009199923009193035, 75567375682792654406731, 76747967303510065710155, 77928558924227477013579, 79109150544944888317003, 80289742165662299620427, 81470333786379710923851, 82650925407097122227275, 83831517027814533530699, 85012108648531944834123, 87373291889966767440971, 89734475131401590047819, 92095658372836412654667, 94456841614271235261515, 95637433234988646564939, 99179208097140880475211, 100359799717858291778635, 103901574580010525688907, 108623941062880170902603, 113346307545749816116299, 114526899166467227419723, 118068674028619461329995, 119249265649336872633419, 122791040511489106543691, 127513406994358751757387, 132235773477228396971083, 133416365097945808274507, 136958139960098042184779, 138138731580815453488203, 141680506442967687398475, 146402872925837332612171, 151125239408706977825867, 152305831029424389129291, 153486422650141800432715, 154667014270859211736139, 155847605891576623039563, 157028197512294034342987, 158208789133011445646411, 159389380753728856949835, 160569972374446268253259, 162931155615881090860107, 165292338857315913466955, 167653522098750736073803, 188904171271664139535435, 190084762892381550838859, 193626537754533784749131, 194807129375251196052555, 198348904237403429962827, 203071270720273075176523, 226683103134621301245003, 227863694755338712548427, 229044286376056123851851, 230224877996773535155275, 231405469617490946458699, 232586061238208357762123, 233766652858925769065547, 234947244479643180368971, 236127836100360591672395, 238489019341795414279243, 240850202583230236886091, 243211385824665059492939, 264462034997578462954571, 265642626618295874257995, 269184401480448108168267, 270364993101165519471691, 273906767963317753381963, 278629134446187398595659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 101 (v := 9511956878330987595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 85 (v := 599807767237036639307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 77 (v := 1190103577595742291019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 56 (v := 2370695198313153594443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 70 (v := 3551286819030564897867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 157 (v := 4731878439747976201291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 42 (v := 5912470060465387504715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 180 (v := 7093061681182798808139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 133 (v := 8273653301900210111563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 74 (v := 9454244922617621414987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 174 (v := 11815428164052444021835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 103 (v := 14176611405487266628683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 147 (v := 16537794646922089235531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 161 (v := 18898977888356911842379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 108 (v := 19489273698715617494091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 178 (v := 20079569509074323145803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 31 (v := 23621344371226557056075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 11 (v := 24801935991943968359499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 45 (v := 28343710854096202269771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 58 (v := 33066077336965847483467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 65 (v := 37788443819835492697163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 49 (v := 38378739630194198348875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 57 (v := 38969035440552904000587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 67 (v := 42510810302705137910859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 27 (v := 43691401923422549214283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 115 (v := 47233176785574783124555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 92 (v := 51955543268444428338251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 6 (v := 56677909751314073551947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 53 (v := 57858501372031484855371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 141 (v := 61400276234183718765643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 163 (v := 62580867854901130069067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 145 (v := 66122642717053363979339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 108 (v := 70845009199923009193035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 109 (v := 75567375682792654406731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 148 (v := 76747967303510065710155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 64 (v := 77928558924227477013579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 20 (v := 79109150544944888317003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 132 (v := 80289742165662299620427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 1 (v := 81470333786379710923851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 81 (v := 82650925407097122227275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 79 (v := 83831517027814533530699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 178 (v := 85012108648531944834123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 179 (v := 87373291889966767440971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 77 (v := 89734475131401590047819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 160 (v := 92095658372836412654667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 173 (v := 94456841614271235261515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 48 (v := 95637433234988646564939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 37 (v := 99179208097140880475211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 153 (v := 100359799717858291778635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 99 (v := 103901574580010525688907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 161 (v := 108623941062880170902603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 19 (v := 113346307545749816116299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 131 (v := 114526899166467227419723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 144 (v := 118068674028619461329995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 85 (v := 119249265649336872633419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 122 (v := 122791040511489106543691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 172 (v := 127513406994358751757387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 160 (v := 132235773477228396971083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 75 (v := 133416365097945808274507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 158 (v := 136958139960098042184779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 34 (v := 138138731580815453488203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 168 (v := 141680506442967687398475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 41 (v := 146402872925837332612171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 10 (v := 151125239408706977825867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 140 (v := 152305831029424389129291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 168 (v := 153486422650141800432715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 30 (v := 154667014270859211736139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 97 (v := 155847605891576623039563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 79 (v := 157028197512294034342987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 125 (v := 158208789133011445646411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 183 (v := 159389380753728856949835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 71 (v := 160569972374446268253259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 162 (v := 162931155615881090860107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 8 (v := 165292338857315913466955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 118 (v := 167653522098750736073803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 47 (v := 188904171271664139535435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 130 (v := 190084762892381550838859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 165 (v := 193626537754533784749131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 30 (v := 194807129375251196052555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 96 (v := 198348904237403429962827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 3 (v := 203071270720273075176523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 10 (v := 226683103134621301245003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 169 (v := 227863694755338712548427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 106 (v := 229044286376056123851851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 185 (v := 230224877996773535155275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 82 (v := 231405469617490946458699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 174 (v := 232586061238208357762123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 56 (v := 233766652858925769065547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 103 (v := 234947244479643180368971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 108 (v := 236127836100360591672395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 138 (v := 238489019341795414279243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 42 (v := 240850202583230236886091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 106 (v := 243211385824665059492939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 2 (v := 264462034997578462954571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 10 (v := 265642626618295874257995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 161 (v := 269184401480448108168267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 27 (v := 270364993101165519471691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 149 (v := 273906767963317753381963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 35 (v := 278629134446187398595659) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (280, [(11, 12)]), (328, [(11, 12)]), (344, [(11, 12)]), (536, [(11, 12)]), (584, [(11, 12)]), (600, [(11, 12)]), (776, [(11, 12)]), (792, [(11, 12)]), (840, [(11, 12)]), (856, [(11, 12)])]
theorem walked : RowMask.check 9511956878330987595 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9511956878330987595) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9511956878330987595 keys moves eq walked)
end FjordLeaf7x26
namespace FjordLeaf7x27
def keys : List Nat := [9800187254482699339, 1190391807971894002763, 2370983428689305306187, 4732166670124127913035, 7093349911558950519883, 9454533152993773126731, 11815716394428595733579, 14176899635863418340427, 16538082877298240947275, 18899266118733063554123, 20079857739450474857547, 23621632601602708767819, 28343999084472353981515, 33066365567341999195211, 37788732050211644408907, 38969323670929055712331, 42511098533081289622603, 47233465015950934836299, 51955831498820580049995, 56678197981690225263691, 61400564464559870477387, 66122930947429515691083, 70845297430299160904779, 75567663913168806118475, 76748255533886217421899, 77928847154603628725323, 80290030396038451332171, 82651213637473273939019, 85012396878908096545867, 87373580120342919152715, 89734763361777741759563, 92095946603212564366411, 94457129844647386973259, 99179496327517032186955, 103901862810386677400651, 108624229293256322614347, 113346595776125967828043, 118068962258995613041739, 122791328741865258255435, 127513695224734903469131, 132236061707604548682827, 136958428190474193896523, 141680794673343839110219, 146403161156213484323915, 151125527639083129537611, 153486710880517952144459, 155847894121952774751307, 158209077363387597358155, 160570260604822419965003, 162931443846257242571851, 165292627087692065178699, 167653810329126887785547, 188904459502040291247179, 193626825984909936460875, 198349192467779581674571, 203071558950649226888267, 226683391364997452956747, 229044574606432275563595, 231405757847867098170443, 233766941089301920777291, 236128124330736743384139, 238489307572171565990987, 240850490813606388597835, 243211674055041211204683, 264462323227954614666315, 269184689710824259880011, 273907056193693905093707, 278629422676563550307403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 126 (v := 9800187254482699339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 102 (v := 1190391807971894002763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 81 (v := 2370983428689305306187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 179 (v := 4732166670124127913035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 11 (v := 7093349911558950519883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 96 (v := 9454533152993773126731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 3 (v := 11815716394428595733579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 115 (v := 14176899635863418340427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 159 (v := 16538082877298240947275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 180 (v := 18899266118733063554123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 191 (v := 20079857739450474857547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 45 (v := 23621632601602708767819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 59 (v := 28343999084472353981515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 61 (v := 33066365567341999195211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 89 (v := 37788732050211644408907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 68 (v := 38969323670929055712331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 88 (v := 42511098533081289622603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 132 (v := 47233465015950934836299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 99 (v := 51955831498820580049995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 13 (v := 56678197981690225263691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 145 (v := 61400564464559870477387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 149 (v := 66122930947429515691083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 109 (v := 70845297430299160904779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 132 (v := 75567663913168806118475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 164 (v := 76748255533886217421899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 78 (v := 77928847154603628725323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 153 (v := 80290030396038451332171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 94 (v := 82651213637473273939019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 186 (v := 85012396878908096545867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 185 (v := 87373580120342919152715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 81 (v := 89734763361777741759563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 164 (v := 92095946603212564366411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 187 (v := 94457129844647386973259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 48 (v := 99179496327517032186955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 104 (v := 103901862810386677400651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 162 (v := 108624229293256322614347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 33 (v := 113346595776125967828043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 153 (v := 118068962258995613041739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 127 (v := 122791328741865258255435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 174 (v := 127513695224734903469131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 161 (v := 132236061707604548682827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 159 (v := 136958428190474193896523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 169 (v := 141680794673343839110219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 42 (v := 146403161156213484323915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 34 (v := 151125527639083129537611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 0 (v := 153486710880517952144459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 118 (v := 155847894121952774751307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 147 (v := 158209077363387597358155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 93 (v := 160570260604822419965003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 183 (v := 162931443846257242571851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 20 (v := 165292627087692065178699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 130 (v := 167653810329126887785547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 70 (v := 188904459502040291247179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 183 (v := 193626825984909936460875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 113 (v := 198349192467779581674571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 10 (v := 203071558950649226888267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 33 (v := 226683391364997452956747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 120 (v := 229044574606432275563595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 102 (v := 231405757847867098170443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 69 (v := 233766941089301920777291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 116 (v := 236128124330736743384139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 144 (v := 238489307572171565990987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 45 (v := 240850490813606388597835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 110 (v := 243211674055041211204683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 11 (v := 264462323227954614666315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 164 (v := 269184689710824259880011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 153 (v := 273907056193693905093707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 36 (v := 278629422676563550307403) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (592, [(11, 12)]), (784, [(11, 12)]), (848, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1552, [(8, 9), (11, 12)]), (1616, [(11, 12)]), (1808, [(11, 12)]), (1872, [(11, 12)])]
theorem walked : RowMask.check 9800187254482699339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9800187254482699339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9800187254482699339 keys moves eq walked)
end FjordLeaf7x27
