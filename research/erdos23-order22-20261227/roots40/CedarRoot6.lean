import CedarBlock6x12
import CedarBlock6x18
import CedarBlock6x22
import CedarBlock6x29
import CedarBlock6x3
import CedarBlock6x36
import CedarBlock6x40
import CedarBlock6x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarRoot6
def keys : List Nat := [14928623971009611, 303159000122721355, 591389376274433099, 1167850128577856587, 1456080504729568331, 1744310880881280075, 2320771633184703563, 2897232385488127051, 3473693137791550539, 4050153890094974027, 4626614642398397515, 4914845018550109259, 5203075394701821003, 5779536147005244491, 6355996899308667979, 6932457651612091467, 7508918403915514955, 8085379156218938443, 8661839908522361931, 9238300660825785419, 9526531036977497163, 10391222165432632395, 10679452541584344139, 11544143670039479371, 12697065174646326347, 13849986679253173323, 15002908183860020299, 18461672697680561227, 19614594202287408203, 20767515706894255179, 21920437211501102155, 27685044734535337035, 28837966239142184011, 29990887743749030987, 31143809248355877963, 36908416771390112843, 37484877523693536331, 39214259780603806795, 39790720532907230283, 55355160845099664459, 57661003854313358411]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (152, [(10, 11)]), (168, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 10), (9, 11), (10, 11)]), (184, [(10, 11)]), (392, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 11), (5, 9), (6, 8), (7, 10), (8, 10), (9, 11), (10, 11)]), (424, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 10), (9, 11), (10, 11)]), (448, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (480, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 14928623971009611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 14928623971009611) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 14928623971009611 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact CedarLeaf6x0.sound H peak he
  · exact CedarLeaf6x1.sound H peak he
  · exact CedarLeaf6x2.sound H peak he
  · exact CedarLeaf6x3.sound H peak he
  · exact CedarLeaf6x4.sound H peak he
  · exact CedarLeaf6x5.sound H peak he
  · exact CedarLeaf6x6.sound H peak he
  · exact CedarLeaf6x7.sound H peak he
  · exact CedarLeaf6x8.sound H peak he
  · exact CedarLeaf6x9.sound H peak he
  · exact CedarLeaf6x10.sound H peak he
  · exact CedarLeaf6x11.sound H peak he
  · exact CedarLeaf6x12.sound H peak he
  · exact CedarLeaf6x13.sound H peak he
  · exact CedarLeaf6x14.sound H peak he
  · exact CedarLeaf6x15.sound H peak he
  · exact CedarLeaf6x16.sound H peak he
  · exact CedarLeaf6x17.sound H peak he
  · exact CedarLeaf6x18.sound H peak he
  · exact CedarLeaf6x19.sound H peak he
  · exact CedarLeaf6x20.sound H peak he
  · exact CedarLeaf6x21.sound H peak he
  · exact CedarLeaf6x22.sound H peak he
  · exact CedarLeaf6x23.sound H peak he
  · exact CedarLeaf6x24.sound H peak he
  · exact CedarLeaf6x25.sound H peak he
  · exact CedarLeaf6x26.sound H peak he
  · exact CedarLeaf6x27.sound H peak he
  · exact CedarLeaf6x28.sound H peak he
  · exact CedarLeaf6x29.sound H peak he
  · exact CedarLeaf6x30.sound H peak he
  · exact CedarLeaf6x31.sound H peak he
  · exact CedarLeaf6x32.sound H peak he
  · exact CedarLeaf6x33.sound H peak he
  · exact CedarLeaf6x34.sound H peak he
  · exact CedarLeaf6x35.sound H peak he
  · exact CedarLeaf6x36.sound H peak he
  · exact CedarLeaf6x37.sound H peak he
  · exact CedarLeaf6x38.sound H peak he
  · exact CedarLeaf6x39.sound H peak he
  · exact CedarLeaf6x40.sound H peak he
end CedarRoot6
