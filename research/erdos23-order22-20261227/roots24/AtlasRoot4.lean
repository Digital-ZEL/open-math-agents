import AtlasLeaf4x0
import AtlasLeaf4x1
import AtlasLeaf4x2
import AtlasLeaf4x3
import AtlasLeaf4x4
import AtlasLeaf4x5
import AtlasLeaf4x6
import AtlasLeaf4x7
import AtlasLeaf4x8
import AtlasLeaf4x9
import AtlasLeaf4x10
import AtlasLeaf4x11
import AtlasLeaf4x12
import AtlasLeaf4x13
import AtlasLeaf4x14
import AtlasLeaf4x15
import AtlasLeaf4x16
import AtlasLeaf4x17
import AtlasLeaf4x18
import AtlasLeaf4x19
import AtlasLeaf4x20
import AtlasLeaf4x21
import AtlasLeaf4x22
import AtlasLeaf4x23
import AtlasLeaf4x24
import AtlasLeaf4x25
import AtlasLeaf4x26
import AtlasLeaf4x27
import AtlasLeaf4x28
import AtlasLeaf4x29
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasRoot4
def moves : PivotRows.Table := [(16, [(1, 2), (3, 4), (8, 9)]), (48, [(1, 2), (3, 4), (8, 9)]), (56, [(10, 11)]), (80, [(1, 2), (3, 4), (8, 9)]), (112, [(1, 2), (3, 4), (8, 9)]), (120, [(10, 11)]), (128, [(6, 7)]), (136, [(6, 7)]), (144, [(6, 7)]), (152, [(6, 7)]), (160, [(6, 7)]), (168, [(6, 7)]), (176, [(6, 7)]), (184, [(10, 11)]), (208, [(1, 2), (3, 4), (8, 9)]), (240, [(1, 2), (3, 4), (8, 9)]), (248, [(10, 11)]), (272, [(1, 2), (3, 4), (8, 9)]), (304, [(1, 2), (3, 4), (8, 9)]), (336, [(1, 2), (3, 4), (8, 9)]), (368, [(1, 2), (3, 4), (8, 9)]), (384, [(6, 7)]), (400, [(6, 7)]), (416, [(6, 7)]), (432, [(6, 7)]), (464, [(1, 2), (3, 4), (8, 9)]), (496, [(1, 2), (3, 4), (8, 9)]), (512, [(1, 2), (3, 4), (8, 9)]), (544, [(1, 2), (3, 4), (8, 9)]), (576, [(1, 2), (3, 4), (8, 9)]), (608, [(1, 2), (3, 4), (8, 9)]), (640, [(6, 7)]), (648, [(6, 7)]), (672, [(6, 7)]), (680, [(6, 7)]), (704, [(1, 2), (3, 4), (8, 9)]), (736, [(1, 2), (3, 4), (8, 9)]), (744, [(0, 11), (1, 3), (2, 6), (3, 5), (4, 7), (5, 9), (6, 10), (7, 11), (8, 9), (9, 10), (10, 11)]), (1536, [(1, 2), (3, 4), (8, 9)]), (1568, [(1, 2), (3, 4), (8, 9)])]
theorem walked : BandStep.check 11 7618793643902027 [7618793643902027, 295849169795613771, 872309922099037259, 1160540298250749003, 1448770674402460747, 2313461802857595979, 2601692179009307723, 3178152931312731211, 3466383307464442955, 3754613683616154699, 6925147821284983883, 7213378197436695627, 7789838949740119115, 8078069325891830859, 8366299702043542603, 9230990830498677835, 10383912335105524811, 11536833839712371787, 12689755344319218763, 16148519858139759691, 17301441362746606667, 18742593243505165387, 19895514748112012363, 21048436252718859339, 22201357757325706315, 25660122271146247243, 36901106941063005259, 38054028445669852235, 46124478977917781067, 47277400482524628043] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 7618793643902027) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 7618793643902027 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact AtlasLeaf4x0.sound H peak he
  · exact AtlasLeaf4x1.sound H peak he
  · exact AtlasLeaf4x2.sound H peak he
  · exact AtlasLeaf4x3.sound H peak he
  · exact AtlasLeaf4x4.sound H peak he
  · exact AtlasLeaf4x5.sound H peak he
  · exact AtlasLeaf4x6.sound H peak he
  · exact AtlasLeaf4x7.sound H peak he
  · exact AtlasLeaf4x8.sound H peak he
  · exact AtlasLeaf4x9.sound H peak he
  · exact AtlasLeaf4x10.sound H peak he
  · exact AtlasLeaf4x11.sound H peak he
  · exact AtlasLeaf4x12.sound H peak he
  · exact AtlasLeaf4x13.sound H peak he
  · exact AtlasLeaf4x14.sound H peak he
  · exact AtlasLeaf4x15.sound H peak he
  · exact AtlasLeaf4x16.sound H peak he
  · exact AtlasLeaf4x17.sound H peak he
  · exact AtlasLeaf4x18.sound H peak he
  · exact AtlasLeaf4x19.sound H peak he
  · exact AtlasLeaf4x20.sound H peak he
  · exact AtlasLeaf4x21.sound H peak he
  · exact AtlasLeaf4x22.sound H peak he
  · exact AtlasLeaf4x23.sound H peak he
  · exact AtlasLeaf4x24.sound H peak he
  · exact AtlasLeaf4x25.sound H peak he
  · exact AtlasLeaf4x26.sound H peak he
  · exact AtlasLeaf4x27.sound H peak he
  · exact AtlasLeaf4x28.sound H peak he
  · exact AtlasLeaf4x29.sound H peak he
end AtlasRoot4
