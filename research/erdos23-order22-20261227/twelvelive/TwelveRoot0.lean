import TwelveLeaf0x0
import TwelveLeaf0x1
import TwelveLeaf0x2
import TwelveLeaf0x3
import TwelveLeaf0x4
import TwelveLeaf0x5
import TwelveLeaf0x6
import TwelveLeaf0x7
import TwelveLeaf0x8
import TwelveLeaf0x9
import TwelveLeaf0x10
import TwelveLeaf0x11
import TwelveLeaf0x12
import TwelveLeaf0x13
import TwelveLeaf0x14
import TwelveLeaf0x15
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveRoot0
def moves : PivotRows.Table := [(8, [(2, 3), (4, 5), (7, 8), (9, 10)]), (24, [(10, 11)]), (32, [(2, 3), (4, 5), (7, 8), (9, 10)]), (40, [(2, 3), (4, 5), (7, 8), (9, 10)]), (56, [(10, 11)]), (96, [(2, 3), (4, 5), (7, 8), (9, 10)]), (136, [(2, 3), (4, 5), (7, 8), (9, 10)]), (160, [(2, 3), (4, 5), (7, 8), (9, 10)]), (168, [(2, 3), (4, 5), (7, 8), (9, 10)]), (224, [(2, 3), (4, 5), (7, 8), (9, 10)]), (256, [(2, 3), (4, 5), (7, 8), (9, 10)]), (320, [(2, 3), (4, 5), (7, 8), (9, 10)]), (520, [(2, 3), (4, 5), (7, 8), (9, 10)]), (544, [(2, 3), (4, 5), (7, 8), (9, 10)]), (552, [(2, 3), (4, 5), (7, 8), (9, 10)]), (608, [(2, 3), (4, 5), (7, 8), (9, 10)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 11), (6, 7), (7, 9), (8, 10), (9, 11), (10, 11)]), (648, [(2, 3), (4, 5), (7, 8), (9, 10)]), (672, [(2, 3), (4, 5), (7, 8), (9, 10)]), (680, [(2, 3), (4, 5), (7, 8), (9, 10)]), (704, [(0, 7), (1, 2), (3, 4), (4, 11), (5, 10), (6, 7), (8, 9), (9, 11)]), (736, [(2, 3), (4, 5), (7, 8), (9, 10)]), (1024, [(2, 3), (4, 5), (7, 8), (9, 10)]), (1088, [(2, 3), (4, 5), (7, 8), (9, 10)]), (1280, [(2, 3), (4, 5), (7, 8), (9, 10)]), (1296, [(0, 8), (1, 3), (2, 5), (4, 9), (5, 11), (6, 8), (7, 10), (8, 11), (10, 11)]), (1344, [(2, 3), (4, 5), (7, 8), (9, 10)]), (1360, [(0, 8), (1, 3), (2, 3), (3, 5), (4, 11), (5, 9), (6, 8), (7, 8), (8, 10), (10, 11)])]
theorem walked : BandStep.check 11 23944350916871243 [23944350916871243, 600405103220294731, 1753326607827141707, 2329787360130565195, 2906248112433988683, 4059169617040835659, 4635630369344259147, 6941473378557953099, 9823777140075070539, 12129620149288764491, 13859002406199034955, 16164845415412728907, 18470688424626422859, 20776531433840116811, 37493893250639397963, 39799736259853091915] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 23944350916871243) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 23944350916871243 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact TwelveLeaf0x0.sound H peak he
  · exact TwelveLeaf0x1.sound H peak he
  · exact TwelveLeaf0x2.sound H peak he
  · exact TwelveLeaf0x3.sound H peak he
  · exact TwelveLeaf0x4.sound H peak he
  · exact TwelveLeaf0x5.sound H peak he
  · exact TwelveLeaf0x6.sound H peak he
  · exact TwelveLeaf0x7.sound H peak he
  · exact TwelveLeaf0x8.sound H peak he
  · exact TwelveLeaf0x9.sound H peak he
  · exact TwelveLeaf0x10.sound H peak he
  · exact TwelveLeaf0x11.sound H peak he
  · exact TwelveLeaf0x12.sound H peak he
  · exact TwelveLeaf0x13.sound H peak he
  · exact TwelveLeaf0x14.sound H peak he
  · exact TwelveLeaf0x15.sound H peak he
end TwelveRoot0
