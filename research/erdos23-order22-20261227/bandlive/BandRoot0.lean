import BandLeaf0x0
import BandLeaf0x1
import BandLeaf0x2
import BandLeaf0x3
import BandLeaf0x4
import BandLeaf0x5
import BandLeaf0x6
import BandLeaf0x7
import BandLeaf0x8
import BandLeaf0x9
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace BandRoot0
def moves : PivotRows.Table := [(24, [(10, 11)]), (32, [(4, 5)]), (40, [(10, 11)]), (56, [(10, 11)]), (96, [(4, 5)]), (128, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (136, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (144, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (152, [(10, 11)]), (160, [(4, 5)]), (168, [(10, 11)]), (176, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (184, [(10, 11)]), (192, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (208, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (224, [(4, 5)]), (240, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (256, [(7, 8)]), (264, [(7, 8)]), (272, [(7, 8)]), (280, [(10, 11)]), (288, [(7, 8)]), (296, [(10, 11)]), (304, [(7, 8)]), (312, [(10, 11)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (384, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (392, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)]), (400, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (408, [(10, 11)]), (416, [(4, 5)]), (424, [(10, 11)]), (432, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (440, [(10, 11)]), (448, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (464, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (480, [(4, 5)]), (496, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (1024, [(0, 9), (1, 7), (2, 8), (6, 10)]), (1040, [(0, 9), (1, 7), (2, 8), (6, 10)]), (1056, [(4, 5)]), (1072, [(0, 9), (1, 7), (2, 8), (6, 10)]), (1120, [(4, 5)])]
theorem walked : BandStep.check 11 13822512052241483 [13822512052241483, 302052888203953227, 590283264355664971, 1743204768962511947, 2319665521265935435, 2896126273569358923, 4049047778176205899, 39213153668685038667, 39789614420988462155, 40942535925595309131] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 13822512052241483) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 13822512052241483 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BandLeaf0x0.sound H peak he
  · exact BandLeaf0x1.sound H peak he
  · exact BandLeaf0x2.sound H peak he
  · exact BandLeaf0x3.sound H peak he
  · exact BandLeaf0x4.sound H peak he
  · exact BandLeaf0x5.sound H peak he
  · exact BandLeaf0x6.sound H peak he
  · exact BandLeaf0x7.sound H peak he
  · exact BandLeaf0x8.sound H peak he
  · exact BandLeaf0x9.sound H peak he
end BandRoot0
