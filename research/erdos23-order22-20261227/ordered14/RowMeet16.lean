import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet16
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245894484582007883, 9245894484586202187, 9245894708457178187, 9245896633143593035]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet16
