import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet19
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9250394186534913099, 9250394202632684619, 9250394736282502219, 9250394736290726987]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet19
