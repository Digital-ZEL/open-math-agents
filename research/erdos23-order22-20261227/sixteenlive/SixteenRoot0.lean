import SixteenLeaf0x0
import SixteenLeaf0x1
import SixteenLeaf0x2
import SixteenLeaf0x3
import SixteenLeaf0x4
import SixteenLeaf0x5
import SixteenLeaf0x6
import SixteenLeaf0x7
import SixteenLeaf0x8
import SixteenLeaf0x9
import SixteenLeaf0x10
import SixteenLeaf0x11
import SixteenLeaf0x12
import SixteenLeaf0x13
import SixteenLeaf0x14
import SixteenLeaf0x15
import SixteenLeaf0x16
import SixteenLeaf0x17
import SixteenLeaf0x18
import SixteenLeaf0x19
import SixteenLeaf0x20
import SixteenLeaf0x21
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace SixteenRoot0
def moves : PivotRows.Table := [(24, [(10, 11)]), (40, [(10, 11)]), (56, [(10, 11)]), (256, [(0, 7), (3, 9), (5, 10), (6, 8)]), (272, [(0, 7), (3, 9), (5, 10), (6, 8)]), (280, [(10, 11)]), (296, [(10, 11)]), (312, [(10, 11)]), (512, [(0, 7), (3, 9), (5, 10), (6, 8)]), (528, [(0, 7), (3, 4), (4, 9), (5, 10), (6, 7), (7, 8), (9, 11), (10, 11)]), (576, [(0, 7), (3, 9), (5, 10), (6, 8)]), (592, [(0, 7), (3, 4), (4, 9), (5, 10), (6, 7), (7, 8), (9, 11), (10, 11)]), (1024, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1040, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1088, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1104, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1280, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1296, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1312, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1328, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1344, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1360, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1536, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1552, [(0, 7), (3, 4), (4, 9), (5, 10), (6, 7), (7, 8), (9, 11), (10, 11)]), (1600, [(0, 7), (3, 9), (5, 10), (6, 8)]), (1616, [(0, 7), (3, 4), (4, 9), (5, 10), (6, 7), (7, 8), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 4814213319427147 [4814213319427147, 293044589471138891, 581274965622850635, 1157735717926274123, 1734196470229697611, 2310657222533121099, 2887117974836544587, 3463578727139968075, 4040039479443391563, 9516416626325914699, 10381107754781049931, 10957568507084473419, 11534029259387896907, 12110490011691320395, 12686950763994743883, 13263411516298167371, 38051223865345377355, 38627684617648800843, 40357066874559071307, 40933527626862494795, 49580438911413847115, 50156899663717270603] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 4814213319427147) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 4814213319427147 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact SixteenLeaf0x0.sound H peak he
  · exact SixteenLeaf0x1.sound H peak he
  · exact SixteenLeaf0x2.sound H peak he
  · exact SixteenLeaf0x3.sound H peak he
  · exact SixteenLeaf0x4.sound H peak he
  · exact SixteenLeaf0x5.sound H peak he
  · exact SixteenLeaf0x6.sound H peak he
  · exact SixteenLeaf0x7.sound H peak he
  · exact SixteenLeaf0x8.sound H peak he
  · exact SixteenLeaf0x9.sound H peak he
  · exact SixteenLeaf0x10.sound H peak he
  · exact SixteenLeaf0x11.sound H peak he
  · exact SixteenLeaf0x12.sound H peak he
  · exact SixteenLeaf0x13.sound H peak he
  · exact SixteenLeaf0x14.sound H peak he
  · exact SixteenLeaf0x15.sound H peak he
  · exact SixteenLeaf0x16.sound H peak he
  · exact SixteenLeaf0x17.sound H peak he
  · exact SixteenLeaf0x18.sound H peak he
  · exact SixteenLeaf0x19.sound H peak he
  · exact SixteenLeaf0x20.sound H peak he
  · exact SixteenLeaf0x21.sound H peak he
end SixteenRoot0
