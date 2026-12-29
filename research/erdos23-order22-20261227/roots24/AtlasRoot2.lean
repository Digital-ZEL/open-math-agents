import AtlasLeaf2x0
import AtlasLeaf2x1
import AtlasLeaf2x2
import AtlasLeaf2x3
import AtlasLeaf2x4
import AtlasLeaf2x5
import AtlasLeaf2x6
import AtlasLeaf2x7
import AtlasLeaf2x8
import AtlasLeaf2x9
import AtlasLeaf2x10
import AtlasLeaf2x11
import AtlasLeaf2x12
import AtlasLeaf2x13
import AtlasLeaf2x14
import AtlasLeaf2x15
import AtlasLeaf2x16
import AtlasLeaf2x17
import AtlasLeaf2x18
import AtlasLeaf2x19
import AtlasLeaf2x20
import AtlasLeaf2x21
import AtlasLeaf2x22
import AtlasLeaf2x23
import AtlasLeaf2x24
import AtlasLeaf2x25
import AtlasLeaf2x26
import AtlasLeaf2x27
import AtlasLeaf2x28
import AtlasLeaf2x29
import AtlasLeaf2x30
import AtlasLeaf2x31
import AtlasLeaf2x32
import AtlasLeaf2x33
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasRoot2
def moves : PivotRows.Table := [(24, [(1, 3), (2, 4), (3, 5), (4, 5), (6, 9), (7, 10), (8, 11)]), (40, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 11), (8, 10), (10, 11)]), (56, [(10, 11)]), (152, [(10, 11)]), (168, [(4, 5), (10, 11)]), (176, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 8), (6, 9), (7, 11), (8, 11), (9, 11), (10, 11)]), (184, [(10, 11)]), (240, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 8), (6, 9), (7, 11), (8, 11), (9, 11), (10, 11)]), (256, [(7, 8)]), (264, [(7, 8)]), (272, [(7, 8)]), (280, [(10, 11)]), (288, [(7, 8)]), (296, [(7, 8)]), (304, [(7, 8)]), (312, [(10, 11)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (408, [(10, 11)]), (424, [(4, 5), (10, 11)]), (432, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 8), (6, 9), (7, 11), (8, 11), (9, 11), (10, 11)]), (440, [(10, 11)]), (496, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 8), (6, 9), (7, 11), (8, 11), (9, 11), (10, 11)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1504, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 5), (5, 10), (8, 11), (9, 11)])]
theorem walked : BandStep.check 11 874663123551307 [874663123551307, 289105039275263051, 577335415426974795, 1153796167730398283, 1730256920033821771, 2306717672337245259, 2883178424640668747, 3459639176944092235, 4036099929247515723, 4612560681550939211, 4900791057702650955, 5189021433854362699, 5765482186157786187, 6918403690764633163, 7494864443068056651, 8071325195371480139, 13835932718405715019, 14124163094557426763, 14412393470709138507, 14988854223012561995, 16141775727619408971, 16718236479922832459, 17294697232226255947, 36894362810542654539, 38047284315149501515, 39200205819756348491, 40353127324363195467, 41506048828970042443, 42658970333576889419, 43811891838183736395, 44964813342790583371, 50729420865824818251, 51882342370431665227, 53035263875038512203] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 874663123551307) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 874663123551307 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact AtlasLeaf2x0.sound H peak he
  · exact AtlasLeaf2x1.sound H peak he
  · exact AtlasLeaf2x2.sound H peak he
  · exact AtlasLeaf2x3.sound H peak he
  · exact AtlasLeaf2x4.sound H peak he
  · exact AtlasLeaf2x5.sound H peak he
  · exact AtlasLeaf2x6.sound H peak he
  · exact AtlasLeaf2x7.sound H peak he
  · exact AtlasLeaf2x8.sound H peak he
  · exact AtlasLeaf2x9.sound H peak he
  · exact AtlasLeaf2x10.sound H peak he
  · exact AtlasLeaf2x11.sound H peak he
  · exact AtlasLeaf2x12.sound H peak he
  · exact AtlasLeaf2x13.sound H peak he
  · exact AtlasLeaf2x14.sound H peak he
  · exact AtlasLeaf2x15.sound H peak he
  · exact AtlasLeaf2x16.sound H peak he
  · exact AtlasLeaf2x17.sound H peak he
  · exact AtlasLeaf2x18.sound H peak he
  · exact AtlasLeaf2x19.sound H peak he
  · exact AtlasLeaf2x20.sound H peak he
  · exact AtlasLeaf2x21.sound H peak he
  · exact AtlasLeaf2x22.sound H peak he
  · exact AtlasLeaf2x23.sound H peak he
  · exact AtlasLeaf2x24.sound H peak he
  · exact AtlasLeaf2x25.sound H peak he
  · exact AtlasLeaf2x26.sound H peak he
  · exact AtlasLeaf2x27.sound H peak he
  · exact AtlasLeaf2x28.sound H peak he
  · exact AtlasLeaf2x29.sound H peak he
  · exact AtlasLeaf2x30.sound H peak he
  · exact AtlasLeaf2x31.sound H peak he
  · exact AtlasLeaf2x32.sound H peak he
  · exact AtlasLeaf2x33.sound H peak he
end AtlasRoot2
