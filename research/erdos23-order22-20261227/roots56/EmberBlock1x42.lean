import Batch011
import Batch013
import Batch017
import Batch028
import Batch036
import Batch039
import Batch046
import Batch053
import Batch054
import Batch056
import Batch062
import Batch078
import Batch081
import Batch086
import Batch090
import Batch091
import Batch093
import Batch099
import Batch101
import Batch105
import Batch118
import Batch131
import Batch140
import Batch174
import Batch184
import Batch239
import Batch258
import Batch269
import Batch278
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x40
def keys : List Nat := [57656368036265264203, 9502389333775555691595, 18947122299514846118987, 28391855265254136546379, 37836588230993426973771, 47281321196732717401163, 151173383819864912102475, 160618116785604202529867, 170062849751343492957259, 179507582717082783384651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 60 (v := 57656368036265264203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 168 (v := 9502389333775555691595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 18 (v := 18947122299514846118987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 123 (v := 28391855265254136546379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 113 (v := 37836588230993426973771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 171 (v := 47281321196732717401163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 88 (v := 151173383819864912102475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 63 (v := 160618116785604202529867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 89 (v := 170062849751343492957259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 12 (v := 179507582717082783384651) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12)]), (192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(0, 2), (1, 9), (2, 6), (3, 10), (4, 6), (5, 7), (6, 11), (7, 12)]), (704, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(11, 12)]), (1536, [(0, 2), (1, 9), (2, 10), (3, 6), (4, 10), (5, 7), (6, 11), (7, 8), (8, 12), (10, 11)]), (1600, [(0, 2), (1, 6), (2, 9), (3, 10), (4, 9), (5, 7), (6, 11), (7, 12), (8, 11), (9, 10), (11, 12)]), (1664, [(0, 2), (1, 9), (2, 10), (3, 6), (4, 10), (5, 7), (6, 11), (7, 8), (8, 12), (10, 11)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 57656368036265264203 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57656368036265264203) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57656368036265264203 keys moves eq walked)
end EmberLeaf1x40
namespace EmberLeaf1x41
def keys : List Nat := [59962211045478958155, 9504695176784769385547, 18949428142524059812939, 37838894074002640667723, 151175689662874125796427, 170065155594352706651211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 85 (v := 59962211045478958155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 190 (v := 9504695176784769385547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 40 (v := 18949428142524059812939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 130 (v := 37838894074002640667723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 110 (v := 151175689662874125796427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 108 (v := 170065155594352706651211) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(0, 2), (1, 9), (2, 7), (3, 10), (4, 7), (5, 6), (6, 11), (7, 12), (11, 12)]), (1024, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1536, [(0, 2), (1, 9), (2, 10), (3, 7), (4, 10), (5, 6), (6, 11), (7, 8), (8, 12), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 7), (2, 9), (3, 10), (4, 9), (5, 6), (6, 11), (7, 12), (8, 12), (9, 10)])]
theorem walked : RowMask.check 59962211045478958155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59962211045478958155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59962211045478958155 keys moves eq walked)
end EmberLeaf1x41
namespace EmberLeaf1x42
def keys : List Nat := [60250441421630669899, 650546251780336321611, 1240842062139041973323, 3602025303573864580171, 4782616924291275883595, 5963208545008687187019, 8324391786443509793867, 9504983407160921097291, 10095279217519626749003, 10685575027878332400715, 13046758269313155007563, 18949716372900211524683, 20130307993617622828107, 22491491235052445434955, 23672082855769856738379, 24852674476487268041803, 27213857717922090648651, 28394449338639501952075, 29575040959356913255499, 31936224200791735862347, 37839182304378792379467, 42561548787248437593163, 76798705788053365392459, 81521072270923010606155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 90 (v := 60250441421630669899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 20 (v := 650546251780336321611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 191 (v := 1240842062139041973323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 115 (v := 3602025303573864580171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 14 (v := 4782616924291275883595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 123 (v := 5963208545008687187019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 74 (v := 8324391786443509793867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 3 (v := 9504983407160921097291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 92 (v := 10095279217519626749003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 166 (v := 10685575027878332400715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 174 (v := 13046758269313155007563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 44 (v := 18949716372900211524683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 29 (v := 20130307993617622828107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 52 (v := 22491491235052445434955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 44 (v := 23672082855769856738379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 116 (v := 24852674476487268041803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 162 (v := 27213857717922090648651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 133 (v := 28394449338639501952075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 79 (v := 29575040959356913255499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 47 (v := 31936224200791735862347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 132 (v := 37839182304378792379467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 92 (v := 42561548787248437593163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 65 (v := 76798705788053365392459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 154 (v := 81521072270923010606155) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5), (9, 10)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5), (9, 10)]), (152, [(11, 12)]), (160, [(4, 5), (9, 10)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 12), (8, 12), (9, 11), (10, 11)]), (208, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 12), (8, 12), (9, 11), (10, 11)]), (224, [(4, 5), (9, 10)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (288, [(4, 5), (9, 10)]), (352, [(4, 5), (9, 10)]), (416, [(4, 5), (9, 10)]), (448, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 12), (8, 12), (9, 11), (10, 11)]), (464, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 12), (8, 12), (9, 11), (10, 11)]), (480, [(4, 5), (9, 10)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (520, [(0, 9), (1, 8), (2, 11), (3, 11), (5, 12), (6, 10), (7, 11), (8, 9), (10, 12), (11, 12)]), (544, [(4, 5), (9, 10)]), (552, [(11, 12)]), (608, [(4, 5), (9, 10)]), (640, [(0, 2), (1, 9), (2, 7), (3, 10), (4, 7), (5, 6), (6, 11), (7, 12), (11, 12)]), (648, [(0, 2), (1, 9), (2, 7), (3, 10), (4, 7), (5, 6), (6, 11), (7, 12), (11, 12)]), (672, [(4, 5), (9, 10)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(4, 5), (9, 10)]), (1048, [(11, 12)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1160, [(4, 5), (9, 10)]), (1168, [(0, 2), (1, 10), (2, 7), (3, 9), (4, 7), (5, 6), (6, 11), (7, 12), (9, 10), (11, 12)]), (1176, [(11, 12)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1536, [(0, 2), (1, 9), (2, 10), (3, 7), (4, 10), (5, 6), (6, 11), (7, 8), (8, 12), (10, 12), (11, 12)]), (1544, [(0, 2), (1, 9), (2, 10), (3, 7), (4, 10), (5, 6), (6, 11), (7, 8), (8, 12), (10, 12), (11, 12)]), (1600, [(0, 2), (1, 9), (2, 10), (3, 6), (4, 10), (5, 7), (6, 12), (7, 8), (8, 11), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 7), (2, 9), (3, 10), (4, 9), (5, 6), (6, 11), (7, 12), (8, 12), (9, 10)]), (1672, [(0, 2), (1, 7), (2, 9), (3, 10), (4, 9), (5, 6), (6, 11), (7, 12), (8, 12), (9, 10)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2048, [(0, 11), (1, 9), (2, 10), (4, 7), (5, 12), (6, 8), (7, 10), (8, 11), (11, 12)]), (2064, [(0, 11), (1, 9), (2, 10), (4, 7), (5, 12), (6, 8), (7, 10), (8, 11), (11, 12)]), (2080, [(4, 5), (9, 10)]), (2096, [(0, 11), (1, 9), (2, 10), (4, 7), (5, 12), (6, 8), (7, 10), (8, 11), (11, 12)]), (2112, [(0, 11), (1, 9), (2, 10), (4, 7), (5, 12), (6, 8), (7, 10), (8, 11), (11, 12)]), (2128, [(0, 11), (1, 9), (2, 10), (4, 7), (5, 12), (6, 8), (7, 10), (8, 11), (11, 12)]), (2144, [(4, 5), (9, 10)]), (2160, [(0, 11), (1, 9), (2, 10), (4, 7), (5, 12), (6, 8), (7, 10), (8, 11), (11, 12)]), (2304, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2320, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2336, [(4, 5), (9, 10)]), (2352, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(4, 5), (9, 10)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 60250441421630669899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 60250441421630669899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 60250441421630669899 keys moves eq walked)
end EmberLeaf1x42
