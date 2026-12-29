import AtlasLeaf0x0
import AtlasLeaf0x1
import AtlasLeaf0x2
import AtlasLeaf0x3
import AtlasLeaf0x4
import AtlasLeaf0x5
import AtlasLeaf0x6
import AtlasLeaf0x7
import AtlasLeaf0x8
import AtlasLeaf0x9
import AtlasLeaf0x10
import AtlasLeaf0x11
import AtlasLeaf0x12
import AtlasLeaf0x13
import AtlasLeaf0x14
import AtlasLeaf0x15
import AtlasLeaf0x16
import AtlasLeaf0x17
import AtlasLeaf0x18
import AtlasLeaf0x19
import AtlasLeaf0x20
import AtlasLeaf0x21
import AtlasLeaf0x22
import AtlasLeaf0x23
import AtlasLeaf0x24
import AtlasLeaf0x25
import AtlasLeaf0x26
import AtlasLeaf0x27
import AtlasLeaf0x28
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasRoot0
def moves : PivotRows.Table := [(832, [(0, 3), (1, 8), (2, 9), (4, 6), (5, 10), (6, 10), (7, 11), (8, 10), (9, 10)]), (1792, [(0, 3), (1, 8), (2, 9), (4, 10), (5, 6), (7, 11), (8, 10), (9, 10)]), (1856, [(0, 3), (1, 6), (2, 8), (3, 9), (4, 9), (5, 10), (6, 11), (7, 11)])]
theorem walked : BandStep.check 11 4796634555155531 [4796634555155531, 581257386858579019, 1157718139162002507, 1734178891465425995, 2310639643768849483, 2887100396072272971, 3463561148375696459, 4040021900679119947, 9228168671409931339, 11534011680623625291, 18451540708264707147, 19028001460568130635, 20757383717478401099, 21333844469781824587, 27674912745119482955, 36898284781974258763, 37474745534277682251, 38051206286581105739, 38627667038884529227, 39204127791187952715, 39780588543491376203, 40357049295794799691, 40933510048098223179, 46121656818829034571, 48427499828042728523, 55345028855683810379, 55921489607987233867, 57650871864897504331, 58227332617200927819] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 4796634555155531) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 4796634555155531 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact AtlasLeaf0x0.sound H peak he
  · exact AtlasLeaf0x1.sound H peak he
  · exact AtlasLeaf0x2.sound H peak he
  · exact AtlasLeaf0x3.sound H peak he
  · exact AtlasLeaf0x4.sound H peak he
  · exact AtlasLeaf0x5.sound H peak he
  · exact AtlasLeaf0x6.sound H peak he
  · exact AtlasLeaf0x7.sound H peak he
  · exact AtlasLeaf0x8.sound H peak he
  · exact AtlasLeaf0x9.sound H peak he
  · exact AtlasLeaf0x10.sound H peak he
  · exact AtlasLeaf0x11.sound H peak he
  · exact AtlasLeaf0x12.sound H peak he
  · exact AtlasLeaf0x13.sound H peak he
  · exact AtlasLeaf0x14.sound H peak he
  · exact AtlasLeaf0x15.sound H peak he
  · exact AtlasLeaf0x16.sound H peak he
  · exact AtlasLeaf0x17.sound H peak he
  · exact AtlasLeaf0x18.sound H peak he
  · exact AtlasLeaf0x19.sound H peak he
  · exact AtlasLeaf0x20.sound H peak he
  · exact AtlasLeaf0x21.sound H peak he
  · exact AtlasLeaf0x22.sound H peak he
  · exact AtlasLeaf0x23.sound H peak he
  · exact AtlasLeaf0x24.sound H peak he
  · exact AtlasLeaf0x25.sound H peak he
  · exact AtlasLeaf0x26.sound H peak he
  · exact AtlasLeaf0x27.sound H peak he
  · exact AtlasLeaf0x28.sound H peak he
end AtlasRoot0
