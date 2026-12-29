import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet18
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9250393772607439947, 9250393910046393419, 9250394184924300363, 9250394186526688331]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet18
