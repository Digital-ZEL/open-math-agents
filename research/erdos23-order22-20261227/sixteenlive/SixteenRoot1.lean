import SixteenLeaf1x0
import SixteenLeaf1x1
import SixteenLeaf1x2
import SixteenLeaf1x3
import SixteenLeaf1x4
import SixteenLeaf1x5
import SixteenLeaf1x6
import SixteenLeaf1x7
import SixteenLeaf1x8
import SixteenLeaf1x9
import SixteenLeaf1x10
import SixteenLeaf1x11
import SixteenLeaf1x12
import SixteenLeaf1x13
import SixteenLeaf1x14
import SixteenLeaf1x15
import SixteenLeaf1x16
import SixteenLeaf1x17
import SixteenLeaf1x18
import SixteenLeaf1x19
import SixteenLeaf1x20
import SixteenLeaf1x21
import SixteenLeaf1x22
import SixteenLeaf1x23
import SixteenLeaf1x24
import SixteenLeaf1x25
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace SixteenRoot1
def moves : PivotRows.Table := [(512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(8, 9)]), (832, [(0, 3), (1, 8), (2, 9), (4, 6), (5, 10), (6, 10), (7, 11)]), (848, [(0, 3), (1, 8), (2, 9), (4, 6), (5, 10), (6, 10), (7, 11)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1792, [(0, 3), (1, 8), (2, 9), (4, 10), (5, 6), (7, 11), (8, 11), (9, 11), (10, 11)]), (1808, [(0, 3), (1, 8), (2, 9), (4, 10), (5, 6), (7, 11), (8, 11), (9, 11), (10, 11)]), (1856, [(0, 3), (1, 6), (2, 8), (3, 9), (4, 9), (5, 10), (6, 11), (7, 11)]), (1872, [(0, 3), (1, 6), (2, 8), (3, 9), (4, 9), (5, 10), (6, 11), (7, 11)])]
theorem walked : BandStep.check 11 293064992556107 [293064992556107, 576753817295979595, 1153214569599403083, 1729675321902826571, 2306136074206250059, 2882596826509673547, 3459057578813097035, 4035518331116520523, 9223665101847331915, 9800125854150755403, 11529508111061025867, 12105968863364449355, 27670409175556883531, 28246869927860307019, 36893781212411659339, 37470241964715082827, 38046702717018506315, 38623163469321929803, 39199624221625353291, 39776084973928776779, 40352545726232200267, 40929006478535623755, 46117153249266435147, 46693614001569858635, 48422996258480129099, 48999457010783552587] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 293064992556107) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 293064992556107 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact SixteenLeaf1x0.sound H peak he
  · exact SixteenLeaf1x1.sound H peak he
  · exact SixteenLeaf1x2.sound H peak he
  · exact SixteenLeaf1x3.sound H peak he
  · exact SixteenLeaf1x4.sound H peak he
  · exact SixteenLeaf1x5.sound H peak he
  · exact SixteenLeaf1x6.sound H peak he
  · exact SixteenLeaf1x7.sound H peak he
  · exact SixteenLeaf1x8.sound H peak he
  · exact SixteenLeaf1x9.sound H peak he
  · exact SixteenLeaf1x10.sound H peak he
  · exact SixteenLeaf1x11.sound H peak he
  · exact SixteenLeaf1x12.sound H peak he
  · exact SixteenLeaf1x13.sound H peak he
  · exact SixteenLeaf1x14.sound H peak he
  · exact SixteenLeaf1x15.sound H peak he
  · exact SixteenLeaf1x16.sound H peak he
  · exact SixteenLeaf1x17.sound H peak he
  · exact SixteenLeaf1x18.sound H peak he
  · exact SixteenLeaf1x19.sound H peak he
  · exact SixteenLeaf1x20.sound H peak he
  · exact SixteenLeaf1x21.sound H peak he
  · exact SixteenLeaf1x22.sound H peak he
  · exact SixteenLeaf1x23.sound H peak he
  · exact SixteenLeaf1x24.sound H peak he
  · exact SixteenLeaf1x25.sound H peak he
end SixteenRoot1
