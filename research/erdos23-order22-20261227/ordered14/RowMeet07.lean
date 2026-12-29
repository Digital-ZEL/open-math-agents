import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet07
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245890620185150539, 9245891136659785867, 9245891136667588683, 9245891136667650443]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet07
