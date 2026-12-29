import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet06
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245890585288705099, 9245890585296929867, 9245890585825576011, 9245890603005314123]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet06
