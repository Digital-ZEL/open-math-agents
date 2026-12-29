import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group07
import Group08
import Group09
import Group10
import Group12
import Group16
import Group17
import Group22
import Group23
import Group24
import Group25
import Group26
import Group27
import Group28
import Group29
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x3
def keys : List Nat := [505460759067657291, 148079413348744070219, 443227318528096896075, 1033523128886802547787, 1181097081476478960715, 1328671034066155373643, 1623818939245508199499, 2361688702193890264139, 2509262654783566677067, 2804410559962919502923, 3542280322911301567563, 3689854275500977980491, 7084055185063535477835, 7231629137653211890763, 7526777042832564716619, 8264646805780946781259, 8412220758370623194187, 16528788150802825905227, 16676362103392502318155, 17709379771520237208651, 18889971392237648512075, 21251154633672471118923, 25973521116542116332619, 35418254082281406760011, 56668903255194810221643, 59030086496629632828491, 63752452979499278042187, 73197185945238568469579, 132226766981109133640779, 134587950222543956247627, 139310316705413601461323, 151116232912587714495563, 152296824533305125798987, 153477416154022537102411, 154658007774739948405835, 158199782636892182316107, 159380374257609593619531, 167644515602631472743499, 168825107223348884046923, 170005698844066295350347, 172366882085501117957195, 177089248568370763170891, 186533981534110053598283, 207784630707023457059915, 210145813948458279666763, 214868180431327924880459, 283342494432937780479051, 285703677674372603085899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 5 (v := 505460759067657291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 79 (v := 148079413348744070219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 82 (v := 443227318528096896075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 10 (v := 1033523128886802547787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 17 (v := 1181097081476478960715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 80 (v := 1328671034066155373643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 81 (v := 1623818939245508199499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 93 (v := 2361688702193890264139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 62 (v := 2509262654783566677067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 65 (v := 2804410559962919502923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 85 (v := 3542280322911301567563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 41 (v := 3689854275500977980491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 68 (v := 7084055185063535477835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 23 (v := 7231629137653211890763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 25 (v := 7526777042832564716619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 35 (v := 8264646805780946781259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 72 (v := 8412220758370623194187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 93 (v := 16528788150802825905227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 19 (v := 16676362103392502318155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 23 (v := 17709379771520237208651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 44 (v := 18889971392237648512075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 34 (v := 21251154633672471118923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 59 (v := 25973521116542116332619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 36 (v := 35418254082281406760011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 29 (v := 56668903255194810221643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 54 (v := 59030086496629632828491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 81 (v := 63752452979499278042187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 29 (v := 73197185945238568469579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 71 (v := 132226766981109133640779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 76 (v := 134587950222543956247627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 80 (v := 139310316705413601461323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 2 (v := 151116232912587714495563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 64 (v := 152296824533305125798987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 5 (v := 153477416154022537102411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 43 (v := 154658007774739948405835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 39 (v := 158199782636892182316107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 66 (v := 159380374257609593619531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 76 (v := 167644515602631472743499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 85 (v := 168825107223348884046923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 94 (v := 170005698844066295350347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 38 (v := 172366882085501117957195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 89 (v := 177089248568370763170891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 46 (v := 186533981534110053598283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 80 (v := 207784630707023457059915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 86 (v := 210145813948458279666763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 91 (v := 214868180431327924880459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 66 (v := 283342494432937780479051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 68 (v := 285703677674372603085899) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2)]), (8, [(2, 3)]), (10, [(2, 3)]), (12, [(1, 2)]), (20, [(1, 2)]), (24, [(2, 3)]), (26, [(2, 3)]), (28, [(1, 2)]), (30, [(11, 12)]), (36, [(1, 2)]), (40, [(2, 3)]), (42, [(2, 3)]), (44, [(1, 2)]), (46, [(11, 12)]), (52, [(1, 2)]), (54, [(3, 4), (11, 12)]), (56, [(2, 3)]), (58, [(2, 3)]), (60, [(1, 2)]), (62, [(11, 12)]), (64, [(5, 6)]), (66, [(5, 6)]), (68, [(5, 6)]), (70, [(5, 6)]), (72, [(5, 6)]), (74, [(5, 6)]), (76, [(5, 6)]), (78, [(11, 12)]), (80, [(5, 6)]), (82, [(5, 6)]), (84, [(5, 6)]), (86, [(5, 6)]), (88, [(5, 6)]), (90, [(5, 6)]), (92, [(5, 6)]), (94, [(11, 12)]), (100, [(1, 2)]), (104, [(2, 3)]), (106, [(2, 3)]), (108, [(1, 2)]), (110, [(11, 12)]), (116, [(1, 2)]), (118, [(3, 4), (11, 12)]), (120, [(2, 3)]), (122, [(2, 3)]), (124, [(1, 2)]), (128, [(6, 7)]), (130, [(6, 7)]), (132, [(6, 7)]), (134, [(6, 7)]), (136, [(6, 7)]), (138, [(6, 7)]), (140, [(6, 7)]), (142, [(11, 12)]), (144, [(6, 7)]), (146, [(6, 7)]), (148, [(6, 7)]), (150, [(6, 7)]), (152, [(6, 7)]), (154, [(6, 7)]), (156, [(6, 7)]), (158, [(11, 12)]), (160, [(6, 7)]), (162, [(6, 7)]), (164, [(6, 7)]), (166, [(6, 7)]), (168, [(6, 7)]), (170, [(6, 7)]), (172, [(6, 7)]), (174, [(11, 12)]), (176, [(6, 7)]), (178, [(6, 7)]), (180, [(6, 7)]), (182, [(6, 7)]), (184, [(6, 7)]), (186, [(6, 7)]), (188, [(6, 7)]), (192, [(5, 6)]), (194, [(5, 6)]), (196, [(5, 6)]), (198, [(5, 6)]), (200, [(5, 6)]), (202, [(5, 6)]), (204, [(5, 6)]), (206, [(11, 12)]), (208, [(5, 6)]), (210, [(5, 6)]), (212, [(5, 6)]), (214, [(5, 6)]), (216, [(5, 6)]), (218, [(5, 6)]), (220, [(5, 6)]), (228, [(1, 2)]), (230, [(3, 5), (4, 6), (8, 12), (9, 12), (10, 12), (11, 12)]), (232, [(2, 3)]), (234, [(2, 3)]), (236, [(1, 2)]), (242, [(2, 4), (3, 5), (4, 6), (5, 6), (8, 12), (9, 12), (10, 12), (11, 12)]), (244, [(1, 2)]), (248, [(2, 3)]), (320, [(5, 6)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (832, [(5, 6)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1760, [(8, 9)]), (1856, [(5, 6)]), (1920, [(6, 7)]), (1952, [(6, 7)]), (1984, [(5, 6)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2368, [(5, 6)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(5, 6)]), (2560, [(8, 9)]), (2592, [(8, 9)]), (2624, [(8, 9)]), (2656, [(8, 9)]), (2688, [(8, 9)]), (2720, [(8, 9)]), (2752, [(8, 9)]), (2784, [(8, 9)]), (2880, [(5, 6)]), (2944, [(6, 7)]), (2976, [(6, 7)]), (3008, [(5, 6)]), (3072, [(9, 10)]), (3104, [(9, 10)]), (3136, [(9, 10)]), (3168, [(9, 10)]), (3200, [(9, 10)]), (3232, [(9, 10)]), (3264, [(9, 10)]), (3296, [(9, 10)]), (3328, [(9, 10)]), (3360, [(9, 10)]), (3392, [(9, 10)]), (3424, [(9, 10)]), (3456, [(9, 10)]), (3488, [(9, 10)]), (3520, [(9, 10)]), (3584, [(8, 9)]), (3616, [(8, 9)]), (3648, [(8, 9)]), (3680, [(8, 9)]), (3712, [(8, 9)]), (3744, [(8, 9)]), (3776, [(8, 9)]), (3904, [(5, 6)]), (3968, [(6, 7)])]
theorem walked : RowMask.check 505460759067657291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 505460759067657291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 505460759067657291 keys moves eq walked)
end BirchLeaf0x3
