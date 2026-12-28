import LeafLive0x0
import LeafLive0x1
import LeafLive0x2
import LeafLive0x3
import LiveBranch
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace RootLive0
def moves : PivotRows.Table := [(48, [(10, 11)]), (512, [(0, 7), (4, 9), (5, 10), (6, 8)]), (1024, [(0, 7), (4, 9), (5, 10), (6, 8)]), (1536, [(0, 7), (4, 9), (5, 10), (6, 8)])]
theorem walked : LiveBranch.check 11 14103439438971979 [14103439438971979, 590564191742395467, 1167024944045818955, 38060513091464922187] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 14103439438971979) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := LiveBranch.step peak 11 14103439438971979 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl
  · exact LeafLive0x0.sound H peak he
  · exact LeafLive0x1.sound H peak he
  · exact LeafLive0x2.sound H peak he
  · exact LeafLive0x3.sound H peak he
end RootLive0
