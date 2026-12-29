import TwelveLeaf1x0
import TwelveLeaf1x1
import TwelveLeaf1x2
import TwelveLeaf1x3
import TwelveLeaf1x4
import TwelveLeaf1x5
import TwelveLeaf1x6
import TwelveLeaf1x7
import TwelveLeaf1x8
import TwelveLeaf1x9
import TwelveLeaf1x10
import TwelveLeaf1x11
import TwelveLeaf1x12
import TwelveLeaf1x13
import TwelveLeaf1x14
import TwelveLeaf1x15
import TwelveLeaf1x16
import TwelveLeaf1x17
import TwelveLeaf1x18
import TwelveLeaf1x19
import TwelveLeaf1x20
import TwelveLeaf1x21
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveRoot1
def moves : PivotRows.Table := [(64, [(5, 6)]), (80, [(5, 6)]), (192, [(5, 6)]), (320, [(5, 6)]), (336, [(5, 6)]), (448, [(5, 6)]), (1024, [(9, 10)]), (1152, [(9, 10)])]
theorem walked : BandStep.check 11 12973141517173835 [12973141517173835, 589433893820597323, 1165894646124020811, 1742355398427444299, 3471737655337714763, 4048198407641138251, 4624659159944561739, 5777580664551408715, 8083423673765102667, 9236345178371949643, 9812805930675373131, 10389266682978796619, 10965727435282220107, 12695109692192490571, 13271570444495914059, 13848031196799337547, 15000952701406184523, 17306795710619878475, 18459717215226725451, 23071403233654113355, 55353205362645828683, 59964891381073216587] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 12973141517173835) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 12973141517173835 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact TwelveLeaf1x0.sound H peak he
  · exact TwelveLeaf1x1.sound H peak he
  · exact TwelveLeaf1x2.sound H peak he
  · exact TwelveLeaf1x3.sound H peak he
  · exact TwelveLeaf1x4.sound H peak he
  · exact TwelveLeaf1x5.sound H peak he
  · exact TwelveLeaf1x6.sound H peak he
  · exact TwelveLeaf1x7.sound H peak he
  · exact TwelveLeaf1x8.sound H peak he
  · exact TwelveLeaf1x9.sound H peak he
  · exact TwelveLeaf1x10.sound H peak he
  · exact TwelveLeaf1x11.sound H peak he
  · exact TwelveLeaf1x12.sound H peak he
  · exact TwelveLeaf1x13.sound H peak he
  · exact TwelveLeaf1x14.sound H peak he
  · exact TwelveLeaf1x15.sound H peak he
  · exact TwelveLeaf1x16.sound H peak he
  · exact TwelveLeaf1x17.sound H peak he
  · exact TwelveLeaf1x18.sound H peak he
  · exact TwelveLeaf1x19.sound H peak he
  · exact TwelveLeaf1x20.sound H peak he
  · exact TwelveLeaf1x21.sound H peak he
end TwelveRoot1
