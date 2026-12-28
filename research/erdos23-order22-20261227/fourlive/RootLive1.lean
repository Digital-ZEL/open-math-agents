import LeafLive1x0
import LeafLive1x1
import LeafLive1x2
import LeafLive1x3
import LeafLive1x4
import LeafLive1x5
import LeafLive1x6
import LeafLive1x7
import LeafLive1x8
import LeafLive1x9
import LeafLive1x10
import LeafLive1x11
import LeafLive1x12
import LeafLive1x13
import LeafLive1x14
import LeafLive1x15
import LiveBranch
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace RootLive1
def moves : PivotRows.Table := []
theorem walked : LiveBranch.check 11 7060549389203531 [7060549389203531, 583521301692627019, 1159982053996050507, 1736442806299473995, 9230432586243979339, 9806893338547402827, 10383354090850826315, 10959814843154249803, 36900548696808306763, 37477009449111730251, 38053470201415153739, 38629930953718577227, 46123920733663082571, 46700381485966506059, 47276842238269929547, 47853302990573353035] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 7060549389203531) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := LiveBranch.step peak 11 7060549389203531 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact LeafLive1x0.sound H peak he
  · exact LeafLive1x1.sound H peak he
  · exact LeafLive1x2.sound H peak he
  · exact LeafLive1x3.sound H peak he
  · exact LeafLive1x4.sound H peak he
  · exact LeafLive1x5.sound H peak he
  · exact LeafLive1x6.sound H peak he
  · exact LeafLive1x7.sound H peak he
  · exact LeafLive1x8.sound H peak he
  · exact LeafLive1x9.sound H peak he
  · exact LeafLive1x10.sound H peak he
  · exact LeafLive1x11.sound H peak he
  · exact LeafLive1x12.sound H peak he
  · exact LeafLive1x13.sound H peak he
  · exact LeafLive1x14.sound H peak he
  · exact LeafLive1x15.sound H peak he
end RootLive1
