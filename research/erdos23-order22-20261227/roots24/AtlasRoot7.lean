import AtlasLeaf7x0
import AtlasLeaf7x1
import AtlasLeaf7x2
import AtlasLeaf7x3
import AtlasLeaf7x4
import AtlasLeaf7x5
import AtlasLeaf7x6
import AtlasLeaf7x7
import AtlasLeaf7x8
import AtlasLeaf7x9
import AtlasLeaf7x10
import AtlasLeaf7x11
import AtlasLeaf7x12
import AtlasLeaf7x13
import AtlasLeaf7x14
import AtlasLeaf7x15
import AtlasLeaf7x16
import AtlasLeaf7x17
import AtlasLeaf7x18
import AtlasLeaf7x19
import AtlasLeaf7x20
import AtlasLeaf7x21
import AtlasLeaf7x22
import AtlasLeaf7x23
import AtlasLeaf7x24
import AtlasLeaf7x25
import AtlasLeaf7x26
import AtlasLeaf7x27
import AtlasLeaf7x28
import AtlasLeaf7x29
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasRoot7
def moves : PivotRows.Table := [(16, [(3, 4), (6, 7)]), (24, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 10), (8, 9), (9, 11)]), (48, [(3, 4), (6, 7)]), (56, [(10, 11)]), (80, [(3, 4), (6, 7)]), (112, [(3, 4), (6, 7)]), (128, [(3, 4), (6, 7)]), (160, [(3, 4), (6, 7)]), (272, [(3, 4), (6, 7)]), (280, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 10), (8, 9), (9, 11)]), (304, [(3, 4), (6, 7)]), (312, [(10, 11)]), (336, [(3, 4), (6, 7)]), (368, [(3, 4), (6, 7)]), (384, [(3, 4), (6, 7)]), (416, [(3, 4), (6, 7)]), (448, [(0, 8), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (480, [(0, 8), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (640, [(3, 4), (6, 7)]), (672, [(3, 4), (6, 7)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1664, [(3, 4), (6, 7)]), (1696, [(3, 4), (6, 7)])]
theorem walked : BandStep.check 11 9870867295568971 [9870867295568971, 298101243447280715, 1162792371902415947, 1451022748054127691, 2315713876509262923, 3468635381116109899, 4909787261874668619, 6062708766481515595, 6927399894936650827, 8080321399543497803, 9233242904150344779, 9521473280302056523, 10386164408757191755, 10674394784908903499, 11539085913364038731, 12692007417970885707, 14133159298729444427, 15286080803336291403, 18456614941005120587, 19609536445611967563, 20762457950218814539, 21915379454825661515, 25374143968646202443, 26527065473253049419, 55350103088424223819, 56503024593031070795, 57655946097637917771, 58808867602244764747, 62267632116065305675, 63420553620672152651] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 9870867295568971) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 9870867295568971 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact AtlasLeaf7x0.sound H peak he
  · exact AtlasLeaf7x1.sound H peak he
  · exact AtlasLeaf7x2.sound H peak he
  · exact AtlasLeaf7x3.sound H peak he
  · exact AtlasLeaf7x4.sound H peak he
  · exact AtlasLeaf7x5.sound H peak he
  · exact AtlasLeaf7x6.sound H peak he
  · exact AtlasLeaf7x7.sound H peak he
  · exact AtlasLeaf7x8.sound H peak he
  · exact AtlasLeaf7x9.sound H peak he
  · exact AtlasLeaf7x10.sound H peak he
  · exact AtlasLeaf7x11.sound H peak he
  · exact AtlasLeaf7x12.sound H peak he
  · exact AtlasLeaf7x13.sound H peak he
  · exact AtlasLeaf7x14.sound H peak he
  · exact AtlasLeaf7x15.sound H peak he
  · exact AtlasLeaf7x16.sound H peak he
  · exact AtlasLeaf7x17.sound H peak he
  · exact AtlasLeaf7x18.sound H peak he
  · exact AtlasLeaf7x19.sound H peak he
  · exact AtlasLeaf7x20.sound H peak he
  · exact AtlasLeaf7x21.sound H peak he
  · exact AtlasLeaf7x22.sound H peak he
  · exact AtlasLeaf7x23.sound H peak he
  · exact AtlasLeaf7x24.sound H peak he
  · exact AtlasLeaf7x25.sound H peak he
  · exact AtlasLeaf7x26.sound H peak he
  · exact AtlasLeaf7x27.sound H peak he
  · exact AtlasLeaf7x28.sound H peak he
  · exact AtlasLeaf7x29.sound H peak he
end AtlasRoot7
