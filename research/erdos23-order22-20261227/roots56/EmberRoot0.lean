import EmberBlock0x10
import EmberBlock0x14
import EmberBlock0x18
import EmberBlock0x2
import EmberBlock0x24
import EmberBlock0x27
import EmberBlock0x32
import EmberBlock0x38
import EmberBlock0x44
import EmberBlock0x5
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberRoot0
def keys : List Nat := [23943249257759819, 312173625409471563, 600404001561183307, 1176864753864606795, 1465095130016318539, 1753325506168030283, 2329786258471453771, 2906247010774877259, 3482707763078300747, 4059168515381724235, 4635629267685147723, 4923859643836859467, 5788550772291994699, 6076781148443706443, 6941472276898841675, 8094393781505688651, 9247315286112535627, 9535545662264247371, 9823776038415959115, 11553158295326229579, 12129619047629653067, 13859001304539923531, 14147231680691635275, 18470687322967311435, 18758917699119023179, 19047148075270734923, 19623608827574158411, 19911839203725870155, 20200069579877581899, 20776530332181005387, 21352991084484428875, 21929451836787852363, 22505912589091275851, 23082373341394699339, 23370603717546411083, 24235294846001546315, 24523525222153258059, 36917431396676863051, 37493892148980286539, 39223274405890557003, 39799735158193980491, 46140803433531638859, 46717264185835062347, 48446646442745332811, 49023107195048756299]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (280, [(10, 11)]), (448, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)]), (536, [(10, 11)]), (568, [(10, 11)]), (704, [(0, 7), (1, 2), (3, 4), (4, 11), (5, 10), (6, 7), (8, 9), (9, 11)]), (736, [(0, 7), (1, 2), (3, 4), (4, 11), (5, 10), (6, 7), (8, 9), (9, 11)])]
theorem walked : BandStep.check 11 23943249257759819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 23943249257759819) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 23943249257759819 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact EmberLeaf0x0.sound H peak he
  · exact EmberLeaf0x1.sound H peak he
  · exact EmberLeaf0x2.sound H peak he
  · exact EmberLeaf0x3.sound H peak he
  · exact EmberLeaf0x4.sound H peak he
  · exact EmberLeaf0x5.sound H peak he
  · exact EmberLeaf0x6.sound H peak he
  · exact EmberLeaf0x7.sound H peak he
  · exact EmberLeaf0x8.sound H peak he
  · exact EmberLeaf0x9.sound H peak he
  · exact EmberLeaf0x10.sound H peak he
  · exact EmberLeaf0x11.sound H peak he
  · exact EmberLeaf0x12.sound H peak he
  · exact EmberLeaf0x13.sound H peak he
  · exact EmberLeaf0x14.sound H peak he
  · exact EmberLeaf0x15.sound H peak he
  · exact EmberLeaf0x16.sound H peak he
  · exact EmberLeaf0x17.sound H peak he
  · exact EmberLeaf0x18.sound H peak he
  · exact EmberLeaf0x19.sound H peak he
  · exact EmberLeaf0x20.sound H peak he
  · exact EmberLeaf0x21.sound H peak he
  · exact EmberLeaf0x22.sound H peak he
  · exact EmberLeaf0x23.sound H peak he
  · exact EmberLeaf0x24.sound H peak he
  · exact EmberLeaf0x25.sound H peak he
  · exact EmberLeaf0x26.sound H peak he
  · exact EmberLeaf0x27.sound H peak he
  · exact EmberLeaf0x28.sound H peak he
  · exact EmberLeaf0x29.sound H peak he
  · exact EmberLeaf0x30.sound H peak he
  · exact EmberLeaf0x31.sound H peak he
  · exact EmberLeaf0x32.sound H peak he
  · exact EmberLeaf0x33.sound H peak he
  · exact EmberLeaf0x34.sound H peak he
  · exact EmberLeaf0x35.sound H peak he
  · exact EmberLeaf0x36.sound H peak he
  · exact EmberLeaf0x37.sound H peak he
  · exact EmberLeaf0x38.sound H peak he
  · exact EmberLeaf0x39.sound H peak he
  · exact EmberLeaf0x40.sound H peak he
  · exact EmberLeaf0x41.sound H peak he
  · exact EmberLeaf0x42.sound H peak he
  · exact EmberLeaf0x43.sound H peak he
  · exact EmberLeaf0x44.sound H peak he
end EmberRoot0
