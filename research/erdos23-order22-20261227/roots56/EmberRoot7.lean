import EmberBlock7x1
import EmberBlock7x12
import EmberBlock7x15
import EmberBlock7x18
import EmberBlock7x21
import EmberBlock7x24
import EmberBlock7x26
import EmberBlock7x28
import EmberBlock7x3
import EmberBlock7x31
import EmberBlock7x33
import EmberBlock7x36
import EmberBlock7x39
import EmberBlock7x42
import EmberBlock7x47
import EmberBlock7x5
import EmberBlock7x51
import EmberBlock7x7
import EmberBlock7x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberRoot7
def keys : List Nat := [19985139450807371, 308215515602519115, 596445891754230859, 884676267905942603, 1749367396361077835, 2037597772512789579, 2325828148664501323, 2614058524816213067, 2902288900967924811, 3190519277119636555, 4055210405574771787, 4631671157878195275, 5208131910181618763, 6361053414788465739, 6937514167091889227, 7513974919395312715, 8666896424002159691, 13855043194732971083, 14431503947036394571, 15584425451643241547, 16160886203946665035, 16737346956250088523, 17890268460856935499, 18466729213160358987, 18754959589312070731, 19043189965463782475, 19331420341615494219, 20196111470070629451, 20484341846222341195, 20772572222374052939, 21060802598525764683, 21349032974677476427, 21637263350829188171, 22501954479284323403, 23078415231587746891, 23654875983891170379, 24807797488498017355, 25384258240801440843, 25960718993104864331, 27113640497711711307, 32301787268442522699, 32878248020745946187, 34031169525352793163, 34607630277656216651, 35184091029959640139, 36337012534566487115, 36913473286869910603, 39219316296083604555, 41525159305297298507, 43831002314510992459, 50748531342152074315, 53054374351365768267]
def moves : PivotRows.Table := [(32, [(4, 5)]), (40, [(4, 5)]), (96, [(4, 5)]), (104, [(4, 5)]), (120, [(10, 11)]), (160, [(4, 5)]), (224, [(4, 5)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5)]), (480, [(4, 5)]), (544, [(4, 5)]), (552, [(4, 5)]), (608, [(4, 5)]), (616, [(4, 5)]), (632, [(10, 11)]), (672, [(4, 5)]), (736, [(4, 5)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (928, [(4, 5)]), (992, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)])]
theorem walked : BandStep.check 11 19985139450807371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 19985139450807371) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 19985139450807371 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact EmberLeaf7x0.sound H peak he
  · exact EmberLeaf7x1.sound H peak he
  · exact EmberLeaf7x2.sound H peak he
  · exact EmberLeaf7x3.sound H peak he
  · exact EmberLeaf7x4.sound H peak he
  · exact EmberLeaf7x5.sound H peak he
  · exact EmberLeaf7x6.sound H peak he
  · exact EmberLeaf7x7.sound H peak he
  · exact EmberLeaf7x8.sound H peak he
  · exact EmberLeaf7x9.sound H peak he
  · exact EmberLeaf7x10.sound H peak he
  · exact EmberLeaf7x11.sound H peak he
  · exact EmberLeaf7x12.sound H peak he
  · exact EmberLeaf7x13.sound H peak he
  · exact EmberLeaf7x14.sound H peak he
  · exact EmberLeaf7x15.sound H peak he
  · exact EmberLeaf7x16.sound H peak he
  · exact EmberLeaf7x17.sound H peak he
  · exact EmberLeaf7x18.sound H peak he
  · exact EmberLeaf7x19.sound H peak he
  · exact EmberLeaf7x20.sound H peak he
  · exact EmberLeaf7x21.sound H peak he
  · exact EmberLeaf7x22.sound H peak he
  · exact EmberLeaf7x23.sound H peak he
  · exact EmberLeaf7x24.sound H peak he
  · exact EmberLeaf7x25.sound H peak he
  · exact EmberLeaf7x26.sound H peak he
  · exact EmberLeaf7x27.sound H peak he
  · exact EmberLeaf7x28.sound H peak he
  · exact EmberLeaf7x29.sound H peak he
  · exact EmberLeaf7x30.sound H peak he
  · exact EmberLeaf7x31.sound H peak he
  · exact EmberLeaf7x32.sound H peak he
  · exact EmberLeaf7x33.sound H peak he
  · exact EmberLeaf7x34.sound H peak he
  · exact EmberLeaf7x35.sound H peak he
  · exact EmberLeaf7x36.sound H peak he
  · exact EmberLeaf7x37.sound H peak he
  · exact EmberLeaf7x38.sound H peak he
  · exact EmberLeaf7x39.sound H peak he
  · exact EmberLeaf7x40.sound H peak he
  · exact EmberLeaf7x41.sound H peak he
  · exact EmberLeaf7x42.sound H peak he
  · exact EmberLeaf7x43.sound H peak he
  · exact EmberLeaf7x44.sound H peak he
  · exact EmberLeaf7x45.sound H peak he
  · exact EmberLeaf7x46.sound H peak he
  · exact EmberLeaf7x47.sound H peak he
  · exact EmberLeaf7x48.sound H peak he
  · exact EmberLeaf7x49.sound H peak he
  · exact EmberLeaf7x50.sound H peak he
  · exact EmberLeaf7x51.sound H peak he
end EmberRoot7
