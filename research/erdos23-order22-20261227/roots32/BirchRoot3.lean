import BirchBlock3x12
import BirchBlock3x17
import BirchBlock3x23
import BirchBlock3x28
import BirchBlock3x3
import BirchBlock3x34
import BirchBlock3x8
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchRoot3
def keys : List Nat := [23944342293906507, 312174718445618251, 600405094597329995, 1176865846900753483, 1465096223052465227, 1753326599204176971, 2329787351507600459, 3482708856114447435, 4635630360721294411, 4923860736873006155, 5212091113024717899, 5788551865328141387, 6076782241479853131, 6365012617631564875, 9247316379148682315, 9823777131452105803, 10400237883755529291, 10976698636058952779, 13859002397576070219, 14435463149879493707, 15011923902182917195, 15588384654486340683, 18470688416003458123, 18758918792155169867, 19623609920610305099, 19911840296762016843, 23082374434430846027, 23370604810582557771, 24235295939037693003, 24523526315189404747, 36917432489713009739, 37493893242016433227, 39223275498926703691, 46140804526567785547, 46717265278871209035]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (152, [(10, 11)]), (184, [(10, 11)]), (192, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (224, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (320, [(0, 6), (5, 11), (9, 11), (10, 11)]), (352, [(0, 6), (5, 11), (9, 11), (10, 11)]), (448, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (480, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (576, [(0, 6), (5, 11), (10, 11)]), (608, [(0, 6), (5, 11), (10, 11)]), (704, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (736, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1344, [(0, 6), (5, 11), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 23944342293906507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 23944342293906507) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 23944342293906507 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BirchLeaf3x0.sound H peak he
  · exact BirchLeaf3x1.sound H peak he
  · exact BirchLeaf3x2.sound H peak he
  · exact BirchLeaf3x3.sound H peak he
  · exact BirchLeaf3x4.sound H peak he
  · exact BirchLeaf3x5.sound H peak he
  · exact BirchLeaf3x6.sound H peak he
  · exact BirchLeaf3x7.sound H peak he
  · exact BirchLeaf3x8.sound H peak he
  · exact BirchLeaf3x9.sound H peak he
  · exact BirchLeaf3x10.sound H peak he
  · exact BirchLeaf3x11.sound H peak he
  · exact BirchLeaf3x12.sound H peak he
  · exact BirchLeaf3x13.sound H peak he
  · exact BirchLeaf3x14.sound H peak he
  · exact BirchLeaf3x15.sound H peak he
  · exact BirchLeaf3x16.sound H peak he
  · exact BirchLeaf3x17.sound H peak he
  · exact BirchLeaf3x18.sound H peak he
  · exact BirchLeaf3x19.sound H peak he
  · exact BirchLeaf3x20.sound H peak he
  · exact BirchLeaf3x21.sound H peak he
  · exact BirchLeaf3x22.sound H peak he
  · exact BirchLeaf3x23.sound H peak he
  · exact BirchLeaf3x24.sound H peak he
  · exact BirchLeaf3x25.sound H peak he
  · exact BirchLeaf3x26.sound H peak he
  · exact BirchLeaf3x27.sound H peak he
  · exact BirchLeaf3x28.sound H peak he
  · exact BirchLeaf3x29.sound H peak he
  · exact BirchLeaf3x30.sound H peak he
  · exact BirchLeaf3x31.sound H peak he
  · exact BirchLeaf3x32.sound H peak he
  · exact BirchLeaf3x33.sound H peak he
  · exact BirchLeaf3x34.sound H peak he
end BirchRoot3
