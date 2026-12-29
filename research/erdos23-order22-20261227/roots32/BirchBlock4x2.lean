import Batch000
import Batch011
import Batch013
import Batch018
import Batch028
import Batch029
import Batch039
import Batch040
import Batch046
import Batch056
import Batch057
import Batch062
import Batch063
import Batch067
import Batch070
import Batch081
import Batch086
import Batch091
import Batch093
import Batch094
import Batch101
import Batch105
import Batch108
import Batch135
import Batch141
import Batch144
import Batch146
import Batch195
import Batch200
import Batch202
import Batch205
import Batch228
import Batch229
import Batch240
import Batch241
import Batch245
import Batch246
import Batch251
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch270
import Batch271
import Batch274
import Batch275
import Batch278
import Batch279
import Batch293
import Batch295
import Batch296
import Batch316
import Batch319
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf4x0
def keys : List Nat := [151115732677537388758091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch228.checked 148 (v := 151115732677537388758091) (by decide +kernel))
ExactSlot.empty)
def moves : PivotRows.Table := []
theorem walked : RowMask.check 5225708741919819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5225708741919819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5225708741919819 keys moves eq walked)
end BirchLeaf4x0
namespace BirchLeaf4x1
def keys : List Nat := [293456084893631563, 590589266443599283275, 1180885076802304934987, 2361476697519716238411, 4722659938954538845259, 7083843180389361452107, 9445026421824184058955, 11806209663259006665803, 14167392904693829272651, 16528576146128651879499, 18889759387563474486347, 21250942628998297093195, 23612125870433119700043, 25973309111867942306891, 28334492353302764913739, 30695675594737587520587, 33056858836172410127435, 35418042077607232734283, 47223958284781345768523, 49585141526216168375371, 51946324767650990982219, 54307508009085813589067, 94447623113477797905483, 96808806354912620512331, 99169989596347443119179, 101531172837782265726027, 151116020907913540469835, 152296612528630951773259, 153477204149348363076683, 155838387390783185683531, 158199570632218008290379, 160560753873652830897227, 162921937115087653504075, 165283120356522476110923, 167644303597957298717771, 170005486839392121324619, 172366670080826943931467, 174727853322261766538315, 177089036563696589145163, 179450219805131411752011, 181811403046566234358859, 184172586288001056965707, 198339685736609992606795, 200700868978044815213643, 203062052219479637820491, 245563350565306444743755, 247924533806741267350603, 250285717048176089957451, 252646900289610912564299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 81 (v := 293456084893631563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 158 (v := 590589266443599283275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 45 (v := 1180885076802304934987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 83 (v := 2361476697519716238411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 164 (v := 4722659938954538845259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 180 (v := 7083843180389361452107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 94 (v := 9445026421824184058955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 186 (v := 11806209663259006665803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 191 (v := 14167392904693829272651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 147 (v := 16528576146128651879499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 113 (v := 18889759387563474486347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 58 (v := 21250942628998297093195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 62 (v := 23612125870433119700043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 137 (v := 25973309111867942306891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 176 (v := 28334492353302764913739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 90 (v := 30695675594737587520587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 60 (v := 33056858836172410127435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 56 (v := 35418042077607232734283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 110 (v := 47223958284781345768523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 149 (v := 49585141526216168375371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 124 (v := 51946324767650990982219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 152 (v := 54307508009085813589067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 32 (v := 94447623113477797905483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 170 (v := 96808806354912620512331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 34 (v := 99169989596347443119179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 16 (v := 101531172837782265726027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 19 (v := 151116020907913540469835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 12 (v := 152296612528630951773259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 133 (v := 153477204149348363076683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 140 (v := 155838387390783185683531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 4 (v := 158199570632218008290379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 65 (v := 160560753873652830897227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 40 (v := 162921937115087653504075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 52 (v := 165283120356522476110923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 70 (v := 167644303597957298717771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 45 (v := 170005486839392121324619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 73 (v := 172366670080826943931467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 180 (v := 174727853322261766538315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 65 (v := 177089036563696589145163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 17 (v := 179450219805131411752011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 104 (v := 181811403046566234358859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 116 (v := 184172586288001056965707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 14 (v := 198339685736609992606795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 165 (v := 200700868978044815213643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 120 (v := 203062052219479637820491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 128 (v := 245563350565306444743755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 18 (v := 247924533806741267350603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 64 (v := 250285717048176089957451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 45 (v := 252646900289610912564299) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 8), (9, 10), (11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (80, [(3, 4), (7, 8), (9, 10), (11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (9, 10), (11, 12)]), (120, [(11, 12)]), (144, [(3, 4), (7, 8), (9, 10), (11, 12)]), (176, [(3, 4), (7, 8), (9, 10), (11, 12)]), (208, [(3, 4), (7, 8), (9, 10), (11, 12)]), (240, [(3, 4), (7, 8), (9, 10), (11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (328, [(11, 12)]), (360, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (528, [(3, 4), (7, 8), (9, 10), (11, 12)]), (544, [(1, 2), (7, 9), (8, 10)]), (560, [(3, 4), (7, 8), (9, 10), (11, 12)]), (576, [(1, 2), (7, 9), (8, 10)]), (592, [(3, 4), (7, 8), (9, 10), (11, 12)]), (608, [(1, 2), (7, 9), (8, 10)]), (624, [(3, 4), (7, 8), (9, 10), (11, 12)]), (656, [(3, 4), (7, 8), (9, 10), (11, 12)]), (688, [(3, 4), (7, 8), (9, 10), (11, 12)]), (720, [(3, 4), (7, 8), (9, 10), (11, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1032, [(11, 12)]), (1056, [(1, 2), (7, 9), (8, 10)]), (1064, [(11, 12)]), (1088, [(1, 2), (7, 9), (8, 10)]), (1096, [(11, 12)]), (1120, [(1, 2), (7, 9), (8, 10)]), (1128, [(11, 12)]), (1288, [(11, 12)]), (1320, [(11, 12)]), (1352, [(11, 12)]), (1384, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)]), (2096, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2128, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2160, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2192, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2224, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2256, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2288, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 5), (4, 8), (5, 11), (7, 12), (8, 12), (9, 11), (10, 12)]), (2560, [(1, 2), (7, 9), (8, 10)]), (2576, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2592, [(1, 2), (7, 9), (8, 10)]), (2608, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2624, [(1, 2), (7, 9), (8, 10)]), (2640, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2656, [(1, 2), (7, 9), (8, 10)]), (2672, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2704, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2736, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2768, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2784, [(0, 12), (1, 7), (2, 6), (3, 9), (4, 5), (5, 11), (6, 7), (7, 9), (8, 12), (10, 11), (11, 12)]), (3072, [(1, 2), (7, 9), (8, 10)]), (3104, [(1, 2), (7, 9), (8, 10)]), (3136, [(1, 2), (7, 9), (8, 10)]), (3168, [(1, 2), (7, 9), (8, 10)]), (3584, [(1, 2), (7, 9), (8, 10)]), (3616, [(1, 2), (7, 9), (8, 10)]), (3648, [(1, 2), (7, 9), (8, 10)]), (3680, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 293456084893631563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 293456084893631563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 293456084893631563 keys moves eq walked)
end BirchLeaf4x1
namespace BirchLeaf4x2
def keys : List Nat := [869916837197055051, 2362053158272019661899, 4723236399706842268747, 7084419641141664875595, 9445602882576487482443, 11806786124011310089291, 14167969365446132696139, 16529152606880955302987, 28335068814055068337227, 30696252055489890944075, 33057435296924713550923, 35418618538359536157771, 51946901228403294405707, 54308084469838117012555, 155838963851535489107019, 158200147092970311713867, 165283696817274779534411, 167644880058709602141259, 184173162748753360389195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 173 (v := 869916837197055051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 170 (v := 2362053158272019661899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 55 (v := 4723236399706842268747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 57 (v := 7084419641141664875595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 172 (v := 9445602882576487482443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 55 (v := 11806786124011310089291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 54 (v := 14167969365446132696139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 190 (v := 16529152606880955302987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 52 (v := 28335068814055068337227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 134 (v := 30696252055489890944075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 96 (v := 33057435296924713550923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 81 (v := 35418618538359536157771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 152 (v := 51946901228403294405707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 172 (v := 54308084469838117012555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 29 (v := 155838963851535489107019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 71 (v := 158200147092970311713867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 103 (v := 165283696817274779534411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 109 (v := 167644880058709602141259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 147 (v := 184173162748753360389195) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(8, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (16, [(3, 4), (7, 8), (9, 10)]), (24, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (40, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (48, [(3, 4), (7, 8), (9, 10)]), (56, [(11, 12)]), (72, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (80, [(3, 4), (7, 8), (9, 10)]), (88, [(11, 12)]), (104, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (112, [(3, 4), (7, 8), (9, 10)]), (120, [(11, 12)]), (144, [(3, 4), (7, 8), (9, 10)]), (176, [(3, 4), (7, 8), (9, 10)]), (208, [(3, 4), (7, 8), (9, 10)]), (240, [(3, 4), (7, 8), (9, 10)]), (256, [(3, 4), (7, 8), (9, 10)]), (264, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (288, [(3, 4), (7, 8), (9, 10)]), (296, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (320, [(3, 4), (7, 8), (9, 10)]), (328, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (352, [(3, 4), (7, 8), (9, 10)]), (360, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (528, [(3, 4), (7, 8), (9, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (560, [(3, 4), (7, 8), (9, 10)]), (576, [(1, 2), (7, 9), (8, 10)]), (592, [(3, 4), (7, 8), (9, 10)]), (608, [(1, 2), (7, 9), (8, 10)]), (624, [(3, 4), (7, 8), (9, 10)]), (640, [(1, 3), (2, 4), (6, 11), (8, 9)]), (656, [(3, 4), (7, 8), (9, 10)]), (672, [(1, 3), (2, 4), (6, 11), (8, 9)]), (688, [(3, 4), (7, 8), (9, 10)]), (720, [(3, 4), (7, 8), (9, 10)]), (752, [(3, 4), (7, 8), (9, 10)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1032, [(1, 2), (7, 9), (8, 10)]), (1056, [(3, 4), (7, 8), (9, 10)]), (1064, [(1, 2), (7, 9), (8, 10)]), (1088, [(3, 4), (7, 8), (9, 10)]), (1096, [(1, 2), (7, 9), (8, 10)]), (1120, [(3, 4), (7, 8), (9, 10)]), (1128, [(1, 2), (7, 9), (8, 10)]), (1280, [(3, 4), (7, 8), (9, 10)]), (1288, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1312, [(3, 4), (7, 8), (9, 10)]), (1320, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1344, [(3, 4), (7, 8), (9, 10)]), (1352, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1376, [(3, 4), (7, 8), (9, 10)]), (1384, [(1, 3), (2, 3), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)]), (2048, [(1, 3), (2, 4), (6, 11), (8, 9)]), (2080, [(1, 3), (2, 4), (6, 11), (8, 9)]), (2176, [(1, 3), (2, 4), (6, 11), (8, 9)]), (2208, [(1, 3), (2, 4), (6, 11), (8, 9)]), (2304, [(3, 4), (7, 8), (9, 10)]), (2336, [(3, 4), (7, 8), (9, 10)]), (2368, [(3, 4), (7, 8), (9, 10)]), (2400, [(3, 4), (7, 8), (9, 10)]), (2432, [(1, 3), (2, 4), (6, 11), (8, 9)]), (2464, [(1, 3), (2, 4), (6, 11), (8, 9)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 5), (4, 8), (5, 11), (7, 12), (8, 12), (9, 11), (10, 12)]), (2560, [(1, 2), (7, 9), (8, 10)]), (2592, [(1, 2), (7, 9), (8, 10)]), (2624, [(1, 2), (7, 9), (8, 10)]), (2656, [(1, 2), (7, 9), (8, 10)]), (2688, [(1, 3), (2, 4), (6, 11), (8, 9)]), (2720, [(1, 3), (2, 4), (6, 11), (8, 9)]), (2752, [(1, 3), (2, 4), (6, 11), (8, 9)]), (2784, [(1, 3), (2, 4), (6, 11), (8, 9)]), (3072, [(3, 4), (7, 8), (9, 10)]), (3104, [(3, 4), (7, 8), (9, 10)]), (3136, [(3, 4), (7, 8), (9, 10)]), (3168, [(3, 4), (7, 8), (9, 10)]), (3328, [(3, 4), (7, 8), (9, 10)]), (3360, [(3, 4), (7, 8), (9, 10)]), (3392, [(3, 4), (7, 8), (9, 10)]), (3424, [(3, 4), (7, 8), (9, 10)]), (3584, [(1, 2), (7, 9), (8, 10)]), (3616, [(1, 2), (7, 9), (8, 10)]), (3648, [(1, 2), (7, 9), (8, 10)]), (3680, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 869916837197055051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 869916837197055051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 869916837197055051 keys moves eq walked)
end BirchLeaf4x2
