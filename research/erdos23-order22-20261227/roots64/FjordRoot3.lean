import FjordBlock3x10
import FjordBlock3x12
import FjordBlock3x14
import FjordBlock3x17
import FjordBlock3x2
import FjordBlock3x20
import FjordBlock3x24
import FjordBlock3x27
import FjordBlock3x30
import FjordBlock3x33
import FjordBlock3x36
import FjordBlock3x39
import FjordBlock3x4
import FjordBlock3x43
import FjordBlock3x48
import FjordBlock3x55
import FjordBlock3x58
import FjordBlock3x6
import FjordBlock3x8
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordRoot3
def keys : List Nat := [1971840452953163, 290202216604664907, 578432592756376651, 866662968908088395, 1154893345059800139, 1443123721211511883, 1731354097363223627, 2019584473514935371, 2307814849666647115, 2596045225818358859, 2884275601970070603, 3172505978121782347, 3460736354273494091, 3748966730425205835, 4037197106576917579, 4613657858880341067, 5190118611183764555, 5766579363487188043, 6343040115790611531, 6919500868094035019, 7495961620397458507, 8072422372700881995, 8648883125004305483, 13837029895735116875, 14413490648038540363, 14989951400341963851, 15566412152645387339, 16142872904948810827, 16719333657252234315, 17295794409555657803, 17872255161859081291, 18448715914162504779, 18736946290314216523, 19601637418769351755, 19889867794921063499, 20754558923376198731, 21042789299527910475, 21907480427983045707, 22195710804134757451, 23060401932589892683, 24213323437196739659, 25366244941803586635, 26519166446410433611, 32283773969444668491, 33436695474051515467, 34589616978658362443, 35742538483265209419, 36895459987872056395, 39201302997085750347, 41507146006299444299, 43812989015513138251, 50730518043154220107, 53036361052367914059, 55342204061581608011, 57648047070795301963, 59953890080008995915, 62259733089222689867, 69177262116863771723, 71483105126077465675]
def moves : PivotRows.Table := [(120, [(10, 11)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : BandStep.check 11 1971840452953163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 1971840452953163) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 1971840452953163 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact FjordLeaf3x0.sound H peak he
  · exact FjordLeaf3x1.sound H peak he
  · exact FjordLeaf3x2.sound H peak he
  · exact FjordLeaf3x3.sound H peak he
  · exact FjordLeaf3x4.sound H peak he
  · exact FjordLeaf3x5.sound H peak he
  · exact FjordLeaf3x6.sound H peak he
  · exact FjordLeaf3x7.sound H peak he
  · exact FjordLeaf3x8.sound H peak he
  · exact FjordLeaf3x9.sound H peak he
  · exact FjordLeaf3x10.sound H peak he
  · exact FjordLeaf3x11.sound H peak he
  · exact FjordLeaf3x12.sound H peak he
  · exact FjordLeaf3x13.sound H peak he
  · exact FjordLeaf3x14.sound H peak he
  · exact FjordLeaf3x15.sound H peak he
  · exact FjordLeaf3x16.sound H peak he
  · exact FjordLeaf3x17.sound H peak he
  · exact FjordLeaf3x18.sound H peak he
  · exact FjordLeaf3x19.sound H peak he
  · exact FjordLeaf3x20.sound H peak he
  · exact FjordLeaf3x21.sound H peak he
  · exact FjordLeaf3x22.sound H peak he
  · exact FjordLeaf3x23.sound H peak he
  · exact FjordLeaf3x24.sound H peak he
  · exact FjordLeaf3x25.sound H peak he
  · exact FjordLeaf3x26.sound H peak he
  · exact FjordLeaf3x27.sound H peak he
  · exact FjordLeaf3x28.sound H peak he
  · exact FjordLeaf3x29.sound H peak he
  · exact FjordLeaf3x30.sound H peak he
  · exact FjordLeaf3x31.sound H peak he
  · exact FjordLeaf3x32.sound H peak he
  · exact FjordLeaf3x33.sound H peak he
  · exact FjordLeaf3x34.sound H peak he
  · exact FjordLeaf3x35.sound H peak he
  · exact FjordLeaf3x36.sound H peak he
  · exact FjordLeaf3x37.sound H peak he
  · exact FjordLeaf3x38.sound H peak he
  · exact FjordLeaf3x39.sound H peak he
  · exact FjordLeaf3x40.sound H peak he
  · exact FjordLeaf3x41.sound H peak he
  · exact FjordLeaf3x42.sound H peak he
  · exact FjordLeaf3x43.sound H peak he
  · exact FjordLeaf3x44.sound H peak he
  · exact FjordLeaf3x45.sound H peak he
  · exact FjordLeaf3x46.sound H peak he
  · exact FjordLeaf3x47.sound H peak he
  · exact FjordLeaf3x48.sound H peak he
  · exact FjordLeaf3x49.sound H peak he
  · exact FjordLeaf3x50.sound H peak he
  · exact FjordLeaf3x51.sound H peak he
  · exact FjordLeaf3x52.sound H peak he
  · exact FjordLeaf3x53.sound H peak he
  · exact FjordLeaf3x54.sound H peak he
  · exact FjordLeaf3x55.sound H peak he
  · exact FjordLeaf3x56.sound H peak he
  · exact FjordLeaf3x57.sound H peak he
  · exact FjordLeaf3x58.sound H peak he
end FjordRoot3
