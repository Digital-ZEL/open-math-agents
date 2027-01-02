import Star64
namespace First64
open Audit64
set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
def row2 := (Codec64.parse [0, 0, 4, 1, 5, 1, 4, 1, 4, 5]).rows
def listed2 : List Raw64.Move := [⟨4,0,0,0,1⟩]
def paths2 : List (Path row2) := [⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩]
theorem ok2 : Quick64.row row2 listed2 paths2 = true := by decide
def row3 := (Codec64.parse [0, 1, 0, 4, 5, 1, 4, 6, 131, 1, 4]).rows
def listed3 : List Raw64.Move := [⟨3,0,0,0,1⟩]
def paths3 : List (Path row3) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩]
theorem ok3 : Quick64.row row3 listed3 paths3 = true := by decide
def row4 := (Codec64.parse [0, 1, 1, 1, 1, 4, 1, 4, 134, 1, 4, 134, 135, 0, 5, 6, 7]).rows
def listed4 : List Raw64.Move := [⟨2,24,2,0,0⟩,⟨2,40,2,0,0⟩,⟨2,72,2,0,0⟩,⟨1,20,0,0,0⟩,⟨1,24,0,0,0⟩,⟨1,36,0,0,0⟩,⟨1,40,0,0,0⟩,⟨1,68,0,0,0⟩,⟨1,72,0,0,0⟩,⟨3,16,6,0,1⟩,⟨3,32,6,0,1⟩,⟨3,64,6,0,1⟩,⟨2,8,2,0,1⟩,⟨2,16,2,0,1⟩,⟨2,32,2,0,1⟩,⟨2,64,2,0,1⟩,⟨1,4,0,0,1⟩,⟨1,8,0,0,1⟩,⟨1,16,0,0,1⟩,⟨1,32,0,0,1⟩,⟨1,64,0,0,1⟩,⟨6,0,126,0,2⟩,⟨5,0,126,0,2⟩,⟨4,0,126,0,2⟩,⟨3,0,126,0,2⟩,⟨2,0,126,0,2⟩,⟨1,0,126,0,2⟩,⟨8,72,126,1,1⟩,⟨8,40,126,1,1⟩,⟨8,24,126,1,1⟩,⟨8,68,126,1,1⟩,⟨8,36,126,1,1⟩,⟨8,20,126,1,1⟩,⟨8,66,126,1,1⟩,⟨8,34,126,1,1⟩,⟨8,18,126,1,1⟩]
def paths4 : List (Path row4) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩]
theorem ok4 : Quick64.row row4 listed4 paths4 = true := by decide
def row5 := (Codec64.parse [1, 0, 4, 1, 1, 1, 5, 130, 1, 5, 130, 134, 0, 4, 6, 7]).rows
def listed5 : List Raw64.Move := [⟨0,4,0,0,0⟩,⟨0,8,0,0,0⟩,⟨0,0,0,0,1⟩]
def paths5 : List (Path row5) := []
theorem ok5 : Quick64.row row5 listed5 paths5 = true := by decide
def row6 := (Codec64.parse [1, 1, 0, 4, 5, 1, 1, 133, 0, 6, 7, 8]).rows
def listed6 : List Raw64.Move := [⟨0,2,0,0,1⟩,⟨6,18,27,1,1⟩,⟨6,10,27,1,1⟩,⟨6,17,27,1,1⟩,⟨6,9,27,1,1⟩,⟨4,0,27,0,2⟩,⟨3,0,27,0,2⟩,⟨1,0,27,0,2⟩,⟨0,0,27,0,2⟩,⟨6,16,27,1,2⟩,⟨6,8,27,1,2⟩,⟨6,2,27,1,2⟩,⟨6,1,27,1,2⟩,⟨6,0,27,1,3⟩]
def paths6 : List (Path row6) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩]
theorem ok6 : Quick64.row row6 listed6 paths6 = true := by decide
theorem verified : Quick64.row [] [Root64.rootMove] [] = true ∧
    Quick64.row Star64.row1 Star64.listed1 Star64.paths1 = true ∧
    Quick64.row row2 listed2 paths2 = true ∧
    Quick64.row row3 listed3 paths3 = true ∧
    Quick64.row row4 listed4 paths4 = true ∧
    Quick64.row row5 listed5 paths5 = true ∧
    Quick64.row row6 listed6 paths6 = true :=
  ⟨Root64.verified.1,Star64.verified.1,ok2,ok3,ok4,ok5,ok6⟩
end First64
