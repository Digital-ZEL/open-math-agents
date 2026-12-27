import Formula3
import Shape3

namespace NumberCube
open Finset

/-- For order three the optimum depends precisely on whether zero
is among the prescribed sums. Entries can be negative. -/
theorem three_minimum (a : ℤ) : IsLeast (fixedSupport 3 a)
    (if -26 ≤ a ∧ a ≤ 0 then 14 else 15) := by
  have he : a+3*((3:ℕ):ℤ)^2-1 = a+26 := by norm_num; ring
  constructor
  · obtain ⟨C,hi,hr,hs⟩ := three_witness a
    exact ⟨C,hi,by rw [he]; exact hr,hs⟩
  · rintro _ ⟨C,hi,hr,rfl⟩
    split
    · exact Free.Three.three_lower C hi
    · next h =>
        apply three_nonzero C hi
        intro l hz
        have ht : (0:ℤ) ∈ Icc a (a+26) := by
          rw [he] at hr
          rw [← hr,← hz]
          exact mem_image_of_mem _ (mem_univ l)
        rw [mem_Icc] at ht
        omega

end NumberCube
