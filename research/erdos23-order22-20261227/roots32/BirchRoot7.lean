import BirchBlock7x12
import BirchBlock7x17
import BirchBlock7x23
import BirchBlock7x28
import BirchBlock7x3
import BirchBlock7x35
import BirchBlock7x37
import BirchBlock7x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchRoot7
def keys : List Nat := [23944342326936651, 312174718478648395, 600405094630360139, 1176865846933783627, 1465096223085495371, 1753326599237207115, 2329787351540630603, 2906248103844054091, 3482708856147477579, 4059169608450901067, 4635630360754324555, 4923860736906036299, 5788551865361171531, 6076782241512883275, 9247316379181712459, 9823777131485135947, 10400237883788559435, 10976698636091982923, 11553159388395406411, 12129620140698829899, 12706080893002253387, 13282541645305676875, 13859002397609100363, 15011923902215947339, 18470688416036488267, 18758918792188200011, 19623609920643335243, 19911840296795046987, 20776531425250182219, 21929452929857029195, 36917432489746039883, 37493893242049463371, 39223275498959733835, 39799736251263157323, 46140804526600815691, 46717265278904239179, 48446647535814509643, 49023108288117933131]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (192, [(0, 7), (1, 2), (3, 4), (4, 11), (5, 10), (6, 7), (8, 9), (9, 11)]), (224, [(0, 7), (1, 2), (3, 4), (4, 11), (5, 10), (6, 7), (8, 9), (9, 11)]), (448, [(0, 7), (3, 11), (5, 10), (10, 11)]), (480, [(0, 7), (3, 11), (5, 10), (10, 11)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 11), (6, 7), (7, 9), (8, 10), (9, 11), (10, 11)]), (648, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 11), (6, 7), (7, 9), (8, 10), (9, 11), (10, 11)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 11), (6, 7), (7, 9), (8, 10), (9, 11), (10, 11)]), (680, [(0, 3), (1, 10), (2, 11), (4, 8), (5, 6), (7, 9), (8, 9), (9, 10), (10, 11)]), (704, [(0, 7), (1, 2), (3, 4), (4, 11), (5, 10), (6, 7), (8, 9), (9, 11)]), (736, [(0, 7), (1, 2), (3, 4), (4, 11), (5, 10), (6, 7), (8, 9), (9, 11)])]
theorem walked : BandStep.check 11 23944342326936651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 23944342326936651) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 23944342326936651 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BirchLeaf7x0.sound H peak he
  · exact BirchLeaf7x1.sound H peak he
  · exact BirchLeaf7x2.sound H peak he
  · exact BirchLeaf7x3.sound H peak he
  · exact BirchLeaf7x4.sound H peak he
  · exact BirchLeaf7x5.sound H peak he
  · exact BirchLeaf7x6.sound H peak he
  · exact BirchLeaf7x7.sound H peak he
  · exact BirchLeaf7x8.sound H peak he
  · exact BirchLeaf7x9.sound H peak he
  · exact BirchLeaf7x10.sound H peak he
  · exact BirchLeaf7x11.sound H peak he
  · exact BirchLeaf7x12.sound H peak he
  · exact BirchLeaf7x13.sound H peak he
  · exact BirchLeaf7x14.sound H peak he
  · exact BirchLeaf7x15.sound H peak he
  · exact BirchLeaf7x16.sound H peak he
  · exact BirchLeaf7x17.sound H peak he
  · exact BirchLeaf7x18.sound H peak he
  · exact BirchLeaf7x19.sound H peak he
  · exact BirchLeaf7x20.sound H peak he
  · exact BirchLeaf7x21.sound H peak he
  · exact BirchLeaf7x22.sound H peak he
  · exact BirchLeaf7x23.sound H peak he
  · exact BirchLeaf7x24.sound H peak he
  · exact BirchLeaf7x25.sound H peak he
  · exact BirchLeaf7x26.sound H peak he
  · exact BirchLeaf7x27.sound H peak he
  · exact BirchLeaf7x28.sound H peak he
  · exact BirchLeaf7x29.sound H peak he
  · exact BirchLeaf7x30.sound H peak he
  · exact BirchLeaf7x31.sound H peak he
  · exact BirchLeaf7x32.sound H peak he
  · exact BirchLeaf7x33.sound H peak he
  · exact BirchLeaf7x34.sound H peak he
  · exact BirchLeaf7x35.sound H peak he
  · exact BirchLeaf7x36.sound H peak he
  · exact BirchLeaf7x37.sound H peak he
end BirchRoot7
