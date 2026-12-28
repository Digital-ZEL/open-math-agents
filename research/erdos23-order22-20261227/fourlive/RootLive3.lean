import LeafLive3x0
import LeafLive3x1
import LeafLive3x2
import LeafLive3x3
import LeafLive3x4
import LeafLive3x5
import LeafLive3x6
import LeafLive3x7
import LeafLive3x8
import LeafLive3x9
import LeafLive3x10
import LeafLive3x11
import LiveBranch
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace RootLive3
def moves : PivotRows.Table := [(48, [(10, 11)]), (304, [(10, 11)])]
theorem walked : LiveBranch.check 11 5096240184230987 [5096240184230987, 581556992487654475, 1158017744791077963, 9228468277039006795, 9804929029342430283, 10381389781645853771, 18451840313893782603, 36898584387603334219, 38051505892210181195, 46121956424458110027, 47274877929064957003, 55345328461312885835] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 5096240184230987) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := LiveBranch.step peak 11 5096240184230987 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact LeafLive3x0.sound H peak he
  · exact LeafLive3x1.sound H peak he
  · exact LeafLive3x2.sound H peak he
  · exact LeafLive3x3.sound H peak he
  · exact LeafLive3x4.sound H peak he
  · exact LeafLive3x5.sound H peak he
  · exact LeafLive3x6.sound H peak he
  · exact LeafLive3x7.sound H peak he
  · exact LeafLive3x8.sound H peak he
  · exact LeafLive3x9.sound H peak he
  · exact LeafLive3x10.sound H peak he
  · exact LeafLive3x11.sound H peak he
end RootLive3
