import Batch001
import Batch011
import Batch013
import Batch018
import Batch019
import Batch025
import Batch026
import Batch028
import Batch029
import Batch036
import Batch037
import Batch039
import Batch040
import Batch044
import Batch045
import Batch046
import Batch063
import Batch066
import Batch067
import Batch068
import Batch069
import Batch070
import Batch071
import Batch081
import Batch086
import Batch092
import Batch105
import Batch108
import Batch148
import Batch151
import Batch153
import Batch155
import Batch160
import Batch224
import Batch225
import Batch230
import Batch240
import Batch246
import Batch250
import Batch261
import Batch263
import Batch264
import Batch272
import Batch279
import Batch297
import Batch299
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x8
def keys : List Nat := [1658382263674504267, 149232334853350917195, 444380240032703743051, 1034676050391409394763, 1182250002981085807691, 1329823955570762220619, 1624971860750115046475, 2362841623698497111115, 2510415576288173524043, 2805563481467526349899, 3395859291826232001611, 3543433244415908414539, 3691007197005584827467, 3986155102184937653323, 4724024865133319717963, 4871598817722996130891, 5166746722902348956747, 5757042533261054608459, 5904616485850731021387, 6052190438440407434315, 6347338343619760260171, 7085208106568142324811, 7232782059157818737739, 7527929964337171563595, 8265799727285553628235, 8413373679875230041163, 14168757830872610145355, 14316331783462286558283, 14611479688641639384139, 15349349451590021448779, 15496923404179697861707, 16529941072307432752203, 16677515024897109165131, 17710532693024844055627, 18891124313742255359051, 21252307555177077965899, 23613490796611900572747, 25974674038046723179595, 33058223762351191000139, 35419407003786013606987, 56670056176699417068619, 59031239418134239675467, 61392422659569062282315, 63753605901003884889163, 70837155625308352709707, 132227919902613740487755, 134589103144048563094603, 136950286385483385701451, 151117385834092321342539, 152297977454809732645963, 155839752316961966556235, 157020343937679377859659, 165284485282701256983627, 166465076903418668287051, 170006851765570902197323, 174729218248440547411019, 184173951214179837838411, 207785783628528063906891, 212508150111397709120587, 283343647354442387326027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 80 (v := 1658382263674504267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 127 (v := 149232334853350917195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 143 (v := 444380240032703743051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 25 (v := 1034676050391409394763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 174 (v := 1182250002981085807691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 4 (v := 1329823955570762220619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 5 (v := 1624971860750115046475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 72 (v := 2362841623698497111115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 54 (v := 2510415576288173524043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 65 (v := 2805563481467526349899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 178 (v := 3395859291826232001611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 76 (v := 3543433244415908414539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 117 (v := 3691007197005584827467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 118 (v := 3986155102184937653323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 146 (v := 4724024865133319717963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 35 (v := 4871598817722996130891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 38 (v := 5166746722902348956747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 137 (v := 5757042533261054608459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 24 (v := 5904616485850731021387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 125 (v := 6052190438440407434315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 126 (v := 6347338343619760260171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 100 (v := 7085208106568142324811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 85 (v := 7232782059157818737739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 91 (v := 7527929964337171563595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 29 (v := 8265799727285553628235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 75 (v := 8413373679875230041163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 115 (v := 14168757830872610145355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 97 (v := 14316331783462286558283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 98 (v := 14611479688641639384139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 145 (v := 15349349451590021448779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 133 (v := 15496923404179697861707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 32 (v := 16529941072307432752203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 159 (v := 16677515024897109165131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 12 (v := 17710532693024844055627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 62 (v := 18891124313742255359051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 136 (v := 21252307555177077965899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 176 (v := 23613490796611900572747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 5 (v := 25974674038046723179595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 137 (v := 33058223762351191000139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 108 (v := 35419407003786013606987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 32 (v := 56670056176699417068619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 167 (v := 59031239418134239675467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 49 (v := 61392422659569062282315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 38 (v := 63753605901003884889163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 22 (v := 70837155625308352709707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 104 (v := 132227919902613740487755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 98 (v := 134589103144048563094603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 122 (v := 136950286385483385701451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 15 (v := 151117385834092321342539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 76 (v := 152297977454809732645963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 120 (v := 155839752316961966556235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 45 (v := 157020343937679377859659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 164 (v := 165284485282701256983627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 23 (v := 166465076903418668287051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 184 (v := 170006851765570902197323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 100 (v := 174729218248440547411019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 186 (v := 184173951214179837838411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 136 (v := 207785783628528063906891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 101 (v := 212508150111397709120587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 56 (v := 283343647354442387326027) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2)]), (8, [(2, 3)]), (10, [(2, 3)]), (12, [(1, 2)]), (20, [(1, 2)]), (24, [(2, 3)]), (26, [(2, 3)]), (28, [(1, 2)]), (30, [(11, 12)]), (36, [(1, 2)]), (40, [(2, 3)]), (42, [(2, 3)]), (44, [(1, 2)]), (52, [(1, 2)]), (56, [(2, 3)]), (58, [(2, 3)]), (60, [(1, 2)]), (68, [(1, 2)]), (72, [(2, 3)]), (74, [(2, 3)]), (76, [(1, 2)]), (84, [(1, 2)]), (88, [(2, 3)]), (90, [(2, 3)]), (92, [(1, 2)]), (100, [(1, 2)]), (104, [(2, 3)]), (106, [(2, 3)]), (108, [(1, 2)]), (116, [(1, 2)]), (120, [(2, 3)]), (128, [(6, 7)]), (130, [(6, 7)]), (132, [(6, 7)]), (134, [(6, 7)]), (136, [(6, 7)]), (138, [(6, 7)]), (140, [(6, 7)]), (142, [(6, 7)]), (144, [(6, 7)]), (146, [(6, 7)]), (148, [(6, 7)]), (150, [(6, 7)]), (152, [(6, 7)]), (154, [(6, 7)]), (156, [(6, 7)]), (160, [(6, 7)]), (162, [(6, 7)]), (164, [(6, 7)]), (166, [(6, 7)]), (168, [(6, 7)]), (170, [(6, 7)]), (172, [(6, 7)]), (176, [(6, 7)]), (178, [(6, 7)]), (180, [(6, 7)]), (184, [(6, 7)]), (196, [(1, 2)]), (200, [(2, 3)]), (202, [(2, 3)]), (204, [(1, 2)]), (212, [(1, 2)]), (216, [(2, 3)]), (228, [(1, 2)]), (232, [(2, 3)]), (384, [(6, 7)]), (416, [(6, 7)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (896, [(6, 7)]), (928, [(6, 7)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1920, [(6, 7)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2432, [(6, 7)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (2944, [(6, 7)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3328, [(9, 10)]), (3392, [(9, 10)]), (3456, [(9, 10)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 1658382263674504267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1658382263674504267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1658382263674504267 keys moves eq walked)
end BirchLeaf0x8
