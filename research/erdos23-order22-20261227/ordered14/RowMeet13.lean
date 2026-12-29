import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet13
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245894437350152267, 9245894441636534347, 9245894441644922955, 9245894441645119563]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet13
