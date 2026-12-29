import AtlasLeaf3x0
import AtlasLeaf3x1
import AtlasLeaf3x2
import AtlasLeaf3x3
import AtlasLeaf3x4
import AtlasLeaf3x5
import AtlasLeaf3x6
import AtlasLeaf3x7
import AtlasLeaf3x8
import AtlasLeaf3x9
import AtlasLeaf3x10
import AtlasLeaf3x11
import AtlasLeaf3x12
import AtlasLeaf3x13
import AtlasLeaf3x14
import AtlasLeaf3x15
import AtlasLeaf3x16
import AtlasLeaf3x17
import AtlasLeaf3x18
import AtlasLeaf3x19
import AtlasLeaf3x20
import AtlasLeaf3x21
import AtlasLeaf3x22
import AtlasLeaf3x23
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasRoot3
def moves : PivotRows.Table := [(12, [(10, 11)]), (20, [(0, 2), (1, 2), (2, 6), (3, 10), (4, 11), (5, 7), (6, 11), (7, 11), (8, 10), (9, 11)]), (28, [(10, 11)]), (44, [(10, 11)]), (52, [(10, 11)]), (56, [(2, 3), (7, 8), (10, 11)]), (60, [(10, 11)]), (64, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (128, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (144, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (192, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (256, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (272, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (276, [(0, 2), (1, 2), (2, 6), (3, 10), (4, 11), (5, 7), (6, 11), (7, 11), (8, 10), (9, 11)]), (320, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (384, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 11)]), (400, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 11)]), (448, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 11)]), (512, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (524, [(10, 11)]), (532, [(0, 2), (1, 2), (2, 6), (3, 10), (4, 11), (5, 7), (6, 11), (7, 11), (8, 10), (9, 11)]), (540, [(10, 11)]), (576, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (640, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (648, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (656, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (704, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 11)]), (768, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (772, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (784, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (788, [(0, 2), (1, 2), (2, 6), (3, 10), (4, 11), (5, 7), (6, 11), (7, 11), (8, 10), (9, 11)]), (832, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (896, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 11)]), (912, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 11)]), (960, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 11)]), (1088, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (1152, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (1216, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)])]
theorem walked : BandStep.check 11 27727633023173707 [27727633023173707, 171842821099029579, 315958009174885451, 604188385326597195, 892418761478308939, 1180649137630020683, 1324764325705876555, 1468879513781732427, 1757109889933444171, 3486492146843714635, 4927644027602273355, 5504104779905696843, 9395214857953805387, 18618586894808581195, 18762702082884437067, 19050932459036148811, 19339162835187860555, 23950848853615248459, 36921215780442276939, 37209446156593988683, 38074137285049123915, 38362367661200835659, 40379980294262817867, 41821132175021376587] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 27727633023173707) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 27727633023173707 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact AtlasLeaf3x0.sound H peak he
  · exact AtlasLeaf3x1.sound H peak he
  · exact AtlasLeaf3x2.sound H peak he
  · exact AtlasLeaf3x3.sound H peak he
  · exact AtlasLeaf3x4.sound H peak he
  · exact AtlasLeaf3x5.sound H peak he
  · exact AtlasLeaf3x6.sound H peak he
  · exact AtlasLeaf3x7.sound H peak he
  · exact AtlasLeaf3x8.sound H peak he
  · exact AtlasLeaf3x9.sound H peak he
  · exact AtlasLeaf3x10.sound H peak he
  · exact AtlasLeaf3x11.sound H peak he
  · exact AtlasLeaf3x12.sound H peak he
  · exact AtlasLeaf3x13.sound H peak he
  · exact AtlasLeaf3x14.sound H peak he
  · exact AtlasLeaf3x15.sound H peak he
  · exact AtlasLeaf3x16.sound H peak he
  · exact AtlasLeaf3x17.sound H peak he
  · exact AtlasLeaf3x18.sound H peak he
  · exact AtlasLeaf3x19.sound H peak he
  · exact AtlasLeaf3x20.sound H peak he
  · exact AtlasLeaf3x21.sound H peak he
  · exact AtlasLeaf3x22.sound H peak he
  · exact AtlasLeaf3x23.sound H peak he
end AtlasRoot3
