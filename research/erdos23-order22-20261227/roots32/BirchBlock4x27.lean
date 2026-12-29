import Batch010
import Batch013
import Batch017
import Batch024
import Batch028
import Batch035
import Batch039
import Batch044
import Batch053
import Batch056
import Batch061
import Batch062
import Batch066
import Batch067
import Batch069
import Batch077
import Batch084
import Batch085
import Batch090
import Batch093
import Batch099
import Batch104
import Batch140
import Batch141
import Batch144
import Batch146
import Batch147
import Batch238
import Batch241
import Batch244
import Batch249
import Batch252
import Batch257
import Batch259
import Batch260
import Batch262
import Batch263
import Batch295
import Batch296
import Batch297
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf4x26
def keys : List Nat := [46410316269167510603, 636706126627873162315, 1227001936986578814027, 2407593557703990117451, 4768776799138812724299, 7129960040573635331147, 9491143282008457937995, 10671734902725869241419, 11852326523443280544843, 14213509764878103151691, 16574693006312925758539, 18935876247747748365387, 21297059489182570972235, 23658242730617393579083, 26019425972052216185931, 28380609213487038792779, 30741792454921861399627, 47270075144965619647563, 48450666765683030950987, 49631258386400442254411, 51992441627835264861259, 54353624869270087468107, 151162137768097814348875, 152342729388815225652299, 153523321009532636955723, 155884504250967459562571, 158245687492402282169419, 160606870733837104776267, 161787462354554516079691, 162968053975271927383115, 165329237216706749989963, 167690420458141572596811, 198385802596794266485835, 199566394217511677789259, 200746985838229089092683, 203108169079663911699531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 84 (v := 46410316269167510603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 8 (v := 636706126627873162315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 133 (v := 1227001936986578814027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 152 (v := 2407593557703990117451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 106 (v := 4768776799138812724299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 32 (v := 7129960040573635331147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 65 (v := 9491143282008457937995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 138 (v := 10671734902725869241419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 41 (v := 11852326523443280544843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 45 (v := 14213509764878103151691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 138 (v := 16574693006312925758539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 122 (v := 18935876247747748365387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 187 (v := 21297059489182570972235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 1 (v := 23658242730617393579083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 76 (v := 26019425972052216185931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 35 (v := 28380609213487038792779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 34 (v := 30741792454921861399627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 93 (v := 47270075144965619647563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 135 (v := 48450666765683030950987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 46 (v := 49631258386400442254411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 82 (v := 51992441627835264861259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 151 (v := 54353624869270087468107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 122 (v := 151162137768097814348875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 82 (v := 152342729388815225652299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 79 (v := 153523321009532636955723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 101 (v := 155884504250967459562571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 93 (v := 158245687492402282169419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 187 (v := 160606870733837104776267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 14 (v := 161787462354554516079691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 143 (v := 162968053975271927383115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 163 (v := 165329237216706749989963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 178 (v := 167690420458141572596811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 108 (v := 198385802596794266485835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 157 (v := 199566394217511677789259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 105 (v := 200746985838229089092683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 41 (v := 203108169079663911699531) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 8), (9, 10), (11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (80, [(3, 4), (7, 8), (9, 10), (11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (9, 10), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 8), (9, 10), (11, 12)]), (208, [(3, 4), (7, 8), (9, 10), (11, 12)]), (240, [(3, 4), (7, 8), (9, 10), (11, 12)]), (264, [(0, 3), (1, 9), (2, 3), (3, 11), (4, 7), (5, 12), (6, 11), (7, 8), (8, 9), (10, 12)]), (296, [(11, 12)]), (328, [(11, 12)]), (360, [(11, 12)]), (448, [(0, 8), (2, 4), (3, 12), (4, 9), (5, 11), (6, 8), (7, 8), (10, 12)]), (480, [(0, 8), (2, 4), (3, 12), (4, 9), (5, 11), (6, 8), (7, 8), (10, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (528, [(1, 2), (7, 9), (8, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (560, [(3, 4), (7, 8), (9, 10), (11, 12)]), (576, [(1, 2), (7, 9), (8, 10)]), (592, [(3, 4), (7, 8), (9, 10), (11, 12)]), (608, [(1, 2), (7, 9), (8, 10)]), (624, [(3, 4), (7, 8), (9, 10), (11, 12)]), (688, [(3, 4), (7, 8), (9, 10), (11, 12)]), (720, [(3, 4), (7, 8), (9, 10), (11, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1032, [(1, 2), (7, 9), (8, 10)]), (1056, [(1, 2), (7, 9), (8, 10)]), (1064, [(11, 12)]), (1088, [(1, 2), (7, 9), (8, 10)]), (1096, [(11, 12)]), (1120, [(1, 2), (7, 9), (8, 10)]), (1128, [(11, 12)]), (1280, [(0, 8), (1, 4), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 9), (9, 11), (10, 12)]), (1288, [(0, 3), (1, 7), (2, 3), (3, 11), (4, 9), (5, 12), (6, 7), (7, 10), (8, 11), (10, 12), (11, 12)]), (1312, [(0, 8), (1, 4), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 9), (9, 11), (10, 12)]), (1320, [(11, 12)]), (1344, [(0, 8), (1, 4), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 9), (9, 11), (10, 12)]), (1352, [(11, 12)]), (1376, [(0, 8), (1, 4), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 9), (9, 11), (10, 12)]), (1384, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)]), (2096, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2128, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2160, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2224, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2256, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2288, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2560, [(1, 2), (7, 9), (8, 10)]), (2576, [(1, 2), (7, 9), (8, 10)]), (2592, [(1, 2), (7, 9), (8, 10)]), (2608, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2624, [(1, 2), (7, 9), (8, 10)]), (2640, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2656, [(1, 2), (7, 9), (8, 10)]), (2672, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2736, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2768, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2784, [(0, 12), (1, 7), (2, 6), (3, 9), (4, 5), (5, 11), (6, 7), (7, 9), (8, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 46410316269167510603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46410316269167510603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46410316269167510603 keys moves eq walked)
end BirchLeaf4x26
namespace BirchLeaf4x27
def keys : List Nat := [47563237773774357579, 1228154858491185661003, 2408746479208596964427, 3589338099926008267851, 4769929720643419571275, 5950521341360830874699, 7131112962078242178123, 9492296203513064784971, 10672887824230476088395, 11853479444947887391819, 13034071065665298695243, 14214662686382709998667, 15395254307100121302091, 16575845927817532605515, 18937029169252355212363, 21298212410687177819211, 23659395652122000426059, 26020578893556823032907, 28381762134991645639755, 30742945376426468246603, 47271228066470226494539, 48451819687187637797963, 49632411307905049101387, 50813002928622460404811, 51993594549339871708235, 53174186170057283011659, 54354777790774694315083, 151163290689602421195851, 155885657172472066409547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 110 (v := 47563237773774357579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 148 (v := 1228154858491185661003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 177 (v := 2408746479208596964427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 100 (v := 3589338099926008267851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 128 (v := 4769929720643419571275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 101 (v := 5950521341360830874699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 44 (v := 7131112962078242178123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 84 (v := 9492296203513064784971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 139 (v := 10672887824230476088395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 53 (v := 11853479444947887391819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 163 (v := 13034071065665298695243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 58 (v := 14214662686382709998667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 122 (v := 15395254307100121302091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 142 (v := 16575845927817532605515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 145 (v := 18937029169252355212363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 13 (v := 21298212410687177819211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 17 (v := 23659395652122000426059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 80 (v := 26020578893556823032907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 52 (v := 28381762134991645639755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 41 (v := 30742945376426468246603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 107 (v := 47271228066470226494539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 136 (v := 48451819687187637797963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 52 (v := 49632411307905049101387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 117 (v := 50813002928622460404811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 89 (v := 51993594549339871708235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 145 (v := 53174186170057283011659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 152 (v := 54354777790774694315083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 146 (v := 151163290689602421195851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 123 (v := 155885657172472066409547) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(8, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (24, [(11, 12)]), (40, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (56, [(11, 12)]), (72, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (9, 10), (11, 12)]), (120, [(11, 12)]), (240, [(3, 4), (7, 8), (9, 10), (11, 12)]), (264, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (296, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (328, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (360, [(11, 12)]), (448, [(0, 8), (2, 4), (3, 12), (4, 9), (5, 11), (6, 8), (7, 8), (10, 12)]), (480, [(0, 8), (2, 4), (3, 12), (4, 9), (5, 11), (6, 8), (7, 8), (10, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (528, [(1, 2), (7, 9), (8, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (560, [(1, 2), (7, 9), (8, 10)]), (576, [(1, 2), (7, 9), (8, 10)]), (592, [(1, 2), (7, 9), (8, 10)]), (608, [(1, 2), (7, 9), (8, 10)]), (624, [(3, 4), (7, 8), (9, 10), (11, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1032, [(1, 2), (7, 9), (8, 10)]), (1056, [(1, 2), (7, 9), (8, 10)]), (1064, [(1, 2), (7, 9), (8, 10)]), (1088, [(1, 2), (7, 9), (8, 10)]), (1096, [(1, 2), (7, 9), (8, 10)]), (1120, [(1, 2), (7, 9), (8, 10)]), (1128, [(11, 12)]), (1280, [(0, 8), (1, 4), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 9), (9, 11), (10, 12)]), (1288, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1312, [(0, 8), (1, 4), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 9), (9, 11), (10, 12)]), (1320, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1344, [(0, 8), (1, 4), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 9), (9, 11), (10, 12)]), (1352, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1376, [(0, 8), (1, 4), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 10), (8, 9), (9, 11), (10, 12)]), (1384, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)]), (2064, [(0, 11), (1, 3), (2, 8), (3, 10), (4, 5), (5, 12), (6, 9), (8, 11), (9, 12)]), (2128, [(0, 11), (1, 3), (2, 8), (3, 10), (4, 5), (5, 12), (6, 9), (8, 11), (9, 12)]), (2176, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 10), (5, 12), (6, 11), (7, 9), (8, 9), (10, 12), (11, 12)]), (2192, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 10), (5, 12), (6, 11), (7, 9), (8, 9), (10, 12), (11, 12)]), (2240, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 10), (5, 12), (6, 11), (7, 9), (8, 9), (10, 12), (11, 12)]), (2256, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 10), (5, 12), (6, 11), (7, 9), (8, 9), (10, 12), (11, 12)]), (2560, [(1, 2), (7, 9), (8, 10)]), (2576, [(1, 2), (7, 9), (8, 10)]), (2624, [(1, 2), (7, 9), (8, 10)]), (2640, [(1, 2), (7, 9), (8, 10)]), (2688, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 10), (5, 12), (6, 11), (7, 9), (9, 12)]), (2704, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 10), (5, 12), (6, 11), (7, 9), (9, 12)]), (2752, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 10), (5, 12), (6, 11), (7, 9), (9, 12)]), (2768, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 10), (5, 12), (6, 11), (7, 9), (9, 12)])]
theorem walked : RowMask.check 47563237773774357579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47563237773774357579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47563237773774357579 keys moves eq walked)
end BirchLeaf4x27
