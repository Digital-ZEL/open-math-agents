import FrontPiece0
import FrontPiece8
import FrontPiece1032
import FrontPiece4
/-! The four classes exhaust every natural code, including codes outside the image. -/
namespace Front14B050
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 140875468440651 := by
  apply SplitRows.combine 0 rfl 11 (by decide)
  intro x
  by_cases a : x = 4
  · exact ⟨_,FrontPiece4.valid,by simp [FrontPiece4.pick,a]⟩
  by_cases b : x = 8
  · exact ⟨_,FrontPiece8.valid,by simp [FrontPiece8.pick,b]⟩
  by_cases c : x = 1032
  · exact ⟨_,FrontPiece1032.valid,by simp [FrontPiece1032.pick,c]⟩
  exact ⟨_,FrontPiece0.valid,by simp [FrontPiece0.pick,a,b,c]⟩
def roots : List Nat := [140875468440651]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl
  · exact e0
end Front14B050
