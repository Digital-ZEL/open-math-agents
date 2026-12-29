import BirchBlock0x1
import BirchBlock0x10
import BirchBlock0x11
import BirchBlock0x13
import BirchBlock0x16
import BirchBlock0x2
import BirchBlock0x20
import BirchBlock0x24
import BirchBlock0x25
import BirchBlock0x3
import BirchBlock0x4
import BirchBlock0x6
import BirchBlock0x7
import BirchBlock0x8
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchRoot0
def keys : List Nat := [1057600802161739, 73115194840089675, 217230382915945547, 505460759067657291, 1081921511371080779, 1153979105409008715, 1226036699446936651, 1370151887522792523, 1658382263674504267, 3459822114622702667, 3531879708660630603, 3675994896736486475, 8071508133050090571, 8143565727088018507, 9224429637656937547, 10377351142263784523, 12683194151477478475, 17294880169904866379, 27671173711366489163, 28824095215973336139, 31129938225187030091, 35741624243614417995, 64564661858785592395, 65717583363392439371, 68023426372606133323, 72635112391033521227]
def moves : PivotRows.Table := [(4, [(1, 2)]), (8, [(2, 3)]), (10, [(2, 3)]), (12, [(1, 2)]), (16, [(3, 4)]), (18, [(3, 4)]), (20, [(3, 4)]), (22, [(3, 4)]), (24, [(2, 3)]), (26, [(2, 3)]), (28, [(1, 2)]), (36, [(1, 2)]), (40, [(2, 3)]), (42, [(2, 3)]), (44, [(1, 2)]), (48, [(3, 4)]), (50, [(3, 4)]), (52, [(3, 4)]), (54, [(3, 4)]), (56, [(2, 3)]), (58, [(2, 3)]), (60, [(1, 2)]), (62, [(10, 11)]), (64, [(5, 6)]), (66, [(5, 6)]), (68, [(5, 6)]), (70, [(5, 6)]), (72, [(5, 6)]), (74, [(5, 6)]), (76, [(5, 6)]), (78, [(5, 6)]), (80, [(5, 6)]), (82, [(5, 6)]), (84, [(5, 6)]), (86, [(5, 6)]), (88, [(5, 6)]), (90, [(5, 6)]), (92, [(5, 6)]), (94, [(10, 11)]), (100, [(1, 2)]), (104, [(2, 3)]), (106, [(2, 3)]), (108, [(1, 2)]), (110, [(4, 5), (8, 11), (9, 11), (10, 11)]), (112, [(3, 4)]), (114, [(3, 4)]), (116, [(3, 4)]), (118, [(3, 4)]), (120, [(2, 3)]), (122, [(2, 3)]), (124, [(1, 2)]), (126, [(10, 11)]), (128, [(6, 7)]), (130, [(6, 7)]), (132, [(6, 7)]), (134, [(6, 7)]), (136, [(6, 7)]), (138, [(6, 7)]), (140, [(6, 7)]), (142, [(6, 7)]), (144, [(6, 7)]), (146, [(6, 7)]), (148, [(6, 7)]), (150, [(6, 7)]), (152, [(6, 7)]), (154, [(6, 7)]), (156, [(6, 7)]), (158, [(10, 11)]), (160, [(6, 7)]), (162, [(6, 7)]), (164, [(6, 7)]), (166, [(6, 7)]), (168, [(6, 7)]), (170, [(6, 7)]), (172, [(6, 7)]), (174, [(6, 7)]), (176, [(6, 7)]), (178, [(6, 7)]), (180, [(6, 7)]), (182, [(6, 7)]), (184, [(6, 7)]), (186, [(6, 7)]), (188, [(6, 7)]), (190, [(10, 11)]), (192, [(5, 6)]), (194, [(5, 6)]), (196, [(5, 6)]), (198, [(5, 6)]), (200, [(5, 6)]), (202, [(5, 6)]), (204, [(5, 6)]), (206, [(5, 6)]), (208, [(5, 6)]), (210, [(5, 6)]), (212, [(5, 6)]), (214, [(5, 6)]), (216, [(5, 6)]), (218, [(5, 6)]), (220, [(5, 6)]), (222, [(10, 11)]), (228, [(1, 2)]), (230, [(3, 5), (4, 6), (8, 11), (9, 11), (10, 11)]), (232, [(2, 3)]), (234, [(2, 3)]), (236, [(1, 2)]), (238, [(4, 5), (8, 11), (9, 11), (10, 11)]), (240, [(3, 4)]), (242, [(3, 4)]), (244, [(3, 4)]), (246, [(3, 4)]), (248, [(2, 3)]), (250, [(2, 3)]), (252, [(1, 2)]), (254, [(10, 11)]), (320, [(5, 6)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (832, [(5, 6)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1760, [(8, 9)]), (1856, [(5, 6)]), (1920, [(6, 7)]), (1952, [(6, 7)]), (1984, [(5, 6)])]
theorem walked : BandStep.check 11 1057600802161739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 1057600802161739) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 1057600802161739 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BirchLeaf0x0.sound H peak he
  · exact BirchLeaf0x1.sound H peak he
  · exact BirchLeaf0x2.sound H peak he
  · exact BirchLeaf0x3.sound H peak he
  · exact BirchLeaf0x4.sound H peak he
  · exact BirchLeaf0x5.sound H peak he
  · exact BirchLeaf0x6.sound H peak he
  · exact BirchLeaf0x7.sound H peak he
  · exact BirchLeaf0x8.sound H peak he
  · exact BirchLeaf0x9.sound H peak he
  · exact BirchLeaf0x10.sound H peak he
  · exact BirchLeaf0x11.sound H peak he
  · exact BirchLeaf0x12.sound H peak he
  · exact BirchLeaf0x13.sound H peak he
  · exact BirchLeaf0x14.sound H peak he
  · exact BirchLeaf0x15.sound H peak he
  · exact BirchLeaf0x16.sound H peak he
  · exact BirchLeaf0x17.sound H peak he
  · exact BirchLeaf0x18.sound H peak he
  · exact BirchLeaf0x19.sound H peak he
  · exact BirchLeaf0x20.sound H peak he
  · exact BirchLeaf0x21.sound H peak he
  · exact BirchLeaf0x22.sound H peak he
  · exact BirchLeaf0x23.sound H peak he
  · exact BirchLeaf0x24.sound H peak he
  · exact BirchLeaf0x25.sound H peak he
end BirchRoot0
