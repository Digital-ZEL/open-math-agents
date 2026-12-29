import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet09
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245892236237932619, 9245892238326700107, 9245892238327810123, 9245892259793143883]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet09
