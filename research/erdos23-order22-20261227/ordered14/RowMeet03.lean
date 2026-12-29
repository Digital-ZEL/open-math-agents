import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet03
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9243638803191628875, 9243640435350505547, 9243640436357142603, 9243640436424247371]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet03
