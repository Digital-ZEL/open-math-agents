import Batch007
import Batch008
import Batch012
import Batch016
import Batch023
import Batch028
import Batch033
import Batch034
import Batch039
import Batch043
import Batch046
import Batch051
import Batch056
import Batch060
import Batch062
import Batch075
import Batch078
import Batch084
import Batch089
import Batch093
import Batch097
import Batch103
import Batch116
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch168
import Batch176
import Batch181
import Batch185
import Batch198
import Batch236
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch257
import Batch268
import Batch271
import Batch273
import Batch274
import Batch307
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x44
def keys : List Nat := [22505349634809332811, 1203096970352220636235, 2383688591069631939659, 3564280211787043243083, 4744871832504454546507, 5925463453221865849931, 7106055073939277153355, 9467238315374099760203, 10647829936091511063627, 11828421556808922367051, 13009013177526333670475, 18911971281113390187595, 21273154522548212794443, 28356704246852680614987, 30717887488287503221835, 37801437212591971042379, 40162620454026793649227, 47246170178331261469771, 49607353419766084076619, 75580369075549132751947, 77941552316983955358795, 80302735558418777965643, 82663918799853600572491, 151138232801463456171083, 160582965767202746598475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 147 (v := 22505349634809332811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 156 (v := 1203096970352220636235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 83 (v := 2383688591069631939659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 27 (v := 3564280211787043243083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 185 (v := 4744871832504454546507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 1 (v := 5925463453221865849931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 58 (v := 7106055073939277153355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 135 (v := 9467238315374099760203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 60 (v := 10647829936091511063627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 60 (v := 11828421556808922367051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 126 (v := 13009013177526333670475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 126 (v := 18911971281113390187595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 37 (v := 21273154522548212794443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 175 (v := 28356704246852680614987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 127 (v := 30717887488287503221835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 14 (v := 37801437212591971042379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 43 (v := 40162620454026793649227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 86 (v := 47246170178331261469771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 142 (v := 49607353419766084076619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 64 (v := 75580369075549132751947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 15 (v := 77941552316983955358795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 105 (v := 80302735558418777965643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 165 (v := 82663918799853600572491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 18 (v := 151138232801463456171083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 21 (v := 160582965767202746598475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 8), (5, 10), (6, 10), (7, 10), (8, 9), (9, 11), (10, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (320, [(0, 6), (4, 12), (5, 11), (10, 12)]), (352, [(0, 6), (4, 12), (5, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (528, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (560, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (576, [(0, 6), (1, 2), (4, 11), (5, 12), (8, 9), (9, 11), (10, 12)]), (592, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (608, [(0, 6), (1, 2), (4, 11), (5, 12), (8, 9), (9, 11), (10, 12)]), (624, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (656, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (688, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (752, [(11, 12)]), (1280, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1312, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1344, [(0, 6), (4, 12), (5, 11), (10, 12)]), (1376, [(0, 6), (4, 12), (5, 11), (10, 12)]), (2304, [(0, 11), (1, 4), (2, 9), (3, 12), (4, 5), (5, 6), (6, 8), (7, 10), (8, 11), (10, 11), (11, 12)]), (2432, [(0, 11), (1, 4), (2, 9), (3, 12), (4, 5), (5, 6), (6, 8), (7, 10), (8, 11), (10, 11), (11, 12)]), (3072, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3328, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 12)])]
theorem walked : RowMask.check 22505349634809332811 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22505349634809332811) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22505349634809332811 keys moves eq walked)
end FjordLeaf0x44
namespace FjordLeaf0x45
def keys : List Nat := [23081810387112756299, 9467814776126403183691, 18912547741865693611083, 37802013673344274465867, 75580945536301436175435, 94470411467780017030219, 151138809262215759594571, 170028275193694340449355, 226696672988130083013707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 176 (v := 23081810387112756299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 154 (v := 9467814776126403183691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 155 (v := 18912547741865693611083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 35 (v := 37802013673344274465867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 90 (v := 75580945536301436175435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 37 (v := 94470411467780017030219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 45 (v := 151138809262215759594571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 13 (v := 170028275193694340449355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 154 (v := 226696672988130083013707) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 10), (3, 11), (4, 10), (5, 12), (6, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (3328, [(0, 10), (1, 9), (2, 7), (3, 12), (4, 12), (5, 12), (6, 11), (9, 10), (11, 12)])]
theorem walked : RowMask.check 23081810387112756299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23081810387112756299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23081810387112756299 keys moves eq walked)
end FjordLeaf0x45
namespace FjordLeaf0x46
def keys : List Nat := [23370040763264468043, 613665851121970119755, 1203961661480675771467, 2384553282198087074891, 3565144902915498378315, 4745736523632909681739, 5926328144350320985163, 7106919765067732288587, 8287511385785143592011, 9468103006502554895435, 10648694627219966198859, 11829286247937377502283, 13009877868654788805707, 18912835972241845322827, 19503131782600550974539, 21274019213676667929675, 23635202455111490536523, 25996385696546313143371, 28357568937981135750219, 30718752179415958357067, 37802301903720426177611, 40163485145155248784459, 42524668386590071391307, 44885851628024893998155, 75581233766677587887179, 77942417008112410494027, 151139097492591911306315, 152319689113309322609739, 153500280734026733913163, 154680872354744145216587, 155861463975461556520011, 157042055596178967823435, 158222647216896379126859, 159403238837613790430283, 170028563424070492161099, 172389746665505314767947, 174750929906940137374795, 177112113148374959981643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 186 (v := 23370040763264468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 157 (v := 613665851121970119755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 161 (v := 1203961661480675771467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 89 (v := 2384553282198087074891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 32 (v := 3565144902915498378315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 0 (v := 4745736523632909681739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 5 (v := 5926328144350320985163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 64 (v := 7106919765067732288587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 24 (v := 8287511385785143592011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 162 (v := 9468103006502554895435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 65 (v := 10648694627219966198859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 64 (v := 11829286247937377502283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 131 (v := 13009877868654788805707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 165 (v := 18912835972241845322827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 133 (v := 19503131782600550974539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 41 (v := 21274019213676667929675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 23 (v := 23635202455111490536523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 20 (v := 25996385696546313143371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 180 (v := 28357568937981135750219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 131 (v := 30718752179415958357067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 42 (v := 37802301903720426177611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 47 (v := 40163485145155248784459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 26 (v := 42524668386590071391307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 105 (v := 44885851628024893998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 99 (v := 75581233766677587887179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 16 (v := 77942417008112410494027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 55 (v := 151139097492591911306315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 48 (v := 152319689113309322609739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 151 (v := 153500280734026733913163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 81 (v := 154680872354744145216587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 153 (v := 155861463975461556520011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 143 (v := 157042055596178967823435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 35 (v := 158222647216896379126859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 27 (v := 159403238837613790430283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 23 (v := 170028563424070492161099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 62 (v := 172389746665505314767947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 83 (v := 174750929906940137374795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 153 (v := 177112113148374959981643) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(0, 7), (1, 10), (2, 11), (3, 11), (4, 10), (5, 12), (6, 9), (7, 11), (8, 11), (9, 10), (10, 12), (11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (208, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (224, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (240, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (520, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 11), (8, 9), (9, 10), (11, 12)]), (528, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 11), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (560, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 11), (11, 12)]), (568, [(11, 12)]), (592, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 11), (11, 12)]), (624, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 11), (11, 12)]), (640, [(0, 7), (1, 2), (2, 10), (3, 11), (4, 10), (5, 12), (6, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (648, [(0, 3), (1, 10), (2, 11), (3, 12), (4, 12), (5, 6), (6, 7), (7, 9), (8, 10), (9, 11), (10, 12)]), (656, [(0, 7), (1, 2), (2, 10), (3, 11), (4, 10), (5, 12), (6, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (664, [(11, 12)]), (672, [(0, 7), (1, 2), (2, 10), (3, 11), (4, 10), (5, 12), (6, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (680, [(11, 12)]), (688, [(0, 7), (1, 2), (2, 10), (3, 11), (4, 10), (5, 12), (6, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (696, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (736, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (752, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (1088, [(0, 10), (1, 9), (2, 7), (5, 12), (6, 11)]), (1120, [(0, 10), (1, 9), (2, 7), (5, 12), (6, 11)]), (1280, [(0, 10), (1, 9), (2, 7), (5, 12), (6, 11), (9, 10), (11, 12)]), (1312, [(0, 10), (1, 9), (2, 7), (5, 12), (6, 11), (9, 10), (11, 12)]), (1344, [(0, 10), (1, 9), (2, 7), (5, 12), (6, 11), (9, 10), (11, 12)]), (1376, [(0, 10), (1, 9), (2, 7), (5, 12), (6, 11), (9, 10), (11, 12)]), (3072, [(0, 10), (1, 3), (2, 7), (3, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3104, [(0, 10), (1, 3), (2, 7), (3, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3136, [(0, 10), (1, 3), (2, 7), (3, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3168, [(0, 10), (1, 3), (2, 7), (3, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3328, [(0, 10), (1, 3), (2, 7), (3, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3360, [(0, 10), (1, 3), (2, 7), (3, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3392, [(0, 10), (1, 3), (2, 7), (3, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3424, [(0, 10), (1, 3), (2, 7), (3, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)])]
theorem walked : RowMask.check 23370040763264468043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23370040763264468043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23370040763264468043 keys moves eq walked)
end FjordLeaf0x46
namespace FjordLeaf0x47
def keys : List Nat := [23658271139416179787, 1204249891856827483211, 2384841512574238786635, 4746024754009061393483, 7107207995443884000331, 9468391236878706607179, 11829574478313529214027, 18913124202617997034571, 21274307444052819641419, 23635490685487642248267, 25996673926922464855115, 28357857168357287461963, 30719040409792110068811, 151139385722968063018059, 153500568964402885624907, 155861752205837708231755, 158222935447272530838603, 170028851654446643872843, 172390034895881466479691, 174751218137316289086539, 177112401378751111693387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 1 (v := 23658271139416179787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 168 (v := 1204249891856827483211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 96 (v := 2384841512574238786635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 7 (v := 4746024754009061393483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 70 (v := 7107207995443884000331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 167 (v := 9468391236878706607179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 69 (v := 11829574478313529214027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 172 (v := 18913124202617997034571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 46 (v := 21274307444052819641419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 28 (v := 23635490685487642248267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 22 (v := 25996673926922464855115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 185 (v := 28357857168357287461963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 135 (v := 30719040409792110068811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 62 (v := 151139385722968063018059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 158 (v := 153500568964402885624907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 160 (v := 155861752205837708231755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 41 (v := 158222935447272530838603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 29 (v := 170028851654446643872843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 66 (v := 172390034895881466479691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 87 (v := 174751218137316289086539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 154 (v := 177112401378751111693387) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(0, 4), (1, 10), (2, 11), (3, 8), (5, 12), (6, 9), (8, 10), (9, 11), (11, 12)]), (176, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (208, [(11, 12)]), (224, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (512, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (528, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (544, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (560, [(11, 12)]), (576, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (592, [(11, 12)]), (608, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 8), (5, 12), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (624, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 10), (3, 11), (4, 10), (5, 12), (6, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (656, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (672, [(0, 7), (1, 2), (2, 10), (3, 11), (4, 10), (5, 12), (6, 9), (8, 11), (9, 10), (10, 12), (11, 12)]), (688, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(11, 12)]), (736, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (752, [(11, 12)]), (1024, [(0, 10), (1, 4), (2, 9), (3, 7), (4, 7), (5, 12), (6, 11), (7, 8), (8, 10), (11, 12)]), (1056, [(0, 10), (1, 4), (2, 9), (3, 7), (4, 7), (5, 12), (6, 11), (7, 8), (8, 10), (11, 12)]), (1088, [(0, 10), (1, 4), (2, 9), (3, 7), (4, 7), (5, 12), (6, 11), (7, 8), (8, 10), (11, 12)]), (1120, [(0, 10), (1, 4), (2, 9), (3, 7), (4, 7), (5, 12), (6, 11), (7, 8), (8, 10), (11, 12)]), (1280, [(0, 10), (1, 4), (2, 9), (3, 7), (4, 7), (5, 12), (6, 11), (7, 8), (8, 10), (9, 10), (11, 12)]), (1312, [(0, 10), (1, 4), (2, 9), (3, 7), (4, 7), (5, 12), (6, 11), (7, 8), (8, 10), (9, 10), (11, 12)]), (1344, [(0, 10), (1, 4), (2, 9), (3, 7), (4, 7), (5, 12), (6, 11), (7, 8), (8, 10), (9, 10), (11, 12)]), (1376, [(0, 10), (1, 4), (2, 9), (3, 7), (4, 7), (5, 12), (6, 11), (7, 8), (8, 10), (9, 10), (11, 12)]), (3072, [(0, 10), (1, 4), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3104, [(0, 10), (1, 4), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3136, [(0, 10), (1, 4), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3168, [(0, 10), (1, 4), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3328, [(0, 10), (1, 4), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3360, [(0, 10), (1, 4), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3392, [(0, 10), (1, 4), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3424, [(0, 10), (1, 4), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)])]
theorem walked : RowMask.check 23658271139416179787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23658271139416179787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23658271139416179787 keys moves eq walked)
end FjordLeaf0x47
