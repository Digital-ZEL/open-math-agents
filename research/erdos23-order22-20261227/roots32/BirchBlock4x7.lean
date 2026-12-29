import Batch002
import Batch012
import Batch014
import Batch019
import Batch030
import Batch036
import Batch037
import Batch040
import Batch041
import Batch047
import Batch054
import Batch057
import Batch063
import Batch068
import Batch071
import Batch078
import Batch081
import Batch087
import Batch092
import Batch095
import Batch102
import Batch105
import Batch108
import Batch136
import Batch141
import Batch142
import Batch145
import Batch147
import Batch195
import Batch199
import Batch201
import Batch202
import Batch205
import Batch230
import Batch240
import Batch242
import Batch254
import Batch258
import Batch259
import Batch265
import Batch270
import Batch276
import Batch278
import Batch294
import Batch295
import Batch296
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf4x6
def keys : List Nat := [2599299094107325515, 592895109452812977227, 1183190919811518628939, 2363782540528929932363, 4724965781963752539211, 5315261592322458190923, 5905557402681163842635, 7086149023398575146059, 9447332264833397752907, 10627923885550809056331, 11808515506268220359755, 14169698747703042966603, 16530881989137865573451, 18892065230572688180299, 19482361040931393832011, 21253248472007510787147, 23614431713442333393995, 25975614954877156000843, 28336798196311978607691, 30697981437746801214539, 33059164679181623821387, 35420347920616446428235, 47226264127790559462475, 48406855748507970765899, 49587447369225382069323, 51948630610660204676171, 54309813852095027283019, 94449928956487011599435, 95040224766845717251147, 96811112197921834206283, 99172295439356656813131, 101533478680791479419979, 151118326750922754163787, 152298918371640165467211, 153479509992357576770635, 160563059716662044591179, 161743651337379455894603, 162924242958096867198027, 170007792682401335018571, 172368975923836157625419, 179452525648140625445963, 181813708889575448052811, 198341991579619206300747, 199522583200336617604171, 200703174821054028907595, 245565656408315658437707, 247926839649750481044555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 9 (v := 2599299094107325515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 36 (v := 592895109452812977227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 44 (v := 1183190919811518628939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 123 (v := 2363782540528929932363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 63 (v := 4724965781963752539211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 80 (v := 5315261592322458190923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 78 (v := 5905557402681163842635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 148 (v := 7086149023398575146059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 163 (v := 9447332264833397752907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 186 (v := 10627923885550809056331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 137 (v := 11808515506268220359755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 162 (v := 14169698747703042966603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 64 (v := 16530881989137865573451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 143 (v := 18892065230572688180299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 90 (v := 19482361040931393832011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 164 (v := 21253248472007510787147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 19 (v := 23614431713442333393995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 26 (v := 25975614954877156000843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 13 (v := 28336798196311978607691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 6 (v := 30697981437746801214539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 173 (v := 33059164679181623821387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 130 (v := 35420347920616446428235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 103 (v := 47226264127790559462475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 58 (v := 48406855748507970765899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 46 (v := 49587447369225382069323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 18 (v := 51948630610660204676171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 14 (v := 54309813852095027283019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 156 (v := 94449928956487011599435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 140 (v := 95040224766845717251147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 7 (v := 96811112197921834206283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 114 (v := 99172295439356656813131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 35 (v := 101533478680791479419979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 133 (v := 151118326750922754163787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 84 (v := 152298918371640165467211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 42 (v := 153479509992357576770635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 127 (v := 160563059716662044591179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 132 (v := 161743651337379455894603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 113 (v := 162924242958096867198027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 72 (v := 170007792682401335018571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 128 (v := 172368975923836157625419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 40 (v := 179452525648140625445963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 158 (v := 181813708889575448052811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 3 (v := 198341991579619206300747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 145 (v := 199522583200336617604171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 19 (v := 200703174821054028907595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 55 (v := 245565656408315658437707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 30 (v := 247926839649750481044555) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 8), (9, 10), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (9, 10), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 8), (9, 10), (11, 12)]), (208, [(3, 4), (7, 8), (9, 10), (11, 12)]), (240, [(3, 4), (7, 8), (9, 10), (11, 12)]), (296, [(11, 12)]), (328, [(11, 12)]), (360, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (528, [(1, 2), (7, 9), (8, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (560, [(3, 4), (7, 8), (9, 10), (11, 12)]), (576, [(1, 2), (7, 9), (8, 10)]), (592, [(3, 4), (7, 8), (9, 10), (11, 12)]), (608, [(1, 2), (7, 9), (8, 10)]), (624, [(3, 4), (7, 8), (9, 10), (11, 12)]), (688, [(3, 4), (7, 8), (9, 10), (11, 12)]), (720, [(3, 4), (7, 8), (9, 10), (11, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1032, [(1, 2), (7, 9), (8, 10)]), (1056, [(1, 2), (7, 9), (8, 10)]), (1064, [(11, 12)]), (1088, [(1, 2), (7, 9), (8, 10)]), (1096, [(11, 12)]), (1120, [(1, 2), (7, 9), (8, 10)]), (1128, [(11, 12)]), (1320, [(11, 12)]), (1352, [(11, 12)]), (1384, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)]), (2096, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2224, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2560, [(1, 2), (7, 9), (8, 10)]), (2576, [(1, 2), (7, 9), (8, 10)]), (2592, [(1, 2), (7, 9), (8, 10)]), (2608, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2736, [(3, 4), (7, 8), (9, 10), (11, 12)]), (3072, [(1, 2), (7, 9), (8, 10)]), (3104, [(1, 2), (7, 9), (8, 10)]), (3584, [(1, 2), (7, 9), (8, 10)]), (3616, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 2599299094107325515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2599299094107325515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2599299094107325515 keys moves eq walked)
end BirchLeaf4x6
namespace BirchLeaf4x7
def keys : List Nat := [3175759846410749003, 2364359001281233355851, 4725542242716055962699, 7086725484150878569547, 14170275208455346390091, 16531458449890168996939, 33059741139933927244875, 35420924381368749851723, 51949207071412508099659, 54310390312847330706507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 61 (v := 3175759846410749003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 173 (v := 2364359001281233355851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 109 (v := 4725542242716055962699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 3 (v := 7086725484150878569547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 181 (v := 14170275208455346390091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 79 (v := 16531458449890168996939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 187 (v := 33059741139933927244875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 140 (v := 35420924381368749851723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 32 (v := 51949207071412508099659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 24 (v := 54310390312847330706507) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(8, [(2, 3), (6, 7), (10, 11)]), (16, [(3, 4), (7, 8), (9, 10)]), (24, [(2, 3), (6, 7), (10, 11)]), (40, [(2, 3), (6, 7), (10, 11)]), (48, [(3, 4), (7, 8), (9, 10)]), (56, [(11, 12)]), (72, [(2, 3), (6, 7), (10, 11)]), (80, [(3, 4), (7, 8), (9, 10)]), (88, [(2, 3), (6, 7), (10, 11)]), (104, [(2, 3), (6, 7), (10, 11)]), (112, [(3, 4), (7, 8), (9, 10)]), (120, [(11, 12)]), (128, [(2, 3), (6, 7), (10, 11)]), (144, [(3, 4), (7, 8), (9, 10)]), (160, [(2, 3), (6, 7), (10, 11)]), (176, [(3, 4), (7, 8), (9, 10)]), (208, [(3, 4), (7, 8), (9, 10)]), (240, [(3, 4), (7, 8), (9, 10)]), (256, [(3, 4), (7, 8), (9, 10)]), (264, [(2, 3), (6, 7), (10, 11)]), (288, [(3, 4), (7, 8), (9, 10)]), (296, [(2, 3), (6, 7), (10, 11)]), (320, [(3, 4), (7, 8), (9, 10)]), (328, [(2, 3), (6, 7), (10, 11)]), (352, [(3, 4), (7, 8), (9, 10)]), (360, [(2, 3), (6, 7), (10, 11)]), (384, [(2, 3), (6, 7), (10, 11)]), (416, [(2, 3), (6, 7), (10, 11)]), (512, [(1, 2), (7, 9), (8, 10)]), (528, [(3, 4), (7, 8), (9, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (560, [(3, 4), (7, 8), (9, 10)]), (576, [(1, 2), (7, 9), (8, 10)]), (592, [(3, 4), (7, 8), (9, 10)]), (608, [(1, 2), (7, 9), (8, 10)]), (624, [(3, 4), (7, 8), (9, 10)]), (640, [(2, 3), (6, 7), (10, 11)]), (656, [(3, 4), (7, 8), (9, 10)]), (672, [(2, 3), (6, 7), (10, 11)]), (688, [(3, 4), (7, 8), (9, 10)]), (720, [(3, 4), (7, 8), (9, 10)]), (752, [(3, 4), (7, 8), (9, 10)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1032, [(2, 3), (6, 7), (10, 11)]), (1056, [(3, 4), (7, 8), (9, 10)]), (1064, [(2, 3), (6, 7), (10, 11)]), (1088, [(3, 4), (7, 8), (9, 10)]), (1096, [(2, 3), (6, 7), (10, 11)]), (1120, [(3, 4), (7, 8), (9, 10)]), (1128, [(2, 3), (6, 7), (10, 11)]), (1280, [(3, 4), (7, 8), (9, 10)]), (1288, [(2, 3), (6, 7), (10, 11)]), (1312, [(3, 4), (7, 8), (9, 10)]), (1320, [(2, 3), (6, 7), (10, 11)]), (1344, [(3, 4), (7, 8), (9, 10)]), (1352, [(2, 3), (6, 7), (10, 11)]), (1376, [(3, 4), (7, 8), (9, 10)]), (1384, [(2, 3), (6, 7), (10, 11)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)]), (2048, [(2, 3), (6, 7), (10, 11)]), (2080, [(2, 3), (6, 7), (10, 11)]), (2176, [(2, 3), (6, 7), (10, 11)]), (2208, [(2, 3), (6, 7), (10, 11)]), (2304, [(3, 4), (7, 8), (9, 10)]), (2336, [(3, 4), (7, 8), (9, 10)]), (2432, [(2, 3), (6, 7), (10, 11)]), (2464, [(2, 3), (6, 7), (10, 11)]), (2560, [(2, 3), (6, 7), (10, 11)]), (2592, [(2, 3), (6, 7), (10, 11)]), (2688, [(2, 3), (6, 7), (10, 11)]), (2720, [(2, 3), (6, 7), (10, 11)]), (3072, [(3, 4), (7, 8), (9, 10)]), (3104, [(3, 4), (7, 8), (9, 10)]), (3328, [(3, 4), (7, 8), (9, 10)]), (3360, [(3, 4), (7, 8), (9, 10)]), (3584, [(1, 2), (7, 9), (8, 10)]), (3616, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 3175759846410749003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3175759846410749003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3175759846410749003 keys moves eq walked)
end BirchLeaf4x7
