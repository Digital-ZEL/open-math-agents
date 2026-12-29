import DeltaBlock5x11
import DeltaBlock5x14
import DeltaBlock5x17
import DeltaBlock5x2
import DeltaBlock5x21
import DeltaBlock5x24
import DeltaBlock5x28
import DeltaBlock5x34
import DeltaBlock5x40
import DeltaBlock5x47
import DeltaBlock5x5
import DeltaBlock5x8
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaRoot5
def keys : List Nat := [872464100295755, 289102840252007499, 577333216403719243, 1153793968707142731, 1442024344858854475, 1730254721010566219, 2306715473313989707, 2883176225617413195, 3459636977920836683, 4036097730224260171, 4612558482527683659, 4900788858679395403, 5189019234831107147, 5765479987134530635, 6053710363286242379, 6341940739437954123, 6918401491741377611, 7494862244044801099, 8071322996348224587, 8647783748651648075, 13835930519382459467, 14124160895534171211, 14412391271685882955, 14988852023989306443, 15277082400141018187, 15565312776292729931, 16141773528596153419, 16718234280899576907, 17294695033203000395, 18447616537809847371, 19600538042416694347, 20753459547023541323, 21906381051630388299, 36894360611519398987, 38047282116126245963, 39200203620733092939, 40353125125339939915, 41506046629946786891, 42658968134553633867, 43811889639160480843, 44964811143767327819, 50729418666801562699, 51882340171408409675, 53035261676015256651, 55341104685228950603, 56494026189835797579, 57646947694442644555, 58799869199049491531]
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 10), (8, 9), (9, 11)]), (56, [(10, 11)]), (152, [(10, 11)]), (184, [(10, 11)]), (256, [(7, 8)]), (264, [(7, 8)]), (272, [(7, 8)]), (280, [(10, 11)]), (288, [(7, 8)]), (296, [(7, 8)]), (304, [(7, 8)]), (312, [(10, 11)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (408, [(10, 11)]), (440, [(10, 11)]), (496, [(0, 11), (1, 6), (2, 7), (3, 8), (8, 11), (9, 11), (10, 11)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1504, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 5), (5, 10), (8, 11), (9, 11)])]
theorem walked : BandStep.check 11 872464100295755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 872464100295755) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 872464100295755 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact DeltaLeaf5x0.sound H peak he
  · exact DeltaLeaf5x1.sound H peak he
  · exact DeltaLeaf5x2.sound H peak he
  · exact DeltaLeaf5x3.sound H peak he
  · exact DeltaLeaf5x4.sound H peak he
  · exact DeltaLeaf5x5.sound H peak he
  · exact DeltaLeaf5x6.sound H peak he
  · exact DeltaLeaf5x7.sound H peak he
  · exact DeltaLeaf5x8.sound H peak he
  · exact DeltaLeaf5x9.sound H peak he
  · exact DeltaLeaf5x10.sound H peak he
  · exact DeltaLeaf5x11.sound H peak he
  · exact DeltaLeaf5x12.sound H peak he
  · exact DeltaLeaf5x13.sound H peak he
  · exact DeltaLeaf5x14.sound H peak he
  · exact DeltaLeaf5x15.sound H peak he
  · exact DeltaLeaf5x16.sound H peak he
  · exact DeltaLeaf5x17.sound H peak he
  · exact DeltaLeaf5x18.sound H peak he
  · exact DeltaLeaf5x19.sound H peak he
  · exact DeltaLeaf5x20.sound H peak he
  · exact DeltaLeaf5x21.sound H peak he
  · exact DeltaLeaf5x22.sound H peak he
  · exact DeltaLeaf5x23.sound H peak he
  · exact DeltaLeaf5x24.sound H peak he
  · exact DeltaLeaf5x25.sound H peak he
  · exact DeltaLeaf5x26.sound H peak he
  · exact DeltaLeaf5x27.sound H peak he
  · exact DeltaLeaf5x28.sound H peak he
  · exact DeltaLeaf5x29.sound H peak he
  · exact DeltaLeaf5x30.sound H peak he
  · exact DeltaLeaf5x31.sound H peak he
  · exact DeltaLeaf5x32.sound H peak he
  · exact DeltaLeaf5x33.sound H peak he
  · exact DeltaLeaf5x34.sound H peak he
  · exact DeltaLeaf5x35.sound H peak he
  · exact DeltaLeaf5x36.sound H peak he
  · exact DeltaLeaf5x37.sound H peak he
  · exact DeltaLeaf5x38.sound H peak he
  · exact DeltaLeaf5x39.sound H peak he
  · exact DeltaLeaf5x40.sound H peak he
  · exact DeltaLeaf5x41.sound H peak he
  · exact DeltaLeaf5x42.sound H peak he
  · exact DeltaLeaf5x43.sound H peak he
  · exact DeltaLeaf5x44.sound H peak he
  · exact DeltaLeaf5x45.sound H peak he
  · exact DeltaLeaf5x46.sound H peak he
  · exact DeltaLeaf5x47.sound H peak he
end DeltaRoot5
