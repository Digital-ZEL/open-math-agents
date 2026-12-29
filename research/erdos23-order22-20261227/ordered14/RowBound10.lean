import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound10
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [46119112260043473995, 46119112534921380939, 46119114191709210699, 46119114191717664843]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound10
