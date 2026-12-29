import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet14
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245894441645508747, 9245894441661896779, 9245894441695316363, 9245894441695453579]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet14
