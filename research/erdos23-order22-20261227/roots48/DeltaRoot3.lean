import DeltaBlock3x12
import DeltaBlock3x16
import DeltaBlock3x19
import DeltaBlock3x2
import DeltaBlock3x23
import DeltaBlock3x30
import DeltaBlock3x34
import DeltaBlock3x38
import DeltaBlock3x43
import DeltaBlock3x5
import DeltaBlock3x8
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaRoot3
def keys : List Nat := [4797720611456075, 293028096763167819, 581258472914879563, 1734179977521726539, 2310640729825150027, 2887101482128573515, 4040022986735420491, 4616483739038843979, 4904714115190555723, 5192944491342267467, 6345865995949114443, 6922326748252537931, 7498787500555961419, 8651709005162808395, 9228169757466231883, 9516400133617943627, 9804630509769655371, 10957552014376502347, 11534012766679925835, 12110473518983349323, 13263395023590196299, 13839855775893619787, 14416316528197043275, 15569238032803890251, 18451541794321007691, 20757384803534701643, 27674913831175783499, 29980756840389477451, 36898285868030559307, 37474746620333982795, 38627668124940829771, 39204128877244253259, 39780589629547676747, 40933511134154523723, 46121657904885335115, 46698118657188758603, 47851040161795605579, 48427500914099029067, 49003961666402452555, 50156883171009299531, 55345029941740110923, 57650872950953804875, 64568401978594886731, 66874244987808580683]
def moves : PivotRows.Table := [(24, [(10, 11)]), (32, [(4, 5)]), (40, [(10, 11)]), (56, [(10, 11)]), (96, [(4, 5)]), (152, [(10, 11)]), (160, [(4, 5)]), (168, [(10, 11)]), (184, [(10, 11)]), (224, [(4, 5)]), (280, [(10, 11)]), (288, [(4, 5)]), (296, [(10, 11)]), (312, [(10, 11)]), (352, [(4, 5)]), (392, [(10, 11)]), (408, [(10, 11)]), (416, [(4, 5)]), (424, [(10, 11)]), (440, [(10, 11)]), (448, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (464, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (480, [(4, 5)]), (496, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1312, [(4, 5)]), (1376, [(4, 5)])]
theorem walked : BandStep.check 11 4797720611456075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 4797720611456075) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 4797720611456075 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact DeltaLeaf3x0.sound H peak he
  · exact DeltaLeaf3x1.sound H peak he
  · exact DeltaLeaf3x2.sound H peak he
  · exact DeltaLeaf3x3.sound H peak he
  · exact DeltaLeaf3x4.sound H peak he
  · exact DeltaLeaf3x5.sound H peak he
  · exact DeltaLeaf3x6.sound H peak he
  · exact DeltaLeaf3x7.sound H peak he
  · exact DeltaLeaf3x8.sound H peak he
  · exact DeltaLeaf3x9.sound H peak he
  · exact DeltaLeaf3x10.sound H peak he
  · exact DeltaLeaf3x11.sound H peak he
  · exact DeltaLeaf3x12.sound H peak he
  · exact DeltaLeaf3x13.sound H peak he
  · exact DeltaLeaf3x14.sound H peak he
  · exact DeltaLeaf3x15.sound H peak he
  · exact DeltaLeaf3x16.sound H peak he
  · exact DeltaLeaf3x17.sound H peak he
  · exact DeltaLeaf3x18.sound H peak he
  · exact DeltaLeaf3x19.sound H peak he
  · exact DeltaLeaf3x20.sound H peak he
  · exact DeltaLeaf3x21.sound H peak he
  · exact DeltaLeaf3x22.sound H peak he
  · exact DeltaLeaf3x23.sound H peak he
  · exact DeltaLeaf3x24.sound H peak he
  · exact DeltaLeaf3x25.sound H peak he
  · exact DeltaLeaf3x26.sound H peak he
  · exact DeltaLeaf3x27.sound H peak he
  · exact DeltaLeaf3x28.sound H peak he
  · exact DeltaLeaf3x29.sound H peak he
  · exact DeltaLeaf3x30.sound H peak he
  · exact DeltaLeaf3x31.sound H peak he
  · exact DeltaLeaf3x32.sound H peak he
  · exact DeltaLeaf3x33.sound H peak he
  · exact DeltaLeaf3x34.sound H peak he
  · exact DeltaLeaf3x35.sound H peak he
  · exact DeltaLeaf3x36.sound H peak he
  · exact DeltaLeaf3x37.sound H peak he
  · exact DeltaLeaf3x38.sound H peak he
  · exact DeltaLeaf3x39.sound H peak he
  · exact DeltaLeaf3x40.sound H peak he
  · exact DeltaLeaf3x41.sound H peak he
  · exact DeltaLeaf3x42.sound H peak he
  · exact DeltaLeaf3x43.sound H peak he
end DeltaRoot3
