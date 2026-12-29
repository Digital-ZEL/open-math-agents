import Batch008
import Batch009
import Batch010
import Batch016
import Batch017
import Batch023
import Batch024
import Batch028
import Batch034
import Batch035
import Batch043
import Batch044
import Batch051
import Batch052
import Batch053
import Batch056
import Batch060
import Batch061
import Batch062
import Batch076
import Batch077
import Batch080
import Batch081
import Batch084
import Batch085
import Batch086
import Batch098
import Batch099
import Batch101
import Batch103
import Batch104
import Batch117
import Batch118
import Batch124
import Batch125
import Batch140
import Batch144
import Batch237
import Batch238
import Batch244
import Batch249
import Batch252
import Batch257
import Batch258
import Batch260
import Batch268
import Batch271
import Batch277
import Batch279
import Batch286
import Batch287
import Batch288
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf3x29
def keys : List Nat := [24523526315189404747, 1205115147032600708171, 2385706767750012011595, 3566298388467423315019, 4746890009184834618443, 7108073250619657225291, 9469256492054479832139, 10649848112771891135563, 11830439733489302438987, 13011031354206713742411, 18913989457793770259531, 20094581078511181562955, 21275172699228592866379, 22455764319946004169803, 28358722423533060686923, 29539314044250471990347, 30719905664967883293771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 27 (v := 24523526315189404747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 174 (v := 1205115147032600708171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 121 (v := 2385706767750012011595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 40 (v := 3566298388467423315019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 29 (v := 4746890009184834618443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 75 (v := 7108073250619657225291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 183 (v := 9469256492054479832139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 72 (v := 10649848112771891135563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 85 (v := 11830439733489302438987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 134 (v := 13011031354206713742411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 5 (v := 18913989457793770259531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 112 (v := 20094581078511181562955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 66 (v := 21275172699228592866379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 23 (v := 22455764319946004169803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 9 (v := 28358722423533060686923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 11 (v := 29539314044250471990347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 138 (v := 30719905664967883293771) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (9, 11), (10, 11), (11, 12)]), (1040, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (9, 11), (10, 11), (11, 12)]), (1088, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (9, 11), (10, 11), (11, 12)]), (1280, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (10, 12), (11, 12)]), (1296, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2048, [(10, 11)]), (2064, [(10, 11)]), (2112, [(10, 11)]), (2304, [(10, 11)]), (2320, [(10, 11)]), (2368, [(10, 11)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3088, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3136, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3328, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)])]
theorem walked : RowMask.check 24523526315189404747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24523526315189404747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24523526315189404747 keys moves eq walked)
end BirchLeaf3x29
namespace BirchLeaf3x30
def keys : List Nat := [36917432489713009739, 151152644884318359848011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 7 (v := 36917432489713009739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 52 (v := 151152644884318359848011) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36917432489713009739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36917432489713009739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36917432489713009739 keys moves eq walked)
end BirchLeaf3x30
namespace BirchLeaf3x31
def keys : List Nat := [37493893242016433227, 1218085513959427736651, 2398677134676839040075, 4759860376111661646923, 7121043617546484253771, 9482226858981306860619, 11843410100416129467467, 18926959824720597288011, 21288143066155419894859, 28371692790459887715403, 30732876031894710322251, 37816425756199178142795, 40177608997634000749643, 47261158721938468570187, 49622341963373291177035, 151153221345070663271499, 153514404586505485878347, 155875587827940308485195, 158236771069375131092043, 160597954310809953698891, 162959137552244776305739, 170042687276549244126283, 172403870517984066733131, 179487420242288534553675, 181848603483723357160523, 188932153208027824981067, 191293336449462647587915, 198376886173767115408459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 48 (v := 37493893242016433227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 51 (v := 1218085513959427736651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 31 (v := 2398677134676839040075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 140 (v := 4759860376111661646923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 143 (v := 7121043617546484253771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 107 (v := 9482226858981306860619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 153 (v := 11843410100416129467467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 132 (v := 18926959824720597288011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 126 (v := 21288143066155419894859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 112 (v := 28371692790459887715403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 184 (v := 30732876031894710322251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 7 (v := 37816425756199178142795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 140 (v := 40177608997634000749643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 9 (v := 47261158721938468570187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 10 (v := 49622341963373291177035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 93 (v := 151153221345070663271499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 23 (v := 153514404586505485878347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 45 (v := 155875587827940308485195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 79 (v := 158236771069375131092043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 85 (v := 160597954310809953698891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 112 (v := 162959137552244776305739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 107 (v := 170042687276549244126283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 86 (v := 172403870517984066733131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 107 (v := 179487420242288534553675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 37 (v := 181848603483723357160523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 15 (v := 188932153208027824981067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 187 (v := 191293336449462647587915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 54 (v := 198376886173767115408459) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2656, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2720, [(0, 10), (1, 9), (2, 7), (3, 11), (4, 5), (5, 11), (6, 12), (8, 11), (9, 11)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2784, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37493893242016433227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37493893242016433227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37493893242016433227 keys moves eq walked)
end BirchLeaf3x31
namespace BirchLeaf3x32
def keys : List Nat := [39223275498926703691, 9483956241238217131083, 18928689206977507558475, 28373422172716797985867, 37818155138456088413259, 47262888104195378840651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 129 (v := 39223275498926703691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 164 (v := 9483956241238217131083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 0 (v := 18928689206977507558475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 160 (v := 28373422172716797985867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 66 (v := 37818155138456088413259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 41 (v := 47262888104195378840651) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(2048, [(0, 6), (5, 11)]), (2176, [(0, 6), (5, 11)]), (2304, [(0, 6), (5, 11)]), (2432, [(0, 6), (5, 11)]), (2560, [(0, 6), (5, 11)]), (2688, [(0, 6), (5, 11)])]
theorem walked : RowMask.check 39223275498926703691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39223275498926703691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39223275498926703691 keys moves eq walked)
end BirchLeaf3x32
namespace BirchLeaf3x33
def keys : List Nat := [46140804526567785547, 18935606736005148640331, 37825072667483729495115, 151161868256355214623819, 188940800119312376333387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 82 (v := 46140804526567785547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 120 (v := 18935606736005148640331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 181 (v := 37825072667483729495115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 120 (v := 151161868256355214623819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 179 (v := 188940800119312376333387) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46140804526567785547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46140804526567785547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46140804526567785547 keys moves eq walked)
end BirchLeaf3x33
namespace BirchLeaf3x34
def keys : List Nat := [46717265278871209035, 1227308885996282512459, 2407900506713693815883, 4769083748148516422731, 7130266989583339029579, 9491450231018161636427, 11852633472452984243275, 18936183196757452063819, 20116774817474863367243, 21297366438192274670667, 28380916162496742491211, 30742099403931565098059, 37825649128236032918603, 40186832369670855525451, 47270382093975323345995, 49631565335410145952843, 151162444717107518047307, 153523627958542340654155, 155884811199977163261003, 158245994441411985867851, 160607177682846808474699, 162968360924281631081547, 188941376580064679756875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 98 (v := 46717265278871209035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 146 (v := 1227308885996282512459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 166 (v := 2407900506713693815883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 118 (v := 4769083748148516422731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 42 (v := 7130266989583339029579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 76 (v := 9491450231018161636427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 51 (v := 11852633472452984243275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 134 (v := 18936183196757452063819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 8 (v := 20116774817474863367243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 3 (v := 21297366438192274670667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 44 (v := 28380916162496742491211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 39 (v := 30742099403931565098059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 3 (v := 37825649128236032918603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 5 (v := 40186832369670855525451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 102 (v := 47270382093975323345995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 51 (v := 49631565335410145952843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 135 (v := 151162444717107518047307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 93 (v := 153523627958542340654155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 113 (v := 155884811199977163261003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 103 (v := 158245994441411985867851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 6 (v := 160607177682846808474699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 152 (v := 162968360924281631081547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 1 (v := 188941376580064679756875) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2592, [(0, 9), (1, 10), (2, 8), (3, 12), (5, 8), (6, 11), (7, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2656, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2688, [(0, 9), (1, 10), (2, 8), (3, 12), (5, 8), (6, 11), (7, 12), (8, 12), (11, 12)]), (2720, [(0, 9), (1, 10), (2, 8), (3, 12), (5, 8), (6, 11), (7, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 46717265278871209035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46717265278871209035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46717265278871209035 keys moves eq walked)
end BirchLeaf3x34
