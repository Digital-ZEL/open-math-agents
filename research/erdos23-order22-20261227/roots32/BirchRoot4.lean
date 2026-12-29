import BirchBlock4x11
import BirchBlock4x14
import BirchBlock4x16
import BirchBlock4x2
import BirchBlock4x20
import BirchBlock4x25
import BirchBlock4x27
import BirchBlock4x29
import BirchBlock4x5
import BirchBlock4x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchRoot4
def keys : List Nat := [5225708741919819, 293456084893631563, 869916837197055051, 1158147213348766795, 1446377589500478539, 2311068717955613771, 2599299094107325515, 3175759846410749003, 3463990222562460747, 3752220598714172491, 4616911727169307723, 5769833231776154699, 6922754736383001675, 8075676240989848651, 9516828121748407371, 10669749626355254347, 11822671130962101323, 12975592635568948299, 13840283764024083531, 14993205268630930507, 16146126773237777483, 17299048277844624459, 23063655800878859339, 24216577305485706315, 25369498810092553291, 26522420314699400267, 46410316269167510603, 47563237773774357579, 48716159278381204555, 49869080782988051531]
def moves : PivotRows.Table := [(4, [(1, 2), (7, 9), (8, 10)]), (12, [(10, 11)]), (16, [(3, 4), (7, 8), (9, 10)]), (20, [(3, 4), (7, 8), (9, 10)]), (28, [(10, 11)]), (36, [(1, 2), (7, 9), (8, 10)]), (44, [(10, 11)]), (48, [(3, 4), (7, 8), (9, 10)]), (52, [(10, 11)]), (56, [(2, 3), (6, 7), (10, 11)]), (60, [(10, 11)]), (80, [(3, 4), (7, 8), (9, 10)]), (112, [(3, 4), (7, 8), (9, 10)]), (120, [(2, 3), (6, 7), (10, 11)]), (132, [(1, 2), (7, 9), (8, 10)]), (144, [(3, 4), (7, 8), (9, 10)]), (148, [(3, 4), (7, 8), (9, 10)]), (164, [(1, 2), (7, 9), (8, 10)]), (176, [(3, 4), (7, 8), (9, 10)]), (180, [(10, 11)]), (208, [(3, 4), (7, 8), (9, 10)]), (240, [(3, 4), (7, 8), (9, 10)]), (256, [(3, 4), (7, 8), (9, 10)]), (260, [(3, 4), (7, 8), (9, 10)]), (268, [(10, 11)]), (288, [(3, 4), (7, 8), (9, 10)]), (292, [(3, 4), (7, 8), (9, 10)]), (300, [(10, 11)]), (320, [(3, 4), (7, 8), (9, 10)]), (352, [(3, 4), (7, 8), (9, 10)]), (388, [(1, 2), (7, 9), (8, 10)]), (420, [(1, 2), (7, 9), (8, 10)]), (512, [(1, 2), (7, 9), (8, 10)]), (528, [(3, 4), (7, 8), (9, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (560, [(3, 4), (7, 8), (9, 10)]), (576, [(1, 2), (7, 9), (8, 10)]), (592, [(3, 4), (7, 8), (9, 10)]), (608, [(1, 2), (7, 9), (8, 10)]), (624, [(3, 4), (7, 8), (9, 10)]), (656, [(3, 4), (7, 8), (9, 10)]), (688, [(3, 4), (7, 8), (9, 10)]), (720, [(3, 4), (7, 8), (9, 10)]), (752, [(3, 4), (7, 8), (9, 10)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1032, [(1, 2), (7, 9), (8, 10)]), (1056, [(3, 4), (7, 8), (9, 10)]), (1064, [(1, 2), (7, 9), (8, 10)]), (1088, [(3, 4), (7, 8), (9, 10)]), (1096, [(1, 2), (7, 9), (8, 10)]), (1120, [(3, 4), (7, 8), (9, 10)]), (1128, [(1, 2), (7, 9), (8, 10)]), (1280, [(3, 4), (7, 8), (9, 10)]), (1312, [(3, 4), (7, 8), (9, 10)]), (1344, [(3, 4), (7, 8), (9, 10)]), (1376, [(3, 4), (7, 8), (9, 10)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)])]
theorem walked : BandStep.check 11 5225708741919819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 5225708741919819) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 5225708741919819 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BirchLeaf4x0.sound H peak he
  · exact BirchLeaf4x1.sound H peak he
  · exact BirchLeaf4x2.sound H peak he
  · exact BirchLeaf4x3.sound H peak he
  · exact BirchLeaf4x4.sound H peak he
  · exact BirchLeaf4x5.sound H peak he
  · exact BirchLeaf4x6.sound H peak he
  · exact BirchLeaf4x7.sound H peak he
  · exact BirchLeaf4x8.sound H peak he
  · exact BirchLeaf4x9.sound H peak he
  · exact BirchLeaf4x10.sound H peak he
  · exact BirchLeaf4x11.sound H peak he
  · exact BirchLeaf4x12.sound H peak he
  · exact BirchLeaf4x13.sound H peak he
  · exact BirchLeaf4x14.sound H peak he
  · exact BirchLeaf4x15.sound H peak he
  · exact BirchLeaf4x16.sound H peak he
  · exact BirchLeaf4x17.sound H peak he
  · exact BirchLeaf4x18.sound H peak he
  · exact BirchLeaf4x19.sound H peak he
  · exact BirchLeaf4x20.sound H peak he
  · exact BirchLeaf4x21.sound H peak he
  · exact BirchLeaf4x22.sound H peak he
  · exact BirchLeaf4x23.sound H peak he
  · exact BirchLeaf4x24.sound H peak he
  · exact BirchLeaf4x25.sound H peak he
  · exact BirchLeaf4x26.sound H peak he
  · exact BirchLeaf4x27.sound H peak he
  · exact BirchLeaf4x28.sound H peak he
  · exact BirchLeaf4x29.sound H peak he
end BirchRoot4
