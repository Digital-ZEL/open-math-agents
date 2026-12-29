import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet00
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9241668194886813771, 9241676981852996683, 9241949935622980683, 9241949936151500875]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet00
