import TwelveLeaf3x0
import TwelveLeaf3x1
import TwelveLeaf3x2
import TwelveLeaf3x3
import TwelveLeaf3x4
import TwelveLeaf3x5
import TwelveLeaf3x6
import TwelveLeaf3x7
import TwelveLeaf3x8
import TwelveLeaf3x9
import TwelveLeaf3x10
import TwelveLeaf3x11
import TwelveLeaf3x12
import TwelveLeaf3x13
import TwelveLeaf3x14
import TwelveLeaf3x15
import TwelveLeaf3x16
import TwelveLeaf3x17
import TwelveLeaf3x18
import TwelveLeaf3x19
import TwelveLeaf3x20
import TwelveLeaf3x21
import TwelveLeaf3x22
import TwelveLeaf3x23
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveRoot3
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (224, [(4, 5), (9, 10)]), (288, [(4, 5), (9, 10)]), (352, [(4, 5), (9, 10)]), (384, [(6, 7)]), (400, [(6, 7)]), (416, [(6, 7)]), (432, [(6, 7)]), (480, [(4, 5), (9, 10)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (640, [(6, 7)]), (672, [(6, 7)]), (704, [(0, 3), (1, 6), (2, 7), (4, 9), (5, 10), (8, 11)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 3), (1, 6), (2, 7), (4, 9), (5, 10), (8, 11)]), (1664, [(6, 7)]), (1728, [(0, 3), (1, 6), (2, 7), (4, 9), (5, 10), (8, 11)])]
theorem walked : BandStep.check 11 10433817232213067 [10433817232213067, 586894569535636555, 1739816074142483531, 2316276826445907019, 2892737578749330507, 4045659083356177483, 6927962844873294923, 7504423597176718411, 8657345101783565387, 9233805854086988875, 9810266606390412363, 10963188110997259339, 11539648863300682827, 12116109615604106315, 13269031120210953291, 16151334881728070731, 16727795634031494219, 17880717138638341195, 18457177890941764683, 20763020900155458635, 37480382716954739787, 39786225726168433739, 55350666038360867915, 57656509047574561867] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 10433817232213067) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 10433817232213067 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact TwelveLeaf3x0.sound H peak he
  · exact TwelveLeaf3x1.sound H peak he
  · exact TwelveLeaf3x2.sound H peak he
  · exact TwelveLeaf3x3.sound H peak he
  · exact TwelveLeaf3x4.sound H peak he
  · exact TwelveLeaf3x5.sound H peak he
  · exact TwelveLeaf3x6.sound H peak he
  · exact TwelveLeaf3x7.sound H peak he
  · exact TwelveLeaf3x8.sound H peak he
  · exact TwelveLeaf3x9.sound H peak he
  · exact TwelveLeaf3x10.sound H peak he
  · exact TwelveLeaf3x11.sound H peak he
  · exact TwelveLeaf3x12.sound H peak he
  · exact TwelveLeaf3x13.sound H peak he
  · exact TwelveLeaf3x14.sound H peak he
  · exact TwelveLeaf3x15.sound H peak he
  · exact TwelveLeaf3x16.sound H peak he
  · exact TwelveLeaf3x17.sound H peak he
  · exact TwelveLeaf3x18.sound H peak he
  · exact TwelveLeaf3x19.sound H peak he
  · exact TwelveLeaf3x20.sound H peak he
  · exact TwelveLeaf3x21.sound H peak he
  · exact TwelveLeaf3x22.sound H peak he
  · exact TwelveLeaf3x23.sound H peak he
end TwelveRoot3
