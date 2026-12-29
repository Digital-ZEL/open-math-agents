import Batch000
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch056
import Batch057
import Batch070
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch109
import Batch110
import Batch121
import Batch126
import Batch132
import Batch135
import Batch141
import Batch147
import Batch151
import Batch153
import Batch155
import Batch162
import Batch171
import Batch177
import Batch183
import Batch210
import Batch211
import Batch217
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch246
import Batch250
import Batch251
import Batch252
import Batch253
import Batch259
import Batch264
import Batch269
import Batch270
import Batch271
import Batch272
import Batch273
import Batch274
import Batch281
import Batch287
import Batch289
import Batch292
import Batch293
import Batch295
import Batch297
import Batch299
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x0
def keys : List Nat := [14919824690316363, 151115742371653337154635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 40 (v := 14919824690316363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 168 (v := 151115742371653337154635) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 14919824690316363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14919824690316363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14919824690316363 keys moves eq walked)
end DeltaLeaf2x0
namespace DeltaLeaf2x1
def keys : List Nat := [303150200842028107, 1180894770918253331531, 2361486391635664634955, 3542078012353075938379, 4722669633070487241803, 5903261253787898545227, 7083852874505309848651, 8264444495222721152075, 9445036115940132455499, 11806219357374955062347, 18889769081679422882891, 20070360702396834186315, 21250952323114245489739, 22431543943831656793163, 23612135564549068096587, 24792727185266479400011, 25973318805983890703435, 27153910426701302006859, 37779235013158003737675, 40140418254592826344523, 42501601496027648951371, 44862784737462471558219, 47223967978897294165067, 49585151220332116771915, 56668700944636584592459, 59029884186071407199307, 61391067427506229806155, 63752250668941052413003, 75558166876115165447243, 76738758496832576750667, 80280533358984810660939, 81461124979702221964363, 113337098739072327156811, 118059465221941972370507, 151116030602029488866379, 152296622222746900169803, 153477213843464311473227, 154657805464181722776651, 155838397084899134080075, 157018988705616545383499, 158199580326333956686923, 159380171947051367990347, 160560763567768779293771, 162921946809203601900619, 170005496533508069721163, 171186088154225481024587, 172366679774942892328011, 173547271395660303631435, 174727863016377714934859, 175908454637095126238283, 177089046257812537541707, 178269637878529948845131, 188894962464986650575947, 191256145706421473182795, 193617328947856295789643, 195978512189291118396491, 198339695430725941003339, 200700878672160763610187, 207784428396465231430731, 210145611637900054037579, 212506794879334876644427, 214867978120769699251275, 226673894327943812285515, 227854485948661223588939, 231396260810813457499211, 232576852431530868802635, 264452826190900973995083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 91 (v := 303150200842028107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 55 (v := 1180894770918253331531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 90 (v := 2361486391635664634955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 10 (v := 3542078012353075938379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 174 (v := 4722669633070487241803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 158 (v := 5903261253787898545227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 187 (v := 7083852874505309848651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 171 (v := 8264444495222721152075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 103 (v := 9445036115940132455499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 191 (v := 11806219357374955062347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 122 (v := 18889769081679422882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 167 (v := 20070360702396834186315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 65 (v := 21250952323114245489739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 75 (v := 22431543943831656793163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 70 (v := 23612135564549068096587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 90 (v := 24792727185266479400011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 143 (v := 25973318805983890703435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 97 (v := 27153910426701302006859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 190 (v := 37779235013158003737675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 53 (v := 40140418254592826344523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 33 (v := 42501601496027648951371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 128 (v := 44862784737462471558219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 118 (v := 47223967978897294165067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 151 (v := 49585151220332116771915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 173 (v := 56668700944636584592459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 143 (v := 59029884186071407199307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 13 (v := 61391067427506229806155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 21 (v := 63752250668941052413003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 50 (v := 75558166876115165447243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 125 (v := 76738758496832576750667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 89 (v := 80280533358984810660939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 59 (v := 81461124979702221964363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 184 (v := 113337098739072327156811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 100 (v := 118059465221941972370507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 29 (v := 151116030602029488866379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 22 (v := 152296622222746900169803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 140 (v := 153477213843464311473227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 173 (v := 154657805464181722776651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 150 (v := 155838397084899134080075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 2 (v := 157018988705616545383499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 11 (v := 158199580326333956686923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 150 (v := 159380171947051367990347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 74 (v := 160560763567768779293771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 45 (v := 162921946809203601900619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 54 (v := 170005496533508069721163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 148 (v := 171186088154225481024587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 80 (v := 172366679774942892328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 137 (v := 173547271395660303631435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 188 (v := 174727863016377714934859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 190 (v := 175908454637095126238283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 71 (v := 177089046257812537541707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 183 (v := 178269637878529948845131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 1 (v := 188894962464986650575947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 168 (v := 191256145706421473182795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 97 (v := 193617328947856295789643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 56 (v := 195978512189291118396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 22 (v := 198339695430725941003339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 167 (v := 200700878672160763610187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 87 (v := 207784428396465231430731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 15 (v := 210145611637900054037579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 67 (v := 212506794879334876644427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 178 (v := 214867978120769699251275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 157 (v := 226673894327943812285515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 116 (v := 227854485948661223588939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 19 (v := 231396260810813457499211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 144 (v := 232576852431530868802635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 14 (v := 264452826190900973995083) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2976, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (3008, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 303150200842028107 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 303150200842028107) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 303150200842028107 keys moves eq walked)
end DeltaLeaf2x1
namespace DeltaLeaf2x2
def keys : List Nat := [591380576993739851, 1181183001294405043275, 2361774622011816346699, 4722957863446638953547, 7084141104881461560395, 9445324346316284167243, 11806507587751106774091, 18890057312055574594635, 21251240553490397201483, 23612423794925219808331, 25973607036360042415179, 37779523243534155449419, 40140706484968978056267, 42501889726403800663115, 44863072967838623269963, 47224256209273445876811, 49585439450708268483659, 56668989175012736304203, 59030172416447558911051, 61391355657882381517899, 63752538899317204124747, 75558455106491317158987, 80280821589360962372683, 113337386969448478868555, 118059753452318124082251, 151116318832405640578123, 153477502073840463184971, 155838685315275285791819, 158199868556710108398667, 160561051798144931005515, 162922235039579753612363, 170005784763884221432907, 172366968005319044039755, 174728151246753866646603, 177089334488188689253451, 188895250695362802287691, 191256433936797624894539, 193617617178232447501387, 195978800419667270108235, 198339983661102092715083, 200701166902536915321931, 207784716626841383142475, 210145899868276205749323, 212507083109711028356171, 214868266351145850963019, 226674182558319963997259, 231396549041189609210955, 264453114421277125706827, 269175480904146770920523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 142 (v := 591380576993739851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 103 (v := 1181183001294405043275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 139 (v := 2361774622011816346699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 27 (v := 4722957863446638953547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 31 (v := 7084141104881461560395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 144 (v := 9445324346316284167243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 30 (v := 11806507587751106774091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 159 (v := 18890057312055574594635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 91 (v := 21251240553490397201483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 99 (v := 23612423794925219808331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 161 (v := 25973607036360042415179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 41 (v := 37779523243534155449419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 75 (v := 40140706484968978056267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 69 (v := 42501889726403800663115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 147 (v := 44863072967838623269963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 145 (v := 47224256209273445876811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 167 (v := 49585439450708268483659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 188 (v := 56668989175012736304203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 150 (v := 59030172416447558911051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 23 (v := 61391355657882381517899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 26 (v := 63752538899317204124747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 94 (v := 75558455106491317158987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 129 (v := 80280821589360962372683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 21 (v := 113337386969448478868555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 123 (v := 118059753452318124082251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 79 (v := 151116318832405640578123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 188 (v := 153477502073840463184971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 2 (v := 155838685315275285791819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 46 (v := 158199868556710108398667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 114 (v := 160561051798144931005515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 75 (v := 162922235039579753612363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 90 (v := 170005784763884221432907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 106 (v := 172366968005319044039755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 24 (v := 174728151246753866646603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 89 (v := 177089334488188689253451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 44 (v := 188895250695362802287691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 190 (v := 191256433936797624894539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 132 (v := 193617617178232447501387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 75 (v := 195978800419667270108235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 49 (v := 198339983661102092715083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 183 (v := 200701166902536915321931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 101 (v := 207784716626841383142475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 22 (v := 210145899868276205749323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 76 (v := 212507083109711028356171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 183 (v := 214868266351145850963019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 9 (v := 226674182558319963997259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 58 (v := 231396549041189609210955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 42 (v := 264453114421277125706827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 58 (v := 269175480904146770920523) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2976, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (3008, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 591380576993739851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 591380576993739851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 591380576993739851 keys moves eq walked)
end DeltaLeaf2x2
