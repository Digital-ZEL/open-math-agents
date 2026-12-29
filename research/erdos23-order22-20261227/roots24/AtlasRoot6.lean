import AtlasLeaf6x0
import AtlasLeaf6x1
import AtlasLeaf6x2
import AtlasLeaf6x3
import AtlasLeaf6x4
import AtlasLeaf6x5
import AtlasLeaf6x6
import AtlasLeaf6x7
import AtlasLeaf6x8
import AtlasLeaf6x9
import AtlasLeaf6x10
import AtlasLeaf6x11
import AtlasLeaf6x12
import AtlasLeaf6x13
import AtlasLeaf6x14
import AtlasLeaf6x15
import AtlasLeaf6x16
import AtlasLeaf6x17
import AtlasLeaf6x18
import AtlasLeaf6x19
import AtlasLeaf6x20
import AtlasLeaf6x21
import AtlasLeaf6x22
import AtlasLeaf6x23
import AtlasLeaf6x24
import AtlasLeaf6x25
import AtlasLeaf6x26
import AtlasLeaf6x27
import AtlasLeaf6x28
import AtlasLeaf6x29
import AtlasLeaf6x30
import AtlasLeaf6x31
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasRoot6
def moves : PivotRows.Table := [(128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (640, [(6, 7)]), (656, [(6, 7)]), (704, [(0, 3), (1, 6), (2, 7), (4, 9), (5, 10), (8, 11), (9, 10)]), (720, [(0, 3), (1, 6), (2, 7), (4, 9), (5, 10), (8, 11), (9, 10)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1184, [(6, 7)]), (1200, [(6, 7)]), (1664, [(6, 7)]), (1680, [(6, 7)]), (1728, [(0, 3), (1, 6), (2, 7), (4, 9), (5, 10), (8, 11)]), (1744, [(0, 3), (1, 6), (2, 7), (4, 9), (5, 10), (8, 11)])]
theorem walked : BandStep.check 11 9309021131965515 [9309021131965515, 585769773435389003, 1162230525738812491, 1738691278042235979, 2315152030345659467, 2891612782649082955, 3468073534952506443, 4044534287255929931, 6926838048773047371, 7503298801076470859, 8079759553379894347, 8656220305683317835, 18456053094841517131, 19032513847144940619, 20761896104055211083, 21338356856358634571, 36902797168551068747, 37479257920854492235, 38055718673157915723, 38632179425461339211, 39208640177764762699, 39785100930068186187, 40361561682371609675, 40938022434675033163, 43820326196192150603, 44396786948495574091, 44973247700798997579, 45549708453102421067, 55349541242260620363, 55926001994564043851, 57655384251474314315, 58231845003777737803] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 9309021131965515) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 9309021131965515 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact AtlasLeaf6x0.sound H peak he
  · exact AtlasLeaf6x1.sound H peak he
  · exact AtlasLeaf6x2.sound H peak he
  · exact AtlasLeaf6x3.sound H peak he
  · exact AtlasLeaf6x4.sound H peak he
  · exact AtlasLeaf6x5.sound H peak he
  · exact AtlasLeaf6x6.sound H peak he
  · exact AtlasLeaf6x7.sound H peak he
  · exact AtlasLeaf6x8.sound H peak he
  · exact AtlasLeaf6x9.sound H peak he
  · exact AtlasLeaf6x10.sound H peak he
  · exact AtlasLeaf6x11.sound H peak he
  · exact AtlasLeaf6x12.sound H peak he
  · exact AtlasLeaf6x13.sound H peak he
  · exact AtlasLeaf6x14.sound H peak he
  · exact AtlasLeaf6x15.sound H peak he
  · exact AtlasLeaf6x16.sound H peak he
  · exact AtlasLeaf6x17.sound H peak he
  · exact AtlasLeaf6x18.sound H peak he
  · exact AtlasLeaf6x19.sound H peak he
  · exact AtlasLeaf6x20.sound H peak he
  · exact AtlasLeaf6x21.sound H peak he
  · exact AtlasLeaf6x22.sound H peak he
  · exact AtlasLeaf6x23.sound H peak he
  · exact AtlasLeaf6x24.sound H peak he
  · exact AtlasLeaf6x25.sound H peak he
  · exact AtlasLeaf6x26.sound H peak he
  · exact AtlasLeaf6x27.sound H peak he
  · exact AtlasLeaf6x28.sound H peak he
  · exact AtlasLeaf6x29.sound H peak he
  · exact AtlasLeaf6x30.sound H peak he
  · exact AtlasLeaf6x31.sound H peak he
end AtlasRoot6
