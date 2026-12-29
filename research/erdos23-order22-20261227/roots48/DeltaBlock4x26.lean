import Batch009
import Batch017
import Batch024
import Batch028
import Batch034
import Batch043
import Batch052
import Batch053
import Batch056
import Batch060
import Batch061
import Batch076
import Batch077
import Batch080
import Batch084
import Batch098
import Batch101
import Batch104
import Batch117
import Batch130
import Batch140
import Batch169
import Batch173
import Batch176
import Batch177
import Batch182
import Batch186
import Batch189
import Batch191
import Batch192
import Batch198
import Batch200
import Batch201
import Batch207
import Batch208
import Batch209
import Batch215
import Batch222
import Batch237
import Batch238
import Batch249
import Batch257
import Batch268
import Batch269
import Batch277
import Batch286
import Batch291
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x23
def keys : List Nat := [38046712569120359499, 2399229954003942966347, 4760413195438765573195, 9482779678308410786891, 18927512644047701214283, 28372245609786991641675, 37816978575526282069067, 42539345058395927282763, 47261711541265572496459, 75595910438483443778635, 77957093679918266385483, 80318276921353088992331, 85040643404222734206027, 94485376369962024633419, 103930109335701315060811, 113374842301440605488203, 122819575267179895915595, 151153774164397767197771, 155876140647267412411467, 160598507130137057625163, 170043240095876348052555, 179487973061615638479947, 188932706027354928907339, 193655072510224574121035, 198377438993094219334731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 60 (v := 38046712569120359499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 43 (v := 2399229954003942966347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 151 (v := 4760413195438765573195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 116 (v := 9482779678308410786891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 141 (v := 18927512644047701214283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 121 (v := 28372245609786991641675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 16 (v := 37816978575526282069067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 136 (v := 42539345058395927282763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 16 (v := 47261711541265572496459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 105 (v := 75595910438483443778635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 55 (v := 77957093679918266385483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 39 (v := 80318276921353088992331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 116 (v := 85040643404222734206027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 137 (v := 94485376369962024633419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 125 (v := 103930109335701315060811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 29 (v := 113374842301440605488203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 113 (v := 122819575267179895915595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 104 (v := 151153774164397767197771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 55 (v := 155876140647267412411467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 92 (v := 160598507130137057625163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 115 (v := 170043240095876348052555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 114 (v := 179487973061615638479947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 24 (v := 188932706027354928907339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 139 (v := 193655072510224574121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 61 (v := 198377438993094219334731) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(11, 12)]), (1312, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 38046712569120359499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38046712569120359499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38046712569120359499 keys moves eq walked)
end DeltaLeaf4x23
namespace DeltaLeaf4x24
def keys : List Nat := [38623173321423782987, 1219214794038835086411, 2399806414756246389835, 3580398035473657693259, 4760989656191068996683, 7122172897625891603531, 9483356139060714210379, 10663947759778125513803, 11844539380495536817227, 18928089104800004637771, 20108680725517415941195, 21289272346234827244619, 28372822070539295065163, 29553413691256706368587, 30734005311974117672011, 37817555036278585492555, 42539921519148230706251, 47262288002017875919947, 75596486899235747202123, 76777078519953158505547, 77957670140670569808971, 79138261761387981112395, 80318853382105392415819, 82680036623540215022667, 85041219864975037629515, 86221811485692448932939, 87402403106409860236363, 94485952830714328056907, 95666544451431739360331, 96847136072149150663755, 103930685796453618484299, 105111277417171029787723, 106291869037888441091147, 113375418762192908911691, 122820151727932199339083, 151154350625150070621259, 155876717108019715834955, 160599083590889361048651, 170043816556628651476043, 179488549522367941903435, 188933282488107232330827, 193655648970976877544523, 198378015453846522758219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 84 (v := 38623173321423782987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 64 (v := 1219214794038835086411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 64 (v := 2399806414756246389835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 76 (v := 3580398035473657693259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 171 (v := 4760989656191068996683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 154 (v := 7122172897625891603531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 128 (v := 9483356139060714210379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 98 (v := 10663947759778125513803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 163 (v := 11844539380495536817227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 157 (v := 18928089104800004637771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 144 (v := 20108680725517415941195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 133 (v := 21289272346234827244619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 132 (v := 28372822070539295065163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 34 (v := 29553413691256706368587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 0 (v := 30734005311974117672011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 30 (v := 37817555036278585492555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 147 (v := 42539921519148230706251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 21 (v := 47262288002017875919947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 121 (v := 75596486899235747202123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 166 (v := 76777078519953158505547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 73 (v := 77957670140670569808971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 49 (v := 79138261761387981112395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 53 (v := 80318853382105392415819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 1 (v := 82680036623540215022667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 123 (v := 85041219864975037629515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 66 (v := 86221811485692448932939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 57 (v := 87402403106409860236363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 147 (v := 94485952830714328056907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 114 (v := 95666544451431739360331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 150 (v := 96847136072149150663755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 132 (v := 103930685796453618484299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 121 (v := 105111277417171029787723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 19 (v := 106291869037888441091147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 38 (v := 113375418762192908911691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 115 (v := 122820151727932199339083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 128 (v := 151154350625150070621259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 75 (v := 155876717108019715834955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 104 (v := 160599083590889361048651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 131 (v := 170043816556628651476043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 125 (v := 179488549522367941903435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 38 (v := 188933282488107232330827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 150 (v := 193655648970976877544523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 65 (v := 198378015453846522758219) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 38623173321423782987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38623173321423782987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38623173321423782987 keys moves eq walked)
end DeltaLeaf4x24
namespace DeltaLeaf4x25
def keys : List Nat := [39199634073727206475, 9483932599813017633867, 18928665565552308061259, 28373398531291598488651, 37818131497030888916043, 47262864462770179343435, 75597063359988050625611, 85041796325727341053003, 94486529291466631480395, 103931262257205921907787, 113375995222945212335179, 122820728188684502762571, 151154927085902374044747, 160599660051641664472139, 170044393017380954899531, 179489125983120245326923, 188933858948859535754315, 198378591914598826181707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 96 (v := 39199634073727206475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 134 (v := 9483932599813017633867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 166 (v := 18928665565552308061259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 137 (v := 28373398531291598488651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 37 (v := 37818131497030888916043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 23 (v := 47262864462770179343435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 130 (v := 75597063359988050625611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 126 (v := 85041796325727341053003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 153 (v := 94486529291466631480395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 134 (v := 103931262257205921907787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 45 (v := 113375995222945212335179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 117 (v := 122820728188684502762571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 139 (v := 151154927085902374044747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 110 (v := 160599660051641664472139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 140 (v := 170044393017380954899531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 130 (v := 179489125983120245326923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 42 (v := 188933858948859535754315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 66 (v := 198378591914598826181707) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 39199634073727206475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39199634073727206475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39199634073727206475 keys moves eq walked)
end DeltaLeaf4x25
namespace DeltaLeaf4x26
def keys : List Nat := [40352555578334053451, 2401535797013156660299, 9485085521317624480843, 11846268762752447087691, 18929818487056914908235, 21291001728491737515083, 28374551452796205335627, 30735734694231027942475, 37819284418535495763019, 47264017384274786190411, 75598216281492657472587, 77959399522927480079435, 85042949247231947899979, 87404132488666770506827, 94487682212971238327371, 96848865454406060934219, 103932415178710528754763, 106293598420145351361611, 113377148144449819182155, 122821881110189109609547, 151156080007406980891723, 160600812973146271319115, 170045545938885561746507, 179490278904624852173899, 188935011870364142601291, 198379744836103433028683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 166 (v := 40352555578334053451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 103 (v := 2401535797013156660299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 3 (v := 9485085521317624480843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 3 (v := 11846268762752447087691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 28 (v := 18929818487056914908235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 152 (v := 21291001728491737515083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 185 (v := 28374551452796205335627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 15 (v := 30735734694231027942475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 97 (v := 37819284418535495763019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 61 (v := 47264017384274786190411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 174 (v := 75598216281492657472587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 88 (v := 77959399522927480079435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 156 (v := 85042949247231947899979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 63 (v := 87404132488666770506827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 176 (v := 94487682212971238327371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 154 (v := 96848865454406060934219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 153 (v := 103932415178710528754763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 20 (v := 106293598420145351361611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 79 (v := 113377148144449819182155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 134 (v := 122821881110189109609547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 16 (v := 151156080007406980891723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 167 (v := 160600812973146271319115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 1 (v := 170045545938885561746507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 172 (v := 179490278904624852173899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 101 (v := 188935011870364142601291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 101 (v := 198379744836103433028683) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 40352555578334053451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40352555578334053451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40352555578334053451 keys moves eq walked)
end DeltaLeaf4x26
