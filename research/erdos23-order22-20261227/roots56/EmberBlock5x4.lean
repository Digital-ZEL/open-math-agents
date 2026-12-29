import Batch001
import Batch012
import Batch013
import Batch019
import Batch025
import Batch026
import Batch029
import Batch036
import Batch037
import Batch040
import Batch047
import Batch054
import Batch057
import Batch063
import Batch068
import Batch071
import Batch078
import Batch081
import Batch086
import Batch092
import Batch094
import Batch101
import Batch105
import Batch108
import Batch110
import Batch118
import Batch119
import Batch121
import Batch126
import Batch132
import Batch136
import Batch141
import Batch142
import Batch144
import Batch146
import Batch148
import Batch150
import Batch151
import Batch153
import Batch155
import Batch156
import Batch158
import Batch160
import Batch161
import Batch162
import Batch174
import Batch178
import Batch185
import Batch186
import Batch191
import Batch192
import Batch194
import Batch195
import Batch200
import Batch202
import Batch205
import Batch208
import Batch209
import Batch210
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch253
import Batch254
import Batch258
import Batch261
import Batch264
import Batch272
import Batch275
import Batch279
import Batch281
import Batch287
import Batch290
import Batch293
import Batch295
import Batch296
import Batch297
import Batch299
import Batch300
import Batch301
import Batch302
import Batch310
import Batch313
import Batch316
import Batch317
import Batch319
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x3
def keys : List Nat := [1171780746298295371, 2362355022181120902219, 4723538263615943509067, 9445904746485588722763, 28335370677964169577547, 37780103643703460004939, 47224836609442750432331, 66114302540921331287115, 75559035506660621714507, 85003768472399912141899, 103893234403878492996683, 151116899232574945133643, 155839265715444590347339, 160561632198314235561035, 179451098129792816415819, 188895831095532106843211, 198340564061271397270603, 217230029992749978125387, 226674762958489268552779, 236119495924228558980171, 255008961855707139834955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 31 (v := 1171780746298295371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 27 (v := 2362355022181120902219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 99 (v := 4723538263615943509067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 16 (v := 9445904746485588722763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 82 (v := 28335370677964169577547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 103 (v := 37780103643703460004939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 1 (v := 47224836609442750432331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 181 (v := 66114302540921331287115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 162 (v := 75559035506660621714507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 169 (v := 85003768472399912141899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 142 (v := 103893234403878492996683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 158 (v := 151116899232574945133643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 73 (v := 155839265715444590347339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 176 (v := 160561632198314235561035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 112 (v := 179451098129792816415819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 106 (v := 188895831095532106843211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 97 (v := 198340564061271397270603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 48 (v := 217230029992749978125387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 76 (v := 226674762958489268552779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 172 (v := 236119495924228558980171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 107 (v := 255008961855707139834955) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8)]), (288, [(11, 12)]), (320, [(5, 6), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (576, [(5, 6), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (768, [(3, 4), (7, 8)]), (800, [(11, 12)]), (832, [(5, 6), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1056, [(11, 12)]), (1088, [(5, 6), (11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(5, 6), (11, 12)]), (1248, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1312, [(11, 12)]), (1344, [(5, 6), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(5, 6), (11, 12)]), (1504, [(11, 12)]), (2240, [(5, 6), (11, 12)]), (2304, [(3, 4), (7, 8)]), (2368, [(5, 6), (11, 12)]), (2496, [(5, 6), (11, 12)]), (2624, [(5, 6), (11, 12)]), (2752, [(5, 6), (11, 12)]), (2816, [(3, 4), (7, 8)]), (2880, [(5, 6), (11, 12)]), (3008, [(5, 6), (11, 12)]), (3136, [(5, 6), (11, 12)]), (3264, [(5, 6), (11, 12)]), (3328, [(3, 4), (7, 8)]), (3392, [(5, 6), (11, 12)]), (3520, [(5, 6), (11, 12)])]
theorem walked : RowMask.check 1171780746298295371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1171780746298295371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1171780746298295371 keys moves eq walked)
end EmberLeaf5x3
namespace EmberLeaf5x4
def keys : List Nat := [1460011122450007115, 591755821481155658827, 1182051631839861310539, 2362643252557272613963, 2952939062915978265675, 3543234873274683917387, 4723826493992095220811, 5314122304350800872523, 5904418114709506524235, 7085009735426917827659, 9446192976861740434507, 10626784597579151737931, 11807376218296563041355, 14168559459731385648203, 16529742701166208255051, 18890925942601030861899, 19481221752959736513611, 21252109184035853468747, 23613292425470676075595, 25974475666905498682443, 28335658908340321289291, 30696842149775143896139, 33058025391209966502987, 35419208632644789109835, 37780391874079611716683, 38370687684438317368395, 38960983494797023020107, 40141575115514434323531, 42502758356949256930379, 44863941598384079537227, 47225124839818902144075, 48405716460536313447499, 49586308081253724750923, 51947491322688547357771, 54308674564123369964619, 56669857805558192571467, 57260153615916898223179, 59031041046993015178315, 61392224288427837785163, 63753407529862660392011, 66114590771297482998859, 68475774012732305605707, 70836957254167128212555, 73198140495601950819403, 75559323737036773426251, 77920506978471596033099, 80281690219906418639947, 82642873461341241246795, 85004056702776063853643, 87365239944210886460491, 89726423185645709067339, 92087606427080531674187, 94448789668515354281035, 96809972909950176887883, 99171156151384999494731, 101532339392819822101579, 103893522634254644708427, 106254705875689467315275, 108615889117124289922123, 110977072358559112528971, 151117187462951096845387, 152297779083668508148811, 155839553945820742059083, 157020145566538153362507, 160561920428690387272779, 161742512049407798576203, 165284286911560032486475, 170006653394429677700171, 174729019877299322913867, 179451386360168968127563, 184173752843038613341259, 188896119325908258554955, 190076710946625669858379, 193618485808777903768651, 198340852291647548982347, 199521443912364960285771, 203063218774517194196043, 207785585257386839409739, 212507951740256484623435, 217230318223126129837131, 221952684705995775050827, 226675051188865420264523, 231397417671735065478219, 236119784154604710691915, 240842150637474355905611, 245564517120344001119307, 250286883603213646333003, 255009250086083291546699, 259731616568952936760395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 67 (v := 1460011122450007115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 12 (v := 591755821481155658827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 161 (v := 1182051631839861310539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 61 (v := 2362643252557272613963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 98 (v := 2952939062915978265675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 65 (v := 3543234873274683917387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 134 (v := 4723826493992095220811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 61 (v := 5314122304350800872523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 14 (v := 5904418114709506524235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 90 (v := 7085009735426917827659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 47 (v := 9446192976861740434507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 146 (v := 10626784597579151737931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 83 (v := 11807376218296563041355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 107 (v := 14168559459731385648203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 25 (v := 16529742701166208255051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 52 (v := 18890925942601030861899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 82 (v := 19481221752959736513611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 128 (v := 21252109184035853468747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 169 (v := 23613292425470676075595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 0 (v := 25974475666905498682443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 110 (v := 28335658908340321289291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 158 (v := 30696842149775143896139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 132 (v := 33058025391209966502987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 103 (v := 35419208632644789109835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 133 (v := 37780391874079611716683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 177 (v := 38370687684438317368395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 162 (v := 38960983494797023020107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 116 (v := 40141575115514434323531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 148 (v := 42502758356949256930379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 185 (v := 44863941598384079537227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 26 (v := 47225124839818902144075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 49 (v := 48405716460536313447499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 11 (v := 49586308081253724750923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 180 (v := 51947491322688547357771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 186 (v := 54308674564123369964619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 27 (v := 56669857805558192571467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 165 (v := 57260153615916898223179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 163 (v := 59031041046993015178315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 46 (v := 61392224288427837785163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 36 (v := 63753407529862660392011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 2 (v := 66114590771297482998859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 139 (v := 68475774012732305605707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 19 (v := 70836957254167128212555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 109 (v := 73198140495601950819403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 191 (v := 75559323737036773426251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 120 (v := 77920506978471596033099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 20 (v := 80281690219906418639947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 7 (v := 82642873461341241246795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 184 (v := 85004056702776063853643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 135 (v := 87365239944210886460491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 182 (v := 89726423185645709067339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 143 (v := 92087606427080531674187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 102 (v := 94448789668515354281035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 189 (v := 96809972909950176887883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 87 (v := 99171156151384999494731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 28 (v := 101532339392819822101579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 154 (v := 103893522634254644708427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 157 (v := 106254705875689467315275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 86 (v := 108615889117124289922123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 148 (v := 110977072358559112528971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 2 (v := 151117187462951096845387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 63 (v := 152297779083668508148811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 108 (v := 155839553945820742059083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 35 (v := 157020145566538153362507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 15 (v := 160561920428690387272779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 120 (v := 161742512049407798576203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 156 (v := 165284286911560032486475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 174 (v := 170006653394429677700171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 93 (v := 174729019877299322913867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 140 (v := 179451386360168968127563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 181 (v := 184173752843038613341259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 136 (v := 188896119325908258554955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 103 (v := 190076710946625669858379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 19 (v := 193618485808777903768651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 122 (v := 198340852291647548982347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 142 (v := 199521443912364960285771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 174 (v := 203063218774517194196043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 131 (v := 207785585257386839409739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 98 (v := 212507951740256484623435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 61 (v := 217230318223126129837131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 87 (v := 221952684705995775050827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 104 (v := 226675051188865420264523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 134 (v := 231397417671735065478219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 187 (v := 236119784154604710691915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 24 (v := 240842150637474355905611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 3 (v := 245564517120344001119307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 112 (v := 250286883603213646333003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 119 (v := 255009250086083291546699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 146 (v := 259731616568952936760395) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 8), (11, 12)]), (208, [(3, 4), (5, 6), (7, 8), (11, 12)]), (240, [(3, 4), (7, 8), (11, 12)]), (296, [(11, 12)]), (328, [(5, 6), (11, 12)]), (360, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (560, [(3, 4), (7, 8), (11, 12)]), (568, [(11, 12)]), (584, [(5, 6), (11, 12)]), (592, [(3, 4), (5, 6), (7, 8), (11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (624, [(3, 4), (7, 8), (11, 12)]), (632, [(11, 12)]), (688, [(3, 4), (7, 8), (11, 12)]), (720, [(3, 4), (5, 6), (7, 8), (11, 12)]), (752, [(3, 4), (7, 8), (11, 12)]), (808, [(11, 12)]), (840, [(5, 6), (11, 12)]), (872, [(11, 12)]), (2256, [(3, 4), (5, 6), (7, 8), (11, 12)]), (2640, [(3, 4), (5, 6), (7, 8), (11, 12)]), (2768, [(3, 4), (5, 6), (7, 8), (11, 12)])]
theorem walked : RowMask.check 1460011122450007115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1460011122450007115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1460011122450007115 keys moves eq walked)
end EmberLeaf5x4
