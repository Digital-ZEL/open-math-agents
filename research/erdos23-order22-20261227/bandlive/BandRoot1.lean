import BandLeaf1x0
import BandLeaf1x1
import BandLeaf1x2
import BandLeaf1x3
import BandLeaf1x4
import BandLeaf1x5
import BandLeaf1x6
import BandLeaf1x7
import BandLeaf1x8
import BandLeaf1x9
import BandLeaf1x10
import BandLeaf1x11
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace BandRoot1
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (384, [(0, 7), (6, 11), (9, 11), (10, 11)]), (448, [(0, 7), (6, 11), (9, 11), (10, 11)]), (608, [(10, 11)]), (640, [(0, 7), (6, 11), (10, 11)]), (704, [(0, 7), (6, 11), (10, 11)]), (768, [(7, 8)]), (832, [(7, 8)]), (896, [(0, 7), (6, 11), (9, 11), (10, 11)]), (960, [(0, 7), (6, 11), (9, 11), (10, 11)]), (1280, [(7, 8)]), (1408, [(0, 7), (6, 11), (9, 11), (10, 11)]), (1664, [(0, 7), (6, 11), (10, 11)]), (1792, [(7, 8)]), (1920, [(0, 7), (6, 11), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 3379778077885515 [3379778077885515, 1156301282684732491, 2309222787291579467, 3462144291898426443, 4615065796505273419, 6920908805718967371, 18450123851787437131, 19603045356394284107, 20755966861001131083, 36896867925496988747, 41508553943924376651, 55343611999206540363] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 3379778077885515) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 3379778077885515 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BandLeaf1x0.sound H peak he
  · exact BandLeaf1x1.sound H peak he
  · exact BandLeaf1x2.sound H peak he
  · exact BandLeaf1x3.sound H peak he
  · exact BandLeaf1x4.sound H peak he
  · exact BandLeaf1x5.sound H peak he
  · exact BandLeaf1x6.sound H peak he
  · exact BandLeaf1x7.sound H peak he
  · exact BandLeaf1x8.sound H peak he
  · exact BandLeaf1x9.sound H peak he
  · exact BandLeaf1x10.sound H peak he
  · exact BandLeaf1x11.sound H peak he
end BandRoot1
