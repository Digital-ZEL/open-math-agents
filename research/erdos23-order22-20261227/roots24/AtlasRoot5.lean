import AtlasLeaf5x0
import AtlasLeaf5x1
import AtlasLeaf5x2
import AtlasLeaf5x3
import AtlasLeaf5x4
import AtlasLeaf5x5
import AtlasLeaf5x6
import AtlasLeaf5x7
import AtlasLeaf5x8
import AtlasLeaf5x9
import AtlasLeaf5x10
import AtlasLeaf5x11
import AtlasLeaf5x12
import AtlasLeaf5x13
import AtlasLeaf5x14
import AtlasLeaf5x15
import AtlasLeaf5x16
import AtlasLeaf5x17
import AtlasLeaf5x18
import AtlasLeaf5x19
import AtlasLeaf5x20
import AtlasLeaf5x21
import AtlasLeaf5x22
import AtlasLeaf5x23
import AtlasLeaf5x24
import AtlasLeaf5x25
import AtlasLeaf5x26
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasRoot5
def moves : PivotRows.Table := [(16, [(3, 4), (6, 7)]), (24, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 10), (8, 9), (9, 11)]), (48, [(3, 4), (6, 7)]), (56, [(10, 11)]), (80, [(3, 4), (6, 7)]), (112, [(3, 4), (6, 7)]), (128, [(3, 4), (6, 7)]), (160, [(3, 4), (6, 7)]), (272, [(3, 4), (6, 7)]), (280, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 10), (8, 9), (9, 11)]), (304, [(3, 4), (6, 7)]), (312, [(10, 11)]), (336, [(3, 4), (6, 7)]), (368, [(3, 4), (6, 7)]), (384, [(3, 4), (6, 7)]), (416, [(3, 4), (6, 7)]), (448, [(0, 8), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (480, [(0, 8), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (640, [(3, 4), (6, 7)]), (1152, [(3, 4), (6, 7)]), (1184, [(3, 4), (6, 7)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 8), (5, 11), (6, 9), (7, 10), (8, 11), (9, 11), (10, 11)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 8), (5, 11), (6, 9), (7, 10), (8, 11), (9, 11), (10, 11)]), (1664, [(3, 4), (6, 7)]), (1728, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 8), (5, 11), (6, 9), (7, 10), (8, 11), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 9873066318824523 [9873066318824523, 298103442470536267, 1162794570925671499, 1451024947077383243, 2315716075532518475, 3468637580139365451, 4909789460897924171, 6062710965504771147, 6927402093959906379, 8080323598566753355, 9233245103173600331, 9521475479325312075, 10386166607780447307, 10674396983932159051, 11539088112387294283, 12692009616994141259, 14133161497752699979, 15286083002359546955, 18456617140028376139, 20762460149242070091, 25374146167669457995, 36903361213737927755, 38056282718344774731, 39209204222951621707, 40362125727558468683, 43820890241379009611, 44973811745985856587] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 9873066318824523) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 9873066318824523 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact AtlasLeaf5x0.sound H peak he
  · exact AtlasLeaf5x1.sound H peak he
  · exact AtlasLeaf5x2.sound H peak he
  · exact AtlasLeaf5x3.sound H peak he
  · exact AtlasLeaf5x4.sound H peak he
  · exact AtlasLeaf5x5.sound H peak he
  · exact AtlasLeaf5x6.sound H peak he
  · exact AtlasLeaf5x7.sound H peak he
  · exact AtlasLeaf5x8.sound H peak he
  · exact AtlasLeaf5x9.sound H peak he
  · exact AtlasLeaf5x10.sound H peak he
  · exact AtlasLeaf5x11.sound H peak he
  · exact AtlasLeaf5x12.sound H peak he
  · exact AtlasLeaf5x13.sound H peak he
  · exact AtlasLeaf5x14.sound H peak he
  · exact AtlasLeaf5x15.sound H peak he
  · exact AtlasLeaf5x16.sound H peak he
  · exact AtlasLeaf5x17.sound H peak he
  · exact AtlasLeaf5x18.sound H peak he
  · exact AtlasLeaf5x19.sound H peak he
  · exact AtlasLeaf5x20.sound H peak he
  · exact AtlasLeaf5x21.sound H peak he
  · exact AtlasLeaf5x22.sound H peak he
  · exact AtlasLeaf5x23.sound H peak he
  · exact AtlasLeaf5x24.sound H peak he
  · exact AtlasLeaf5x25.sound H peak he
  · exact AtlasLeaf5x26.sound H peak he
end AtlasRoot5
