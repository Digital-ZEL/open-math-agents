import CedarBlock4x12
import CedarBlock4x16
import CedarBlock4x2
import CedarBlock4x21
import CedarBlock4x27
import CedarBlock4x32
import CedarBlock4x36
import CedarBlock4x5
import CedarBlock4x8
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarRoot4
def keys : List Nat := [865867064083531, 289096243215795275, 1153787371670930507, 1442017747822642251, 2306708876277777483, 3459630380884624459, 4900782261643183179, 6053703766250030155, 6918394894705165387, 8071316399312012363, 9224237903918859339, 9512468280070571083, 10377159408525706315, 10665389784677418059, 11530080913132553291, 12683002417739400267, 14124154298497958987, 15277075803104805963, 16141766931559941195, 17294688436166788171, 18447609940773635147, 20753452949987329099, 25365138968414717003, 36894354014483186763, 38047275519090033739, 39200197023696880715, 40353118528303727691, 43811883042124268619, 44964804546731115595, 46117726051337962571, 47270647555944809547, 48423569060551656523, 49576490565158503499, 53035255078979044427, 55341098088192738379, 57646941097406432331, 62258627115833820235]
def moves : PivotRows.Table := [(16, [(3, 4), (6, 7)]), (24, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (7, 10), (8, 9), (9, 11)]), (48, [(3, 4), (6, 7)]), (56, [(10, 11)]), (80, [(3, 4), (6, 7)]), (112, [(3, 4), (6, 7)]), (128, [(3, 4), (6, 7)]), (160, [(3, 4), (6, 7)]), (272, [(3, 4), (6, 7)]), (280, [(10, 11)]), (304, [(3, 4), (6, 7)]), (312, [(10, 11)]), (336, [(3, 4), (6, 7)]), (368, [(3, 4), (6, 7)]), (384, [(3, 4), (6, 7)]), (416, [(3, 4), (6, 7)]), (640, [(3, 4), (6, 7)]), (1152, [(3, 4), (6, 7)]), (1184, [(3, 4), (6, 7)]), (1408, [(3, 4), (6, 7)]), (1440, [(3, 4), (6, 7)]), (1504, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 5), (5, 10), (8, 11), (9, 11)]), (1664, [(3, 4), (6, 7)])]
theorem walked : BandStep.check 11 865867064083531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 865867064083531) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 865867064083531 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact CedarLeaf4x0.sound H peak he
  · exact CedarLeaf4x1.sound H peak he
  · exact CedarLeaf4x2.sound H peak he
  · exact CedarLeaf4x3.sound H peak he
  · exact CedarLeaf4x4.sound H peak he
  · exact CedarLeaf4x5.sound H peak he
  · exact CedarLeaf4x6.sound H peak he
  · exact CedarLeaf4x7.sound H peak he
  · exact CedarLeaf4x8.sound H peak he
  · exact CedarLeaf4x9.sound H peak he
  · exact CedarLeaf4x10.sound H peak he
  · exact CedarLeaf4x11.sound H peak he
  · exact CedarLeaf4x12.sound H peak he
  · exact CedarLeaf4x13.sound H peak he
  · exact CedarLeaf4x14.sound H peak he
  · exact CedarLeaf4x15.sound H peak he
  · exact CedarLeaf4x16.sound H peak he
  · exact CedarLeaf4x17.sound H peak he
  · exact CedarLeaf4x18.sound H peak he
  · exact CedarLeaf4x19.sound H peak he
  · exact CedarLeaf4x20.sound H peak he
  · exact CedarLeaf4x21.sound H peak he
  · exact CedarLeaf4x22.sound H peak he
  · exact CedarLeaf4x23.sound H peak he
  · exact CedarLeaf4x24.sound H peak he
  · exact CedarLeaf4x25.sound H peak he
  · exact CedarLeaf4x26.sound H peak he
  · exact CedarLeaf4x27.sound H peak he
  · exact CedarLeaf4x28.sound H peak he
  · exact CedarLeaf4x29.sound H peak he
  · exact CedarLeaf4x30.sound H peak he
  · exact CedarLeaf4x31.sound H peak he
  · exact CedarLeaf4x32.sound H peak he
  · exact CedarLeaf4x33.sound H peak he
  · exact CedarLeaf4x34.sound H peak he
  · exact CedarLeaf4x35.sound H peak he
  · exact CedarLeaf4x36.sound H peak he
end CedarRoot4
