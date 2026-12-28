import BandLeaf2x0
import BandLeaf2x1
import BandLeaf2x2
import BandLeaf2x3
import BandLeaf2x4
import BandLeaf2x5
import BandLeaf2x6
import BandLeaf2x7
import BandLeaf2x8
import BandLeaf2x9
import BandLeaf2x10
import BandLeaf2x11
import BandLeaf2x12
import BandLeaf2x13
import BandLeaf2x14
import BandLeaf2x15
import BandLeaf2x16
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace BandRoot2
def moves : PivotRows.Table := [(8, [(1, 3), (2, 4), (7, 9), (8, 10)]), (16, [(3, 4)]), (24, [(1, 3), (2, 4), (7, 9), (8, 10)]), (40, [(1, 3), (2, 4), (7, 9), (8, 10)]), (48, [(3, 4)]), (56, [(10, 11)]), (136, [(1, 3), (2, 4), (7, 9), (8, 10)]), (144, [(3, 4)]), (152, [(1, 3), (2, 4), (7, 9), (8, 10)]), (264, [(1, 3), (2, 4), (7, 9), (8, 10)]), (272, [(3, 4)]), (280, [(1, 3), (2, 4), (7, 9), (8, 10)]), (296, [(1, 3), (2, 4), (7, 9), (8, 10)]), (304, [(3, 4)]), (312, [(10, 11)]), (392, [(1, 3), (2, 4), (7, 9), (8, 10)]), (400, [(3, 4)]), (408, [(10, 11)]), (448, [(0, 6), (5, 11), (9, 11), (10, 11)]), (512, [(1, 3), (2, 4), (7, 9), (8, 10)]), (576, [(1, 3), (2, 4), (7, 9), (8, 10)]), (1024, [(1, 3), (2, 4), (7, 9), (8, 10)]), (1056, [(1, 3), (2, 4), (7, 9), (8, 10)]), (1088, [(1, 3), (2, 4), (7, 9), (8, 10)]), (1120, [(1, 3), (2, 4), (7, 9), (8, 10)]), (1536, [(1, 3), (2, 4), (7, 9), (8, 10)]), (1600, [(1, 3), (2, 4), (7, 9), (8, 10)])]
theorem walked : BandStep.check 11 5369466725532747 [5369466725532747, 1158290971332379723, 2311212475939226699, 3464133980546073675, 4617055485152920651, 6922898494366614603, 9228741503580308555, 10381663008187155531, 11534584512794002507, 12687506017400849483, 13840427522007696459, 23063799558862472267, 25369642568076166219, 46122229650999411787, 47275151155606258763, 48428072660213105739, 49580994164819952715] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 5369466725532747) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 5369466725532747 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BandLeaf2x0.sound H peak he
  · exact BandLeaf2x1.sound H peak he
  · exact BandLeaf2x2.sound H peak he
  · exact BandLeaf2x3.sound H peak he
  · exact BandLeaf2x4.sound H peak he
  · exact BandLeaf2x5.sound H peak he
  · exact BandLeaf2x6.sound H peak he
  · exact BandLeaf2x7.sound H peak he
  · exact BandLeaf2x8.sound H peak he
  · exact BandLeaf2x9.sound H peak he
  · exact BandLeaf2x10.sound H peak he
  · exact BandLeaf2x11.sound H peak he
  · exact BandLeaf2x12.sound H peak he
  · exact BandLeaf2x13.sound H peak he
  · exact BandLeaf2x14.sound H peak he
  · exact BandLeaf2x15.sound H peak he
  · exact BandLeaf2x16.sound H peak he
end BandRoot2
