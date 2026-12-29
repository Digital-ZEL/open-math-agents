import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet02
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9243638519723788363, 9243638528313721931, 9243638786011764811, 9243638786083063883]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet02
