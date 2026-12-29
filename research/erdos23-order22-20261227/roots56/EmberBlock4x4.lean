import Batch000
import Batch001
import Batch011
import Batch013
import Batch014
import Batch018
import Batch025
import Batch026
import Batch029
import Batch036
import Batch037
import Batch040
import Batch045
import Batch046
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch069
import Batch070
import Batch071
import Batch078
import Batch079
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch118
import Batch126
import Batch135
import Batch136
import Batch141
import Batch162
import Batch163
import Batch171
import Batch174
import Batch176
import Batch177
import Batch178
import Batch183
import Batch184
import Batch186
import Batch187
import Batch190
import Batch191
import Batch192
import Batch211
import Batch216
import Batch217
import Batch220
import Batch223
import Batch229
import Batch230
import Batch242
import Batch246
import Batch251
import Batch253
import Batch254
import Batch259
import Batch261
import Batch263
import Batch264
import Batch265
import Batch270
import Batch272
import Batch274
import Batch275
import Batch278
import Batch280
import Batch281
import Batch289
import Batch293
import Batch302
import Batch309
import Batch310
import Batch313
import Batch314
import Batch315
import Batch322
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x3
def keys : List Nat := [873860233494463563, 591169670592200115275, 1181465480950905766987, 1771761291309611418699, 2362057101668317070411, 2952352912027022722123, 3542648722385728373835, 4723240343103139677259, 5903831963820550980683, 7084423584537962284107, 8265015205255373587531, 9445606825972784890955, 10035902636331490542667, 10626198446690196194379, 11806790067407607497803, 12987381688125018801227, 14167973308842430104651, 15348564929559841408075, 16529156550277252711499, 17709748170994664014923, 18890339791712075318347, 20070931412429486621771, 21251523033146897925195, 22432114653864309228619, 23612706274581720532043, 24793297895299131835467, 25973889516016543138891, 27154481136733954442315, 28335072757451365745739, 29515664378168777049163, 30696255998886188352587, 31876847619603599656011, 33057439240321010959435, 34238030861038422262859, 35418622481755833566283, 36599214102473244869707, 37779805723190656173131, 38370101533549361824843, 42502172206060301386827, 47224538688929946600523, 47814834499288652252235, 75558737586147817882699, 76149033396506523534411, 76739329206865229186123, 77919920827582640489547, 79100512448300051792971, 80281104069017463096395, 81461695689734874399819, 82642287310452285703243, 83822878931169697006667, 85003470551887108310091, 85593766362245813961803, 86184062172604519613515, 87364653793321930916939, 88545245414039342220363, 113337669449104979592267, 113927965259463685243979, 118060035931974624805963, 122782402414844270019659, 123372698225202975671371, 151116601312062141301835, 153477784553496963908683, 155838967794931786515531, 158200151036366609122379, 160561334277801431729227, 162922517519236254336075, 165283700760671076942923, 167644884002105899549771, 170006067243540722156619, 172367250484975544763467, 174728433726410367370315, 177089616967845189977163, 179450800209280012584011, 181811983450714835190859, 188895533175019303011403, 193617899657888948225099, 198340266140758593438795, 226674465037976464720971, 229035648279411287327819, 231396831520846109934667, 233758014762280932541515, 236119198003715755148363, 238480381245150577755211, 264453396900933626430539, 269175763383803271644235, 273898129866672916857931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 175 (v := 873860233494463563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 184 (v := 591169670592200115275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 131 (v := 1181465480950905766987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 20 (v := 1771761291309611418699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 172 (v := 2362057101668317070411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 82 (v := 2952352912027022722123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 36 (v := 3542648722385728373835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 57 (v := 4723240343103139677259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 181 (v := 5903831963820550980683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 59 (v := 7084423584537962284107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 2 (v := 8265015205255373587531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 173 (v := 9445606825972784890955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 36 (v := 10035902636331490542667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 126 (v := 10626198446690196194379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 56 (v := 11806790067407607497803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 141 (v := 12987381688125018801227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 56 (v := 14167973308842430104651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 127 (v := 15348564929559841408075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 0 (v := 16529156550277252711499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 189 (v := 17709748170994664014923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 180 (v := 18890339791712075318347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 178 (v := 20070931412429486621771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 107 (v := 21251523033146897925195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 82 (v := 22432114653864309228619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 117 (v := 23612706274581720532043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 99 (v := 24793297895299131835467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 173 (v := 25973889516016543138891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 102 (v := 27154481136733954442315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 53 (v := 28335072757451365745739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 4 (v := 29515664378168777049163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 135 (v := 30696255998886188352587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 99 (v := 31876847619603599656011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 98 (v := 33057439240321010959435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 109 (v := 34238030861038422262859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 83 (v := 35418622481755833566283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 107 (v := 36599214102473244869707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 67 (v := 37779805723190656173131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 160 (v := 38370101533549361824843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 91 (v := 42502172206060301386827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 167 (v := 47224538688929946600523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 13 (v := 47814834499288652252235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 123 (v := 75558737586147817882699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 39 (v := 76149033396506523534411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 142 (v := 76739329206865229186123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 109 (v := 77919920827582640489547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 185 (v := 79100512448300051792971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 155 (v := 80281104069017463096395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 74 (v := 81461695689734874399819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 189 (v := 82642287310452285703243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 64 (v := 83822878931169697006667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 152 (v := 85003470551887108310091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 93 (v := 85593766362245813961803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 131 (v := 86184062172604519613515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 128 (v := 87364653793321930916939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 106 (v := 88545245414039342220363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 32 (v := 113337669449104979592267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 60 (v := 113927965259463685243979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 134 (v := 118060035931974624805963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 163 (v := 122782402414844270019659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 28 (v := 123372698225202975671371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 110 (v := 151116601312062141301835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 27 (v := 153477784553496963908683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 31 (v := 155838967794931786515531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 73 (v := 158200151036366609122379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 141 (v := 160561334277801431729227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 99 (v := 162922517519236254336075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 105 (v := 165283700760671076942923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 111 (v := 167644884002105899549771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 110 (v := 170006067243540722156619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 122 (v := 172367250484975544763467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 41 (v := 174728433726410367370315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 101 (v := 177089616967845189977163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 83 (v := 179450800209280012584011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 146 (v := 181811983450714835190859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 70 (v := 188895533175019303011403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 154 (v := 193617899657888948225099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 71 (v := 198340266140758593438795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 37 (v := 226674465037976464720971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 53 (v := 229035648279411287327819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 82 (v := 231396831520846109934667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 40 (v := 233758014762280932541515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 155 (v := 236119198003715755148363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 128 (v := 238480381245150577755211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 53 (v := 264453396900933626430539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 68 (v := 269175763383803271644235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 61 (v := 273898129866672916857931) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (152, [(11, 12)]), (168, [(4, 5), (11, 12)]), (184, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1064, [(4, 5), (11, 12)]), (1080, [(11, 12)]), (1176, [(11, 12)]), (1192, [(4, 5), (11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3296, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 873860233494463563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 873860233494463563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 873860233494463563 keys moves eq walked)
end EmberLeaf4x3
namespace EmberLeaf4x4
def keys : List Nat := [1738551361949598795, 1182330172079360902219, 4724105034231594812491, 5904696654949006115915, 9446471517101240026187, 10627063137818651329611, 14168837999970885239883, 15349429620688296543307, 18891204482840530453579, 20071796103557941757003, 23613570965710175667275, 24794162586427586970699, 28335937448579820880971, 29516529069297232184395, 33058303931449466094667, 34238895552166877398091, 37780670414319111308363, 42503036897188756522059, 47225403380058401735755, 75559602277276273017931, 76740193897993684321355, 80281968760145918231627, 81462560380863329535051, 85004335243015563445323, 86184926863732974748747, 113338534140233434727499, 118060900623103079941195, 122783267105972725154891, 151117466003190596437067, 155839832486060241650763, 160562198968929886864459, 165284565451799532078155, 170006931934669177291851, 174729298417538822505547, 179451664900408467719243, 184174031383278112932939, 226675329729104919856203, 231397696211974565069899, 236120062694844210283595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 103 (v := 1738551361949598795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 1 (v := 1182330172079360902219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 167 (v := 4724105034231594812491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 41 (v := 5904696654949006115915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 76 (v := 9446471517101240026187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 162 (v := 10627063137818651329611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 128 (v := 14168837999970885239883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 153 (v := 15349429620688296543307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 78 (v := 18891204482840530453579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 20 (v := 20071796103557941757003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 189 (v := 23613570965710175667275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 125 (v := 24794162586427586970699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 135 (v := 28335937448579820880971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 29 (v := 29516529069297232184395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 146 (v := 33058303931449466094667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 126 (v := 34238895552166877398091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 162 (v := 37780670414319111308363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 174 (v := 42503036897188756522059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 45 (v := 47225403380058401735755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 28 (v := 75559602277276273017931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 174 (v := 76740193897993684321355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 46 (v := 80281968760145918231627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 100 (v := 81462560380863329535051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 6 (v := 85004335243015563445323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 142 (v := 86184926863732974748747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 92 (v := 113338534140233434727499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 182 (v := 118060900623103079941195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 190 (v := 122783267105972725154891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 37 (v := 151117466003190596437067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 140 (v := 155839832486060241650763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 43 (v := 160562198968929886864459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 177 (v := 165284565451799532078155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 7 (v := 170006931934669177291851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 112 (v := 174729298417538822505547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 164 (v := 179451664900408467719243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 3 (v := 184174031383278112932939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 133 (v := 226675329729104919856203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 160 (v := 231397696211974565069899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 9 (v := 236120062694844210283595) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (304, [(11, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(11, 12)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1184, [(4, 5)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2688, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3648, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3712, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 1738551361949598795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1738551361949598795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1738551361949598795 keys moves eq walked)
end EmberLeaf4x4
