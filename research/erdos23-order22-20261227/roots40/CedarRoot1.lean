import CedarBlock1x12
import CedarBlock1x14
import CedarBlock1x17
import CedarBlock1x19
import CedarBlock1x2
import CedarBlock1x22
import CedarBlock1x26
import CedarBlock1x29
import CedarBlock1x33
import CedarBlock1x36
import CedarBlock1x5
import CedarBlock1x8
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarRoot1
def keys : List Nat := [28288377460032587, 172403565535888459, 316518753611744331, 604749129763456075, 1181209882066879563, 1469440258218591307, 1757670634370303051, 2334131386673726539, 2910592138977150027, 3487052891280573515, 4063513643583997003, 9251660414314808395, 9395775602390664267, 9539890790466520139, 10404581918921655371, 10692812295073367115, 18475032451169584203, 18619147639245440075, 18763262827321295947, 19051493203473007691, 19627953955776431179, 19916184331928142923, 20204414708079854667, 20780875460383278155, 21357336212686701643, 21933796964990125131, 22510257717293548619, 27698404488024360011, 27842519676100215883, 27986634864176071755, 28851325992631206987, 29139556368782918731, 36921776524879135819, 37210006901030847563, 37498237277182559307, 39227619534092829771, 39804080286396253259]
def moves : PivotRows.Table := [(12, [(10, 11)]), (20, [(10, 11)]), (24, [(2, 3), (10, 11)]), (28, [(10, 11)]), (36, [(1, 2), (4, 5), (8, 10), (9, 11)]), (44, [(10, 11)]), (52, [(10, 11)]), (56, [(2, 3), (10, 11)]), (60, [(10, 11)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (268, [(10, 11)]), (292, [(1, 2), (4, 5), (8, 10), (9, 11)]), (300, [(10, 11)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (524, [(10, 11)]), (532, [(10, 11)]), (536, [(2, 3), (10, 11)]), (540, [(10, 11)]), (548, [(1, 2), (4, 5), (8, 10), (9, 11)]), (556, [(10, 11)]), (564, [(10, 11)]), (568, [(2, 3), (10, 11)]), (572, [(10, 11)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (780, [(10, 11)]), (804, [(1, 2), (4, 5), (8, 10), (9, 11)]), (812, [(10, 11)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (1048, [(2, 3), (10, 11)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)])]
theorem walked : BandStep.check 11 28288377460032587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 28288377460032587) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 28288377460032587 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact CedarLeaf1x0.sound H peak he
  · exact CedarLeaf1x1.sound H peak he
  · exact CedarLeaf1x2.sound H peak he
  · exact CedarLeaf1x3.sound H peak he
  · exact CedarLeaf1x4.sound H peak he
  · exact CedarLeaf1x5.sound H peak he
  · exact CedarLeaf1x6.sound H peak he
  · exact CedarLeaf1x7.sound H peak he
  · exact CedarLeaf1x8.sound H peak he
  · exact CedarLeaf1x9.sound H peak he
  · exact CedarLeaf1x10.sound H peak he
  · exact CedarLeaf1x11.sound H peak he
  · exact CedarLeaf1x12.sound H peak he
  · exact CedarLeaf1x13.sound H peak he
  · exact CedarLeaf1x14.sound H peak he
  · exact CedarLeaf1x15.sound H peak he
  · exact CedarLeaf1x16.sound H peak he
  · exact CedarLeaf1x17.sound H peak he
  · exact CedarLeaf1x18.sound H peak he
  · exact CedarLeaf1x19.sound H peak he
  · exact CedarLeaf1x20.sound H peak he
  · exact CedarLeaf1x21.sound H peak he
  · exact CedarLeaf1x22.sound H peak he
  · exact CedarLeaf1x23.sound H peak he
  · exact CedarLeaf1x24.sound H peak he
  · exact CedarLeaf1x25.sound H peak he
  · exact CedarLeaf1x26.sound H peak he
  · exact CedarLeaf1x27.sound H peak he
  · exact CedarLeaf1x28.sound H peak he
  · exact CedarLeaf1x29.sound H peak he
  · exact CedarLeaf1x30.sound H peak he
  · exact CedarLeaf1x31.sound H peak he
  · exact CedarLeaf1x32.sound H peak he
  · exact CedarLeaf1x33.sound H peak he
  · exact CedarLeaf1x34.sound H peak he
  · exact CedarLeaf1x35.sound H peak he
  · exact CedarLeaf1x36.sound H peak he
end CedarRoot1
