import DeltaBlock7x10
import DeltaBlock7x14
import DeltaBlock7x18
import DeltaBlock7x2
import DeltaBlock7x22
import DeltaBlock7x25
import DeltaBlock7x29
import DeltaBlock7x34
import DeltaBlock7x38
import DeltaBlock7x4
import DeltaBlock7x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaRoot7
def keys : List Nat := [21675088822699083, 309905464974410827, 598135841126122571, 1174596593429546059, 1462826969581257803, 1751057345732969547, 3480439602643240011, 3768669978794951755, 4056900354946663499, 4633361107250086987, 5209821859553510475, 5786282611856933963, 6362743364160357451, 8092125621070627915, 8668586373374051403, 13856733144104862795, 14433193896408286283, 15009654648711709771, 15586115401015133259, 17315497657925403723, 17891958410228827211, 18468419162532250699, 18756649538683962443, 19621340667139097675, 19909571043290809419, 21927183676352791627, 22215414052504503371, 23080105180959638603, 24233026685566485579, 26538869694780179531, 32303477217814414411, 33456398722421261387, 35762241731634955339, 36915163236241802315, 37491623988545225803, 41526849254669190219, 42103310006972613707, 50750221291523966027, 51326682043827389515]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(10, 11)]), (120, [(10, 11)]), (192, [(5, 6)]), (208, [(5, 6)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6)]), (464, [(5, 6)]), (576, [(5, 6)]), (584, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1280, [(7, 8)]), (1296, [(7, 8)])]
theorem walked : BandStep.check 11 21675088822699083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 21675088822699083) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 21675088822699083 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact DeltaLeaf7x0.sound H peak he
  · exact DeltaLeaf7x1.sound H peak he
  · exact DeltaLeaf7x2.sound H peak he
  · exact DeltaLeaf7x3.sound H peak he
  · exact DeltaLeaf7x4.sound H peak he
  · exact DeltaLeaf7x5.sound H peak he
  · exact DeltaLeaf7x6.sound H peak he
  · exact DeltaLeaf7x7.sound H peak he
  · exact DeltaLeaf7x8.sound H peak he
  · exact DeltaLeaf7x9.sound H peak he
  · exact DeltaLeaf7x10.sound H peak he
  · exact DeltaLeaf7x11.sound H peak he
  · exact DeltaLeaf7x12.sound H peak he
  · exact DeltaLeaf7x13.sound H peak he
  · exact DeltaLeaf7x14.sound H peak he
  · exact DeltaLeaf7x15.sound H peak he
  · exact DeltaLeaf7x16.sound H peak he
  · exact DeltaLeaf7x17.sound H peak he
  · exact DeltaLeaf7x18.sound H peak he
  · exact DeltaLeaf7x19.sound H peak he
  · exact DeltaLeaf7x20.sound H peak he
  · exact DeltaLeaf7x21.sound H peak he
  · exact DeltaLeaf7x22.sound H peak he
  · exact DeltaLeaf7x23.sound H peak he
  · exact DeltaLeaf7x24.sound H peak he
  · exact DeltaLeaf7x25.sound H peak he
  · exact DeltaLeaf7x26.sound H peak he
  · exact DeltaLeaf7x27.sound H peak he
  · exact DeltaLeaf7x28.sound H peak he
  · exact DeltaLeaf7x29.sound H peak he
  · exact DeltaLeaf7x30.sound H peak he
  · exact DeltaLeaf7x31.sound H peak he
  · exact DeltaLeaf7x32.sound H peak he
  · exact DeltaLeaf7x33.sound H peak he
  · exact DeltaLeaf7x34.sound H peak he
  · exact DeltaLeaf7x35.sound H peak he
  · exact DeltaLeaf7x36.sound H peak he
  · exact DeltaLeaf7x37.sound H peak he
  · exact DeltaLeaf7x38.sound H peak he
end DeltaRoot7
