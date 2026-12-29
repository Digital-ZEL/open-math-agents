import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet11
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245894435190015051, 9245894435194083403, 9245894435202472011, 9245894435202597963]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet11
