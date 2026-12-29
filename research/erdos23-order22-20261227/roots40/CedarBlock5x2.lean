import Batch000
import Batch011
import Batch018
import Batch025
import Batch040
import Batch044
import Batch046
import Batch057
import Batch067
import Batch094
import Batch101
import Batch108
import Batch118
import Batch125
import Batch135
import Batch141
import Batch146
import Batch155
import Batch158
import Batch161
import Batch216
import Batch217
import Batch220
import Batch226
import Batch227
import Batch229
import Batch242
import Batch251
import Batch253
import Batch259
import Batch263
import Batch275
import Batch278
import Batch280
import Batch293
import Batch296
import Batch297
import Batch300
import Batch301
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x2
def keys : List Nat := [865466700257068107, 591161277058962719819, 1771752897776374023243, 2362048708135079674955, 2952344518493785326667, 7084415191004724888651, 7674711001363430540363, 9445598432439547495499, 11806781673874370102347, 16529148156744015316043, 28335064363918128350283, 30696247605352950957131, 35418614088222596170827, 38370093140016124429387, 40731276381450947036235, 45453642864320592249931, 47224530295396709205067, 49585713536831531811915, 54308080019701177025611, 66113996226875290059851, 68475179468310112666699, 73197545951179757880395, 113927956865930447848523, 116289140107365270455371, 121011506590234915669067, 141671859952789613478987, 144033043194224436085835, 151116592918528903906379, 153477776159963726513227, 158200142642833371726923, 160561325884268194333771, 162922509125703016940619, 167644875608572662154315, 179450791815746775188555, 181811975057181597795403, 186534341540051243009099, 198340257747225356043339, 200701440988660178650187, 205423807471529823863883, 217229723678703936898123, 219590906920138759504971, 224313273403008404718667, 292787587404618260317259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 168 (v := 865466700257068107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 179 (v := 591161277058962719819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 16 (v := 1771752897776374023243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 165 (v := 2362048708135079674955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 77 (v := 2952344518493785326667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 52 (v := 7084415191004724888651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 100 (v := 7674711001363430540363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 167 (v := 9445598432439547495499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 50 (v := 11806781673874370102347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 185 (v := 16529148156744015316043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 47 (v := 28335064363918128350283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 129 (v := 30696247605352950957131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 76 (v := 35418614088222596170827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 155 (v := 38370093140016124429387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 39 (v := 40731276381450947036235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 10 (v := 45453642864320592249931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 162 (v := 47224530295396709205067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 180 (v := 49585713536831531811915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 168 (v := 54308080019701177025611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 168 (v := 66113996226875290059851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 125 (v := 68475179468310112666699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 95 (v := 73197545951179757880395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 56 (v := 113927956865930447848523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 78 (v := 116289140107365270455371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 131 (v := 121011506590234915669067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 72 (v := 141671859952789613478987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 125 (v := 144033043194224436085835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 104 (v := 151116592918528903906379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 21 (v := 153477776159963726513227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 66 (v := 158200142642833371726923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 136 (v := 160561325884268194333771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 94 (v := 162922509125703016940619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 104 (v := 167644875608572662154315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 78 (v := 179450791815746775188555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 141 (v := 181811975057181597795403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 122 (v := 186534341540051243009099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 66 (v := 198340257747225356043339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 4 (v := 200701440988660178650187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 63 (v := 205423807471529823863883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 35 (v := 217229723678703936898123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 11 (v := 219590906920138759504971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 128 (v := 224313273403008404718667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 169 (v := 292787587404618260317259) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (7, 9), (8, 10)]), (48, [(3, 4), (7, 9), (8, 10)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (112, [(3, 4), (7, 9), (8, 10)]), (120, [(11, 12)]), (144, [(3, 4), (7, 9), (8, 10)]), (176, [(3, 4), (7, 9), (8, 10)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 9), (8, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (400, [(3, 4), (7, 9), (8, 10)]), (432, [(3, 4), (7, 9), (8, 10)]), (448, [(5, 6)]), (464, [(5, 6)]), (496, [(3, 4), (7, 9), (8, 10)]), (512, [(3, 4), (7, 9), (8, 10)]), (544, [(3, 4), (7, 9), (8, 10)]), (576, [(5, 6)]), (584, [(5, 6)]), (608, [(3, 4), (7, 9), (8, 10)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1056, [(9, 10)]), (1064, [(9, 10)]), (1088, [(9, 10)]), (1096, [(9, 10)]), (1120, [(9, 10)]), (1128, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1536, [(3, 4), (7, 9), (8, 10)]), (1568, [(3, 4), (7, 9), (8, 10)]), (1600, [(5, 6)]), (1608, [(5, 6)]), (1632, [(3, 4), (7, 9), (8, 10)]), (1664, [(3, 4), (7, 9), (8, 10)]), (1696, [(3, 4), (7, 9), (8, 10)]), (1728, [(5, 6)]), (1760, [(3, 4), (7, 9), (8, 10)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (1984, [(5, 6)]), (2016, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 10), (8, 12), (9, 12), (10, 12), (11, 12)]), (2112, [(5, 6)]), (2240, [(5, 6)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2496, [(5, 6)]), (2560, [(3, 4), (7, 9), (8, 10)]), (2592, [(3, 4), (7, 9), (8, 10)]), (2624, [(5, 6)]), (2656, [(3, 4), (7, 9), (8, 10)]), (2752, [(5, 6)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3008, [(5, 6)]), (3072, [(9, 10)]), (3104, [(9, 10)]), (3136, [(9, 10)]), (3168, [(9, 10)]), (3200, [(9, 10)]), (3232, [(9, 10)]), (3264, [(9, 10)]), (3296, [(9, 10)]), (3328, [(9, 10)]), (3360, [(9, 10)]), (3392, [(9, 10)]), (3424, [(9, 10)]), (3456, [(9, 10)]), (3488, [(9, 10)]), (3520, [(9, 10)]), (3552, [(9, 10)]), (3584, [(3, 4), (7, 9), (8, 10)]), (3616, [(3, 4), (7, 9), (8, 10)]), (3648, [(5, 6)]), (3680, [(3, 4), (7, 9), (8, 10)]), (3712, [(3, 4), (7, 9), (8, 10)]), (3744, [(3, 4), (7, 9), (8, 10)]), (3776, [(5, 6)]), (3808, [(3, 4), (7, 9), (8, 10)]), (3840, [(7, 8)]), (3872, [(7, 8)]), (3904, [(7, 8)]), (3936, [(7, 8)]), (4000, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12), (11, 12)]), (4032, [(5, 6)])]
theorem walked : RowMask.check 865466700257068107 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 865466700257068107) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 865466700257068107 keys moves eq walked)
end CedarLeaf5x2
