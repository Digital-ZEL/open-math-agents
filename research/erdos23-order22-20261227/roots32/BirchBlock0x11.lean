import Batch002
import Batch011
import Batch012
import Batch013
import Batch018
import Batch020
import Batch025
import Batch028
import Batch041
import Batch044
import Batch046
import Batch048
import Batch054
import Batch056
import Batch058
import Batch061
import Batch062
import Batch068
import Batch069
import Batch072
import Batch082
import Batch092
import Batch095
import Batch102
import Batch108
import Batch148
import Batch151
import Batch155
import Batch156
import Batch158
import Batch224
import Batch225
import Batch226
import Batch231
import Batch239
import Batch241
import Batch255
import Batch258
import Batch259
import Batch265
import Batch276
import Batch298
import Batch300
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x11
def keys : List Nat := [3675994896736486475, 151249947486412899403, 446397852665765725259, 593971805255442138187, 741545757845118551115, 1774563425972853441611, 2364859236331559093323, 2512433188921235506251, 2807581094100588332107, 2955155046690264745035, 3102728999279941157963, 4135746667407676048459, 7087225719201204307019, 7234799671790880719947, 7529947576970233545803, 7677521529559909958731, 7825095482149586371659, 8858113150277321262155, 9448408960636026913867, 9595982913225703326795, 9891130818405056152651, 10038704770994732565579, 10186278723584408978507, 11219296391712143869003, 11809592202070849520715, 11957166154660525933643, 12252314059839878759499, 12399888012429555172427, 12547461965019231585355, 13580479633146966475851, 16531958684940494734411, 16679532637530171147339, 17122254495299200386123, 18893141926375317341259, 21254325167810139948107, 25976691650679785161803, 28337874892114607768651, 30699058133549430375499, 35421424616419075589195, 56672073789332479050827, 59033257030767301657675, 63755623513636946871371, 66116806755071769478219, 68477989996506592085067, 132229937515246802469963, 134591120756681625076811, 141674670480986092897355, 151119403446725383324747, 151709699257084088976459, 152890290877801500279883, 160564136412464673752139, 161154432222823379403851, 162335023843540790707275, 170008869378203964179531, 179453602343943254606923, 207787801241161125889099, 217232534206900416316491, 283345664967075449308235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 116 (v := 3675994896736486475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 129 (v := 151249947486412899403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 144 (v := 446397852665765725259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 51 (v := 593971805255442138187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 24 (v := 741545757845118551115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 44 (v := 1774563425972853441611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 35 (v := 2364859236331559093323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 56 (v := 2512433188921235506251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 66 (v := 2807581094100588332107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 119 (v := 2955155046690264745035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 177 (v := 3102728999279941157963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 138 (v := 4135746667407676048459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 49 (v := 7087225719201204307019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 87 (v := 7234799671790880719947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 92 (v := 7529947576970233545803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 125 (v := 7677521529559909958731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 150 (v := 7825095482149586371659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 76 (v := 8858113150277321262155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 66 (v := 9448408960636026913867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 27 (v := 9595982913225703326795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 33 (v := 9891130818405056152651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 50 (v := 10038704770994732565579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 94 (v := 10186278723584408978507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 171 (v := 11219296391712143869003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 36 (v := 11809592202070849520715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 100 (v := 11957166154660525933643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 103 (v := 12252314059839878759499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 107 (v := 12399888012429555172427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 112 (v := 12547461965019231585355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 176 (v := 13580479633146966475851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 86 (v := 16531958684940494734411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 160 (v := 16679532637530171147339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 165 (v := 17122254495299200386123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 25 (v := 18893141926375317341259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 31 (v := 21254325167810139948107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 45 (v := 25976691650679785161803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 92 (v := 28337874892114607768651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 64 (v := 30699058133549430375499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 146 (v := 35421424616419075589195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 92 (v := 56672073789332479050827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 190 (v := 59033257030767301657675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 51 (v := 63755623513636946871371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 78 (v := 66116806755071769478219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 185 (v := 68477989996506592085067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 119 (v := 132229937515246802469963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 101 (v := 134591120756681625076811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 132 (v := 141674670480986092897355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 42 (v := 151119403446725383324747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 168 (v := 151709699257084088976459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 107 (v := 152890290877801500279883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 26 (v := 160564136412464673752139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 81 (v := 161154432222823379403851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 25 (v := 162335023843540790707275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 145 (v := 170008869378203964179531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 116 (v := 179453602343943254606923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 2 (v := 207787801241161125889099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 132 (v := 217232534206900416316491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 70 (v := 283345664967075449308235) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2)]), (12, [(1, 2)]), (14, [(11, 12)]), (16, [(3, 4)]), (18, [(3, 4)]), (20, [(3, 4)]), (22, [(11, 12)]), (26, [(2, 3), (11, 12)]), (28, [(1, 2)]), (30, [(11, 12)]), (36, [(1, 2)]), (44, [(1, 2)]), (46, [(11, 12)]), (48, [(3, 4)]), (50, [(3, 4)]), (52, [(3, 4)]), (54, [(11, 12)]), (58, [(2, 3), (11, 12)]), (60, [(1, 2)]), (64, [(5, 6)]), (66, [(5, 6)]), (68, [(5, 6)]), (70, [(5, 6)]), (72, [(5, 6)]), (74, [(5, 6)]), (76, [(5, 6)]), (78, [(11, 12)]), (80, [(5, 6)]), (82, [(5, 6)]), (84, [(5, 6)]), (86, [(11, 12)]), (88, [(5, 6)]), (90, [(5, 6)]), (92, [(5, 6)]), (100, [(1, 2)]), (108, [(1, 2)]), (112, [(3, 4)]), (114, [(3, 4)]), (116, [(3, 4)]), (132, [(1, 2)]), (140, [(1, 2)]), (142, [(11, 12)]), (144, [(3, 4)]), (146, [(3, 4)]), (148, [(3, 4)]), (150, [(11, 12)]), (154, [(2, 3), (11, 12)]), (156, [(1, 2)]), (164, [(1, 2)]), (172, [(1, 2)]), (176, [(3, 4)]), (178, [(3, 4)]), (180, [(3, 4)]), (192, [(5, 6)]), (194, [(5, 6)]), (196, [(5, 6)]), (198, [(5, 6)]), (200, [(5, 6)]), (202, [(5, 6)]), (204, [(5, 6)]), (208, [(5, 6)]), (210, [(5, 6)]), (212, [(5, 6)]), (216, [(5, 6)]), (228, [(1, 2)]), (240, [(3, 4)]), (320, [(5, 6)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (832, [(5, 6)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1856, [(5, 6)]), (2064, [(3, 4)]), (2192, [(3, 4)]), (2560, [(8, 9)]), (2688, [(8, 9)]), (3072, [(9, 10)]), (3200, [(9, 10)]), (3328, [(9, 10)]), (3456, [(9, 10)]), (3584, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 3675994896736486475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3675994896736486475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3675994896736486475 keys moves eq walked)
end BirchLeaf0x11
