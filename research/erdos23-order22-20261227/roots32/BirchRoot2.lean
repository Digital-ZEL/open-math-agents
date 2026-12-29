import BirchBlock2x10
import BirchBlock2x14
import BirchBlock2x18
import BirchBlock2x2
import BirchBlock2x21
import BirchBlock2x25
import BirchBlock2x31
import BirchBlock2x37
import BirchBlock2x6
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchRoot2
def keys : List Nat := [5360670564877387, 293591046716589131, 581821422868300875, 1158282175171724363, 1734742927475147851, 2311203679778571339, 2887664432081994827, 3464125184385418315, 4040585936688841803, 4617046688992265291, 5193507441295688779, 5769968193599112267, 6346428945902535755, 6922889698205959243, 7499350450509382731, 8075811202812806219, 8652271955116229707, 9228732707419653195, 9516963083571364939, 9805193459723076683, 10381654212026500171, 10958114964329923659, 11534575716633347147, 12111036468936770635, 12687497221240194123, 13263957973543617611, 13840418725847041099, 14416879478150464587, 14993340230453888075, 15569800982757311563, 36898848817983980619, 38051770322590827595, 39204691827197674571, 40357613331804521547, 46122220854838756427, 47275142359445603403, 48428063864052450379, 49580985368659297355]
def moves : PivotRows.Table := [(24, [(1, 3), (2, 4), (3, 5), (4, 5), (6, 9), (7, 10), (8, 11)]), (40, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 11), (8, 10), (10, 11)]), (56, [(10, 11)]), (136, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (8, 9), (9, 10), (10, 11)]), (152, [(1, 3), (2, 4), (3, 5), (4, 5), (6, 9), (7, 10), (8, 11)]), (168, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 11), (8, 10), (10, 11)]), (184, [(10, 11)]), (280, [(1, 3), (2, 4), (3, 5), (4, 5), (6, 9), (7, 10), (8, 11)]), (296, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 11), (8, 10), (10, 11)]), (312, [(10, 11)]), (392, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (8, 9), (9, 10), (10, 11)]), (408, [(10, 11)]), (424, [(4, 5), (10, 11)]), (440, [(10, 11)]), (448, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (464, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (480, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (496, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 11), (6, 9), (7, 10), (8, 11), (9, 10)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 11), (6, 9), (7, 10), (8, 11), (9, 10)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 11), (6, 9), (7, 10), (8, 11), (9, 10)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 11), (6, 9), (7, 10), (8, 11), (9, 10)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 11), (6, 9), (7, 10), (8, 11), (9, 10)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 11), (6, 9), (7, 10), (8, 11), (9, 10)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 11), (6, 9), (7, 10), (8, 11), (9, 10)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 11), (6, 9), (7, 10), (8, 11), (9, 10)])]
theorem walked : BandStep.check 11 5360670564877387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 5360670564877387) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 5360670564877387 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BirchLeaf2x0.sound H peak he
  · exact BirchLeaf2x1.sound H peak he
  · exact BirchLeaf2x2.sound H peak he
  · exact BirchLeaf2x3.sound H peak he
  · exact BirchLeaf2x4.sound H peak he
  · exact BirchLeaf2x5.sound H peak he
  · exact BirchLeaf2x6.sound H peak he
  · exact BirchLeaf2x7.sound H peak he
  · exact BirchLeaf2x8.sound H peak he
  · exact BirchLeaf2x9.sound H peak he
  · exact BirchLeaf2x10.sound H peak he
  · exact BirchLeaf2x11.sound H peak he
  · exact BirchLeaf2x12.sound H peak he
  · exact BirchLeaf2x13.sound H peak he
  · exact BirchLeaf2x14.sound H peak he
  · exact BirchLeaf2x15.sound H peak he
  · exact BirchLeaf2x16.sound H peak he
  · exact BirchLeaf2x17.sound H peak he
  · exact BirchLeaf2x18.sound H peak he
  · exact BirchLeaf2x19.sound H peak he
  · exact BirchLeaf2x20.sound H peak he
  · exact BirchLeaf2x21.sound H peak he
  · exact BirchLeaf2x22.sound H peak he
  · exact BirchLeaf2x23.sound H peak he
  · exact BirchLeaf2x24.sound H peak he
  · exact BirchLeaf2x25.sound H peak he
  · exact BirchLeaf2x26.sound H peak he
  · exact BirchLeaf2x27.sound H peak he
  · exact BirchLeaf2x28.sound H peak he
  · exact BirchLeaf2x29.sound H peak he
  · exact BirchLeaf2x30.sound H peak he
  · exact BirchLeaf2x31.sound H peak he
  · exact BirchLeaf2x32.sound H peak he
  · exact BirchLeaf2x33.sound H peak he
  · exact BirchLeaf2x34.sound H peak he
  · exact BirchLeaf2x35.sound H peak he
  · exact BirchLeaf2x36.sound H peak he
  · exact BirchLeaf2x37.sound H peak he
end BirchRoot2
