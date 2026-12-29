import TwelveLeaf2x0
import TwelveLeaf2x1
import TwelveLeaf2x2
import TwelveLeaf2x3
import TwelveLeaf2x4
import TwelveLeaf2x5
import TwelveLeaf2x6
import TwelveLeaf2x7
import TwelveLeaf2x8
import TwelveLeaf2x9
import TwelveLeaf2x10
import TwelveLeaf2x11
import TwelveLeaf2x12
import TwelveLeaf2x13
import TwelveLeaf2x14
import TwelveLeaf2x15
import TwelveLeaf2x16
import TwelveLeaf2x17
import TwelveLeaf2x18
import TwelveLeaf2x19
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveRoot2
def moves : PivotRows.Table := [(1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1104, [(9, 10)]), (1280, [(9, 10)]), (1344, [(9, 10)]), (1600, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 8), (6, 8), (7, 11), (8, 9), (9, 10)]), (1616, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 8), (6, 8), (7, 11), (8, 9), (9, 10)]), (1792, [(0, 3), (1, 9), (2, 10), (4, 8), (5, 6), (7, 11), (9, 11), (10, 11)]), (1856, [(0, 3), (1, 6), (2, 8), (3, 9), (4, 9), (5, 10), (6, 11), (7, 11)])]
theorem walked : BandStep.check 11 5922525872063563 [5922525872063563, 582383278175487051, 1158844030478910539, 1735304782782334027, 2311765535085757515, 2888226287389181003, 3464687039692604491, 4041147791996027979, 9229294562726839371, 10382216067333686347, 11535137571940533323, 12688059076547380299, 18452666599581615179, 19029127351885038667, 20758509608795309131, 21334970361098732619, 27676038636436390987, 29981881645650084939, 55346154747000718411, 55922615499304141899] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 5922525872063563) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 5922525872063563 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact TwelveLeaf2x0.sound H peak he
  · exact TwelveLeaf2x1.sound H peak he
  · exact TwelveLeaf2x2.sound H peak he
  · exact TwelveLeaf2x3.sound H peak he
  · exact TwelveLeaf2x4.sound H peak he
  · exact TwelveLeaf2x5.sound H peak he
  · exact TwelveLeaf2x6.sound H peak he
  · exact TwelveLeaf2x7.sound H peak he
  · exact TwelveLeaf2x8.sound H peak he
  · exact TwelveLeaf2x9.sound H peak he
  · exact TwelveLeaf2x10.sound H peak he
  · exact TwelveLeaf2x11.sound H peak he
  · exact TwelveLeaf2x12.sound H peak he
  · exact TwelveLeaf2x13.sound H peak he
  · exact TwelveLeaf2x14.sound H peak he
  · exact TwelveLeaf2x15.sound H peak he
  · exact TwelveLeaf2x16.sound H peak he
  · exact TwelveLeaf2x17.sound H peak he
  · exact TwelveLeaf2x18.sound H peak he
  · exact TwelveLeaf2x19.sound H peak he
end TwelveRoot2
