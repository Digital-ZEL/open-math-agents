import CedarBlock3x11
import CedarBlock3x13
import CedarBlock3x17
import CedarBlock3x2
import CedarBlock3x22
import CedarBlock3x27
import CedarBlock3x31
import CedarBlock3x35
import CedarBlock3x39
import CedarBlock3x43
import CedarBlock3x6
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarRoot3
def keys : List Nat := [4813113774244939, 293043489925956683, 581273866077668427, 1157734618381091915, 1734195370684515403, 2310656122987938891, 2887116875291362379, 3463577627594785867, 4040038379898209355, 4616499132201632843, 5769420636808479819, 9228185150629020747, 9516415526780732491, 9804645902932444235, 10381106655235867723, 10957567407539291211, 11534028159842714699, 12110488912146138187, 12686949664449561675, 13263410416752985163, 18451557187483796555, 19604478692090643531, 20757400196697490507, 21910321701304337483, 36898301261193348171, 37474762013496771659, 38051222765800195147, 38627683518103618635, 39204144270407042123, 39780605022710465611, 40357065775013889099, 40933526527317312587, 46121673298048123979, 46698134050351547467, 47274594802654970955, 47851055554958394443, 48427516307261817931, 49003977059565241419, 49580437811868664907, 50156898564172088395, 55345045334902899787, 56497966839509746763, 57650888344116593739, 58803809848723440715]
def moves : PivotRows.Table := [(24, [(10, 11)]), (40, [(10, 11)]), (56, [(10, 11)]), (136, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (144, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (152, [(10, 11)]), (168, [(10, 11)]), (176, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (184, [(10, 11)]), (192, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (208, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (224, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (240, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8)]), (280, [(10, 11)]), (296, [(10, 11)]), (312, [(10, 11)]), (384, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (392, [(10, 11)]), (400, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (408, [(10, 11)]), (416, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (424, [(10, 11)]), (432, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (440, [(10, 11)]), (448, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (464, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (480, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)]), (496, [(0, 7), (3, 9), (4, 10), (5, 11), (6, 8), (8, 9), (9, 10), (10, 11)])]
theorem walked : BandStep.check 11 4813113774244939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 4813113774244939) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 4813113774244939 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact CedarLeaf3x0.sound H peak he
  · exact CedarLeaf3x1.sound H peak he
  · exact CedarLeaf3x2.sound H peak he
  · exact CedarLeaf3x3.sound H peak he
  · exact CedarLeaf3x4.sound H peak he
  · exact CedarLeaf3x5.sound H peak he
  · exact CedarLeaf3x6.sound H peak he
  · exact CedarLeaf3x7.sound H peak he
  · exact CedarLeaf3x8.sound H peak he
  · exact CedarLeaf3x9.sound H peak he
  · exact CedarLeaf3x10.sound H peak he
  · exact CedarLeaf3x11.sound H peak he
  · exact CedarLeaf3x12.sound H peak he
  · exact CedarLeaf3x13.sound H peak he
  · exact CedarLeaf3x14.sound H peak he
  · exact CedarLeaf3x15.sound H peak he
  · exact CedarLeaf3x16.sound H peak he
  · exact CedarLeaf3x17.sound H peak he
  · exact CedarLeaf3x18.sound H peak he
  · exact CedarLeaf3x19.sound H peak he
  · exact CedarLeaf3x20.sound H peak he
  · exact CedarLeaf3x21.sound H peak he
  · exact CedarLeaf3x22.sound H peak he
  · exact CedarLeaf3x23.sound H peak he
  · exact CedarLeaf3x24.sound H peak he
  · exact CedarLeaf3x25.sound H peak he
  · exact CedarLeaf3x26.sound H peak he
  · exact CedarLeaf3x27.sound H peak he
  · exact CedarLeaf3x28.sound H peak he
  · exact CedarLeaf3x29.sound H peak he
  · exact CedarLeaf3x30.sound H peak he
  · exact CedarLeaf3x31.sound H peak he
  · exact CedarLeaf3x32.sound H peak he
  · exact CedarLeaf3x33.sound H peak he
  · exact CedarLeaf3x34.sound H peak he
  · exact CedarLeaf3x35.sound H peak he
  · exact CedarLeaf3x36.sound H peak he
  · exact CedarLeaf3x37.sound H peak he
  · exact CedarLeaf3x38.sound H peak he
  · exact CedarLeaf3x39.sound H peak he
  · exact CedarLeaf3x40.sound H peak he
  · exact CedarLeaf3x41.sound H peak he
  · exact CedarLeaf3x42.sound H peak he
  · exact CedarLeaf3x43.sound H peak he
end CedarRoot3
