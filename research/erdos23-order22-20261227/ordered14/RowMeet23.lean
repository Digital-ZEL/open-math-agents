import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet23
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9250402447896282187, 9250402447908865099, 9250402448034563147, 9250402448969892939]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet23
