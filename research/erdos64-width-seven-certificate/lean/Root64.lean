import Quick64
namespace Root64
def rootMove : Raw64.Move := ⟨0,0,0,1,3⟩
set_option maxRecDepth 16384
set_option maxHeartbeats 2000000
theorem verified : Quick64.row [] [rootMove] [] = true ∧ Quick64.row [] [] [] = false := by decide
end Root64
