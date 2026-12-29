import Group00
import Group01
import Group02
import Group04
import Group05
import Group07
import Group08
import Group09
import Group10
import Group12
import Group16
import Group22
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x4
def keys : List Nat := [1081921511371080779, 148655874101047493707, 443803779280400319563, 1034099589639105971275, 2214691210356517274699, 2362265162946193687627, 2509839115535870100555, 2804987020715222926411, 3395282831073928578123, 7084631645815838901323, 7232205598405515314251, 7527353503584868140107, 16529364611555129328715, 16676938564144805741643, 18890547852989951935563, 21251731094424774542411, 25974097577294419756107, 35418830543033710183499, 56669479715947113645131, 59030662957381936251979, 63753029440251581465675, 132227343441861437064267, 134588526683296259671115, 283343070893690083902539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 8 (v := 1081921511371080779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 80 (v := 148655874101047493707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 83 (v := 443803779280400319563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 11 (v := 1034099589639105971275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 88 (v := 2214691210356517274699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 0 (v := 2362265162946193687627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 63 (v := 2509839115535870100555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 66 (v := 2804987020715222926411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 79 (v := 3395282831073928578123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 70 (v := 7084631645815838901323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 24 (v := 7232205598405515314251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 26 (v := 7527353503584868140107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 95 (v := 16529364611555129328715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 20 (v := 16676938564144805741643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 46 (v := 18890547852989951935563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 36 (v := 21251731094424774542411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 61 (v := 25974097577294419756107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 38 (v := 35418830543033710183499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 30 (v := 56669479715947113645131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 55 (v := 59030662957381936251979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 82 (v := 63753029440251581465675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 72 (v := 132227343441861437064267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 77 (v := 134588526683296259671115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 67 (v := 283343070893690083902539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2)]), (8, [(2, 3)]), (10, [(2, 3)]), (12, [(1, 2)]), (16, [(3, 4)]), (18, [(3, 4)]), (20, [(3, 4)]), (22, [(3, 4)]), (24, [(2, 3)]), (26, [(2, 3)]), (28, [(1, 2)]), (36, [(1, 2)]), (40, [(2, 3)]), (42, [(2, 3)]), (44, [(1, 2)]), (48, [(3, 4)]), (50, [(3, 4)]), (52, [(3, 4)]), (54, [(3, 4)]), (56, [(2, 3)]), (58, [(2, 3)]), (60, [(1, 2)]), (64, [(5, 6)]), (66, [(5, 6)]), (68, [(5, 6)]), (70, [(5, 6)]), (72, [(5, 6)]), (74, [(5, 6)]), (76, [(5, 6)]), (78, [(5, 6)]), (80, [(5, 6)]), (82, [(5, 6)]), (84, [(5, 6)]), (86, [(5, 6)]), (88, [(5, 6)]), (90, [(5, 6)]), (92, [(5, 6)]), (100, [(1, 2)]), (104, [(2, 3)]), (106, [(2, 3)]), (108, [(1, 2)]), (112, [(3, 4)]), (114, [(3, 4)]), (116, [(3, 4)]), (120, [(2, 3)]), (128, [(6, 7)]), (130, [(6, 7)]), (132, [(6, 7)]), (134, [(6, 7)]), (136, [(6, 7)]), (138, [(6, 7)]), (140, [(6, 7)]), (142, [(6, 7)]), (144, [(6, 7)]), (146, [(6, 7)]), (148, [(6, 7)]), (150, [(6, 7)]), (152, [(6, 7)]), (154, [(6, 7)]), (156, [(6, 7)]), (160, [(6, 7)]), (162, [(6, 7)]), (164, [(6, 7)]), (166, [(6, 7)]), (168, [(6, 7)]), (170, [(6, 7)]), (172, [(6, 7)]), (176, [(6, 7)]), (178, [(6, 7)]), (180, [(6, 7)]), (184, [(6, 7)]), (192, [(5, 6)]), (194, [(5, 6)]), (196, [(5, 6)]), (198, [(5, 6)]), (200, [(5, 6)]), (202, [(5, 6)]), (204, [(5, 6)]), (208, [(5, 6)]), (210, [(5, 6)]), (212, [(5, 6)]), (216, [(5, 6)]), (228, [(1, 2)]), (232, [(2, 3)]), (240, [(3, 4)]), (320, [(5, 6)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (832, [(5, 6)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1856, [(5, 6)]), (1920, [(6, 7)]), (2048, [(10, 11)]), (2080, [(10, 11)]), (2112, [(10, 11)]), (2144, [(10, 11)]), (2176, [(10, 11)]), (2208, [(10, 11)]), (2240, [(10, 11)]), (2272, [(10, 11)]), (2304, [(10, 11)]), (2336, [(10, 11)]), (2368, [(10, 11)]), (2400, [(10, 11)]), (2432, [(10, 11)]), (2464, [(10, 11)]), (2496, [(10, 11)]), (2560, [(10, 11)]), (2592, [(10, 11)]), (2624, [(10, 11)]), (2656, [(10, 11)]), (2688, [(10, 11)]), (2720, [(10, 11)]), (2752, [(10, 11)]), (2816, [(10, 11)]), (2848, [(10, 11)]), (2880, [(10, 11)]), (2944, [(10, 11)]), (3072, [(9, 10)]), (3104, [(9, 10)]), (3136, [(9, 10)]), (3168, [(9, 10)]), (3200, [(9, 10)]), (3232, [(9, 10)]), (3264, [(9, 10)]), (3328, [(9, 10)]), (3360, [(9, 10)]), (3392, [(9, 10)]), (3456, [(9, 10)]), (3584, [(8, 9)]), (3616, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 1081921511371080779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1081921511371080779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1081921511371080779 keys moves eq walked)
end BirchLeaf0x4
