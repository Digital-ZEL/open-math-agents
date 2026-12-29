import Batch004
import Batch011
import Batch021
import Batch025
import Batch041
import Batch044
import Batch068
import Batch069
import Batch073
import Batch082
import Batch083
import Batch092
import Batch108
import Batch148
import Batch152
import Batch155
import Batch224
import Batch225
import Batch226
import Batch232
import Batch239
import Batch267
import Batch298
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x12
def keys : List Nat := [8071508133050090571, 2369254749567872697419, 7091621232437517911115, 16536354198176808338507, 18897537439611630945355, 21258720681046453552203, 25981087163916098765899, 56676469302568792654923, 59037652544003615261771, 63760019026873260475467, 132234333028483116074059, 134595516269917938680907, 139317882752787583894603, 151123798959961696928843, 170013264891440277783627, 207792196754397439493195, 283350060480311762912331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 13 (v := 8071508133050090571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 21 (v := 2369254749567872697419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 163 (v := 7091621232437517911115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 136 (v := 16536354198176808338507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 90 (v := 18897537439611630945355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 179 (v := 21258720681046453552203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 121 (v := 25981087163916098765899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 179 (v := 56676469302568792654923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 34 (v := 59037652544003615261771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 73 (v := 63760019026873260475467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 152 (v := 132234333028483116074059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 103 (v := 134595516269917938680907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 52 (v := 139317882752787583894603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 124 (v := 151123798959961696928843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 15 (v := 170013264891440277783627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 82 (v := 207792196754397439493195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 99 (v := 283350060480311762912331) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (128, [(6, 7)]), (160, [(6, 7)]), (192, [(5, 6)]), (320, [(5, 6)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(5, 6)]), (480, [(11, 12)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(11, 12)]), (832, [(5, 6)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(5, 6)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1760, [(11, 12)]), (1856, [(5, 6)]), (1920, [(6, 7)]), (1952, [(6, 7)]), (1984, [(5, 6)]), (2560, [(8, 9)]), (3072, [(9, 10)]), (3328, [(9, 10)]), (3584, [(8, 9)])]
theorem walked : RowMask.check 8071508133050090571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8071508133050090571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8071508133050090571 keys moves eq walked)
end BirchLeaf0x12
namespace BirchLeaf0x13
def keys : List Nat := [8143565727088018507, 155717518316764431435, 303291470906440844363, 2369326807161910625355, 2516900759751587038283, 2664474712341263451211, 7091693290031555839051, 7239267242621232251979, 7386841195210908664907, 16536426255770846266443, 16684000208360522679371, 16831574160950199092299, 18897609497205668873291, 21258792738640491480139, 25981159221510136693835, 35425892187249427121227, 56676541360162830582859, 59037724601597653189707, 63760091084467298403403, 132234405086077154001995, 134595588327511976608843, 151123871017555734856779, 151419018922735087682635, 170013336949034315711563, 207792268811991477421131, 283350132537905800840267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 35 (v := 8143565727088018507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 130 (v := 155717518316764431435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 138 (v := 303291470906440844363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 43 (v := 2369326807161910625355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 57 (v := 2516900759751587038283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 62 (v := 2664474712341263451211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 176 (v := 7091693290031555839051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 88 (v := 7239267242621232251979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 90 (v := 7386841195210908664907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 143 (v := 16536426255770846266443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 161 (v := 16684000208360522679371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 162 (v := 16831574160950199092299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 111 (v := 18897609497205668873291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 6 (v := 21258792738640491480139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 129 (v := 25981159221510136693835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 170 (v := 35425892187249427121227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 189 (v := 56676541360162830582859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 42 (v := 59037724601597653189707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 75 (v := 63760091084467298403403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 155 (v := 132234405086077154001995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 104 (v := 134595588327511976608843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 143 (v := 151123871017555734856779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 143 (v := 151419018922735087682635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 34 (v := 170013336949034315711563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 91 (v := 207792268811991477421131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 102 (v := 283350132537905800840267) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(6, [(11, 12)]), (8, [(2, 3)]), (10, [(11, 12)]), (12, [(1, 2), (11, 12)]), (14, [(11, 12)]), (16, [(3, 4)]), (18, [(11, 12)]), (20, [(3, 4)]), (22, [(11, 12)]), (24, [(2, 3)]), (26, [(11, 12)]), (28, [(1, 2), (11, 12)]), (30, [(11, 12)]), (38, [(11, 12)]), (40, [(2, 3)]), (42, [(11, 12)]), (44, [(1, 2), (11, 12)]), (46, [(11, 12)]), (48, [(3, 4)]), (50, [(11, 12)]), (52, [(3, 4)]), (54, [(11, 12)]), (56, [(2, 3)]), (58, [(11, 12)]), (60, [(1, 2), (11, 12)]), (64, [(5, 6)]), (66, [(5, 6)]), (68, [(5, 6)]), (70, [(11, 12)]), (72, [(5, 6)]), (74, [(11, 12)]), (76, [(5, 6)]), (78, [(11, 12)]), (80, [(5, 6)]), (82, [(11, 12)]), (84, [(5, 6)]), (86, [(11, 12)]), (88, [(5, 6)]), (90, [(11, 12)]), (92, [(5, 6)]), (102, [(11, 12)]), (104, [(2, 3)]), (106, [(11, 12)]), (108, [(1, 2), (11, 12)]), (112, [(3, 4)]), (114, [(11, 12)]), (116, [(3, 4)]), (120, [(2, 3)]), (128, [(6, 7)]), (130, [(6, 7)]), (132, [(6, 7)]), (134, [(11, 12)]), (136, [(6, 7)]), (138, [(11, 12)]), (140, [(6, 7)]), (142, [(11, 12)]), (144, [(6, 7)]), (146, [(11, 12)]), (148, [(6, 7)]), (150, [(11, 12)]), (152, [(6, 7)]), (154, [(11, 12)]), (156, [(6, 7)]), (160, [(6, 7)]), (162, [(6, 7)]), (164, [(6, 7)]), (166, [(11, 12)]), (168, [(6, 7)]), (170, [(11, 12)]), (172, [(6, 7)]), (176, [(6, 7)]), (178, [(11, 12)]), (180, [(6, 7)]), (184, [(6, 7)]), (192, [(5, 6)]), (194, [(5, 6)]), (196, [(5, 6)]), (198, [(11, 12)]), (200, [(5, 6)]), (202, [(11, 12)]), (204, [(5, 6)]), (208, [(5, 6)]), (210, [(11, 12)]), (212, [(5, 6)]), (216, [(5, 6)]), (232, [(2, 3)]), (240, [(3, 4)]), (320, [(5, 6)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (832, [(5, 6)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1856, [(5, 6)]), (1920, [(6, 7)]), (2056, [(2, 3)]), (2060, [(1, 2), (11, 12)]), (2064, [(3, 4)]), (2068, [(3, 4)]), (2072, [(2, 3)]), (2076, [(1, 2), (11, 12)]), (2560, [(8, 9)]), (3072, [(9, 10)]), (3328, [(9, 10)]), (3584, [(8, 9)])]
theorem walked : RowMask.check 8143565727088018507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8143565727088018507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8143565727088018507 keys moves eq walked)
end BirchLeaf0x13
