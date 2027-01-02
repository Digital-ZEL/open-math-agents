import Root64
namespace Star64
open Audit64
def row1 := (Codec64.parse [1, 1, 1, 0, 4, 5, 6]).rows
def listed1 : List Raw64.Move := [⟨1,4,1,0,1⟩,⟨0,2,0,0,1⟩,⟨0,4,0,0,1⟩,⟨2,0,7,0,2⟩,⟨1,0,7,0,2⟩,⟨0,0,7,0,2⟩,⟨4,4,7,1,2⟩,⟨4,2,7,1,2⟩,⟨4,1,7,1,2⟩,⟨4,0,7,1,3⟩]
def paths1 : List (Path row1) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩]⟩,⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩]⟩]
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000
theorem verified : Quick64.row row1 listed1 paths1 = true ∧
    Quick64.row row1 listed1 [] = false := by decide
end Star64
