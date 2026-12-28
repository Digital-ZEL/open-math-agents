import Masks14
/-! Cross-check all 16384 masks. -/
namespace Quick14
open Core14
set_option maxHeartbeats 250000000
set_option maxRecDepth 30000
theorem columns : (List.range 16384).all (fun j =>
    (List.finRange 14).all (fun i => (col i).testBit j == bit j i)) = true := by
  decide +kernel
theorem population : (List.range 16384).all (fun j => pop j == cnt j) = true := by
  decide +kernel
end Quick14
