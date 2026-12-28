import Masks13
/-! Cross-check all 8192 masks. -/
namespace Quick13
open Core13
set_option maxHeartbeats 250000000
set_option maxRecDepth 30000
theorem columns : (List.range 8192).all (fun j =>
    (List.finRange 13).all (fun i => (col i).testBit j == bit j i)) = true := by
  decide +kernel
theorem population : (List.range 8192).all (fun j => pop j == cnt j) = true := by
  decide +kernel
end Quick13
