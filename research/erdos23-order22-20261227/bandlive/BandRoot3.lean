import BandLeaf3x0
import BandLeaf3x1
import BandLeaf3x2
import BandLeaf3x3
import BandLeaf3x4
import BandLeaf3x5
import BandLeaf3x6
import BandLeaf3x7
import BandLeaf3x8
import BandLeaf3x9
import BandLeaf3x10
import BandLeaf3x11
import BandLeaf3x12
import BandLeaf3x13
import BandLeaf3x14
import BandLeaf3x15
import BandLeaf3x16
import BandLeaf3x17
import BandLeaf3x18
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace BandRoot3
def moves : PivotRows.Table := [(8, [(2, 3), (6, 7)]), (12, [(1, 2), (7, 10), (8, 11), (9, 10), (10, 11)]), (24, [(2, 3), (6, 7)]), (28, [(10, 11)]), (32, [(4, 5), (8, 9)]), (36, [(4, 5), (8, 9)]), (40, [(4, 5), (8, 9)]), (44, [(10, 11)]), (52, [(3, 4), (7, 8), (10, 11)]), (56, [(2, 3), (6, 7)]), (60, [(10, 11)]), (64, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (72, [(2, 3), (6, 7)]), (88, [(2, 3), (6, 7)]), (96, [(4, 5), (8, 9)]), (104, [(4, 5), (8, 9)]), (120, [(2, 3), (6, 7)]), (128, [(2, 3), (6, 7)]), (144, [(2, 3), (6, 7)]), (160, [(4, 5), (8, 9)]), (164, [(4, 5), (8, 9)]), (176, [(2, 3), (6, 7)]), (180, [(3, 4), (7, 8), (10, 11)]), (192, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (208, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (224, [(4, 5), (8, 9)]), (256, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (264, [(2, 3), (6, 7)]), (268, [(1, 2), (7, 10), (8, 11), (9, 10), (10, 11)]), (288, [(4, 5), (8, 9)]), (292, [(4, 5), (8, 9)]), (296, [(4, 5), (8, 9)]), (300, [(10, 11)]), (320, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (328, [(2, 3), (6, 7)]), (352, [(4, 5), (8, 9)]), (360, [(4, 5), (8, 9)]), (384, [(2, 3), (6, 7)]), (388, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (416, [(4, 5), (8, 9)]), (420, [(4, 5), (8, 9)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (480, [(4, 5), (8, 9)]), (512, [(4, 5), (8, 9)]), (516, [(4, 5), (8, 9)]), (520, [(4, 5), (8, 9)]), (524, [(4, 5), (8, 9)]), (528, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (536, [(2, 3), (6, 7)]), (540, [(10, 11)]), (576, [(4, 5), (8, 9)]), (584, [(4, 5), (8, 9)]), (592, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (600, [(2, 3), (6, 7)]), (640, [(4, 5), (8, 9)]), (644, [(4, 5), (8, 9)]), (656, [(2, 3), (6, 7)]), (704, [(4, 5), (8, 9)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (768, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (772, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (776, [(2, 3), (6, 7)]), (780, [(1, 2), (7, 10), (8, 11), (9, 10), (10, 11)]), (832, [(0, 1), (2, 6), (3, 8), (4, 7), (5, 9), (10, 11)]), (840, [(2, 3), (6, 7)]), (896, [(2, 3), (6, 7)]), (900, [(0, 1), (2, 7), (3, 8), (4, 6), (5, 9), (6, 8), (7, 8), (10, 11)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (1056, [(4, 5), (8, 9)]), (1088, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (1120, [(4, 5), (8, 9)]), (1152, [(2, 3), (6, 7)]), (1168, [(2, 3), (6, 7)]), (1184, [(4, 5), (8, 9)]), (1200, [(2, 3), (6, 7)]), (1216, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (1232, [(0, 1), (2, 8), (3, 9), (4, 6), (5, 7)]), (1248, [(4, 5), (8, 9)])]
theorem walked : BandStep.check 11 27446151544505419 [27446151544505419, 171561339620361291, 603906903847928907, 748022091923784779, 1756828408454775883, 2909749913061622859, 4062671417668469835, 4783247358047749195, 5359708110351172683, 8674357436095857739, 9394933376475137099, 19194766165633336395, 23806452184060724299, 36920934298963608651, 37497395051267032139, 38650316555873879115, 39803238060480726091, 40956159565087573067, 45567845583514960971] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 27446151544505419) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 27446151544505419 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BandLeaf3x0.sound H peak he
  · exact BandLeaf3x1.sound H peak he
  · exact BandLeaf3x2.sound H peak he
  · exact BandLeaf3x3.sound H peak he
  · exact BandLeaf3x4.sound H peak he
  · exact BandLeaf3x5.sound H peak he
  · exact BandLeaf3x6.sound H peak he
  · exact BandLeaf3x7.sound H peak he
  · exact BandLeaf3x8.sound H peak he
  · exact BandLeaf3x9.sound H peak he
  · exact BandLeaf3x10.sound H peak he
  · exact BandLeaf3x11.sound H peak he
  · exact BandLeaf3x12.sound H peak he
  · exact BandLeaf3x13.sound H peak he
  · exact BandLeaf3x14.sound H peak he
  · exact BandLeaf3x15.sound H peak he
  · exact BandLeaf3x16.sound H peak he
  · exact BandLeaf3x17.sound H peak he
  · exact BandLeaf3x18.sound H peak he
end BandRoot3
