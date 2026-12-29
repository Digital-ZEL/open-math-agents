import EmberBlock5x10
import EmberBlock5x12
import EmberBlock5x17
import EmberBlock5x19
import EmberBlock5x2
import EmberBlock5x21
import EmberBlock5x24
import EmberBlock5x26
import EmberBlock5x28
import EmberBlock5x33
import EmberBlock5x37
import EmberBlock5x4
import EmberBlock5x40
import EmberBlock5x6
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberRoot5
def keys : List Nat := [18859241691448395, 307089617843160139, 883550370146583627, 1171780746298295371, 1460011122450007115, 3477623755511989323, 3765854131663701067, 4630545260118836299, 5783466764725683275, 8089309773939377227, 9530461654697935947, 10683383159304782923, 12989226168518476875, 13853917296973612107, 15006838801580459083, 17312681810794153035, 18465603315401000011, 18753833691552711755, 19330294443856135243, 19618524820007846987, 19906755196159558731, 21924367829221540939, 22212598205373252683, 23077289333828387915, 24230210838435234891, 26536053847648928843, 27977205728407487563, 29130127233014334539, 31435970242228028491, 32300661370683163723, 33453582875290010699, 35759425884503704651, 36912347389110551627, 38065268893717398603, 40371111902931092555, 41524033407537939531, 42676954912144786507, 44982797921358480459, 50747405444392715339, 51900326948999562315, 54206169958213256267]
def moves : PivotRows.Table := [(16, [(3, 4), (7, 8)]), (48, [(3, 4), (7, 8)]), (56, [(10, 11)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(10, 11)]), (112, [(3, 4), (7, 8)]), (120, [(10, 11)]), (144, [(3, 4), (7, 8)]), (176, [(3, 4), (7, 8)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 8)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(5, 6)]), (328, [(5, 6)]), (352, [(3, 4), (7, 8)]), (448, [(5, 6)]), (528, [(3, 4), (7, 8)]), (560, [(3, 4), (7, 8)]), (568, [(10, 11)]), (576, [(5, 6)]), (584, [(5, 6)]), (592, [(5, 6)]), (600, [(10, 11)]), (624, [(3, 4), (7, 8)]), (632, [(10, 11)]), (656, [(3, 4), (7, 8)]), (688, [(3, 4), (7, 8)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(5, 6)]), (840, [(5, 6)]), (864, [(3, 4), (7, 8)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(5, 6)]), (1376, [(3, 4), (7, 8)]), (1472, [(5, 6)])]
theorem walked : BandStep.check 11 18859241691448395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 18859241691448395) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 18859241691448395 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact EmberLeaf5x0.sound H peak he
  · exact EmberLeaf5x1.sound H peak he
  · exact EmberLeaf5x2.sound H peak he
  · exact EmberLeaf5x3.sound H peak he
  · exact EmberLeaf5x4.sound H peak he
  · exact EmberLeaf5x5.sound H peak he
  · exact EmberLeaf5x6.sound H peak he
  · exact EmberLeaf5x7.sound H peak he
  · exact EmberLeaf5x8.sound H peak he
  · exact EmberLeaf5x9.sound H peak he
  · exact EmberLeaf5x10.sound H peak he
  · exact EmberLeaf5x11.sound H peak he
  · exact EmberLeaf5x12.sound H peak he
  · exact EmberLeaf5x13.sound H peak he
  · exact EmberLeaf5x14.sound H peak he
  · exact EmberLeaf5x15.sound H peak he
  · exact EmberLeaf5x16.sound H peak he
  · exact EmberLeaf5x17.sound H peak he
  · exact EmberLeaf5x18.sound H peak he
  · exact EmberLeaf5x19.sound H peak he
  · exact EmberLeaf5x20.sound H peak he
  · exact EmberLeaf5x21.sound H peak he
  · exact EmberLeaf5x22.sound H peak he
  · exact EmberLeaf5x23.sound H peak he
  · exact EmberLeaf5x24.sound H peak he
  · exact EmberLeaf5x25.sound H peak he
  · exact EmberLeaf5x26.sound H peak he
  · exact EmberLeaf5x27.sound H peak he
  · exact EmberLeaf5x28.sound H peak he
  · exact EmberLeaf5x29.sound H peak he
  · exact EmberLeaf5x30.sound H peak he
  · exact EmberLeaf5x31.sound H peak he
  · exact EmberLeaf5x32.sound H peak he
  · exact EmberLeaf5x33.sound H peak he
  · exact EmberLeaf5x34.sound H peak he
  · exact EmberLeaf5x35.sound H peak he
  · exact EmberLeaf5x36.sound H peak he
  · exact EmberLeaf5x37.sound H peak he
  · exact EmberLeaf5x38.sound H peak he
  · exact EmberLeaf5x39.sound H peak he
  · exact EmberLeaf5x40.sound H peak he
end EmberRoot5
