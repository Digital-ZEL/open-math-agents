import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet27
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9252647642054330443, 9252647642062784587, 9254901640891271243, 9254901649477010507]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet27
