import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet15
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245894441695715723, 9245894441703639115, 9245894451296011339, 9245894475996268619]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet15
