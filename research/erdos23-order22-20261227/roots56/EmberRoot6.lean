import EmberBlock6x13
import EmberBlock6x18
import EmberBlock6x2
import EmberBlock6x23
import EmberBlock6x26
import EmberBlock6x29
import EmberBlock6x34
import EmberBlock6x38
import EmberBlock6x43
import EmberBlock6x49
import EmberBlock6x5
import EmberBlock6x51
import EmberBlock6x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberRoot6
def keys : List Nat := [23925519632761931, 312155895784473675, 600386271936185419, 1176847024239608907, 1465077400391320651, 1753307776543032395, 2329768528846455883, 2906229281149879371, 3482690033453302859, 4059150785756726347, 4635611538060149835, 4923841914211861579, 5788533042666996811, 6076763418818708555, 6941454547273843787, 8094376051880690763, 9247297556487537739, 9535527932639249483, 9823758308790961227, 11553140565701231691, 12129601318004655179, 13858983574914925643, 14147213951066637387, 18470669593342313547, 18758899969494025291, 19047130345645737035, 19623591097949160523, 19911821474100872267, 20200051850252584011, 20776512602556007499, 21352973354859430987, 21929434107162854475, 22505894859466277963, 23082355611769701451, 23370585987921413195, 24235277116376548427, 24523507492528260171, 27694041630197089355, 27982272006348801099, 28270502382500512843, 29999884639410783307, 30576345391714206795, 32305727648624477259, 32593958024776189003, 36917413667051865163, 37493874419355288651, 39223256676265559115, 39799717428568982603, 46140785703906640971, 46717246456210064459, 48446628713120334923, 49023089465423758411]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (280, [(10, 11)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 11), (8, 11), (9, 11), (10, 11)]), (536, [(10, 11)]), (568, [(10, 11)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 11), (8, 11), (10, 11)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 11), (8, 11), (10, 11)]), (792, [(10, 11)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 11), (8, 11), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 23925519632761931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 23925519632761931) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 23925519632761931 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact EmberLeaf6x0.sound H peak he
  · exact EmberLeaf6x1.sound H peak he
  · exact EmberLeaf6x2.sound H peak he
  · exact EmberLeaf6x3.sound H peak he
  · exact EmberLeaf6x4.sound H peak he
  · exact EmberLeaf6x5.sound H peak he
  · exact EmberLeaf6x6.sound H peak he
  · exact EmberLeaf6x7.sound H peak he
  · exact EmberLeaf6x8.sound H peak he
  · exact EmberLeaf6x9.sound H peak he
  · exact EmberLeaf6x10.sound H peak he
  · exact EmberLeaf6x11.sound H peak he
  · exact EmberLeaf6x12.sound H peak he
  · exact EmberLeaf6x13.sound H peak he
  · exact EmberLeaf6x14.sound H peak he
  · exact EmberLeaf6x15.sound H peak he
  · exact EmberLeaf6x16.sound H peak he
  · exact EmberLeaf6x17.sound H peak he
  · exact EmberLeaf6x18.sound H peak he
  · exact EmberLeaf6x19.sound H peak he
  · exact EmberLeaf6x20.sound H peak he
  · exact EmberLeaf6x21.sound H peak he
  · exact EmberLeaf6x22.sound H peak he
  · exact EmberLeaf6x23.sound H peak he
  · exact EmberLeaf6x24.sound H peak he
  · exact EmberLeaf6x25.sound H peak he
  · exact EmberLeaf6x26.sound H peak he
  · exact EmberLeaf6x27.sound H peak he
  · exact EmberLeaf6x28.sound H peak he
  · exact EmberLeaf6x29.sound H peak he
  · exact EmberLeaf6x30.sound H peak he
  · exact EmberLeaf6x31.sound H peak he
  · exact EmberLeaf6x32.sound H peak he
  · exact EmberLeaf6x33.sound H peak he
  · exact EmberLeaf6x34.sound H peak he
  · exact EmberLeaf6x35.sound H peak he
  · exact EmberLeaf6x36.sound H peak he
  · exact EmberLeaf6x37.sound H peak he
  · exact EmberLeaf6x38.sound H peak he
  · exact EmberLeaf6x39.sound H peak he
  · exact EmberLeaf6x40.sound H peak he
  · exact EmberLeaf6x41.sound H peak he
  · exact EmberLeaf6x42.sound H peak he
  · exact EmberLeaf6x43.sound H peak he
  · exact EmberLeaf6x44.sound H peak he
  · exact EmberLeaf6x45.sound H peak he
  · exact EmberLeaf6x46.sound H peak he
  · exact EmberLeaf6x47.sound H peak he
  · exact EmberLeaf6x48.sound H peak he
  · exact EmberLeaf6x49.sound H peak he
  · exact EmberLeaf6x50.sound H peak he
  · exact EmberLeaf6x51.sound H peak he
end EmberRoot6
