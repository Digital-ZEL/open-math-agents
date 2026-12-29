import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet01
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9241949944741431371, 9241949953331364939, 9242512886104922187, 9242512886176221259]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet01
