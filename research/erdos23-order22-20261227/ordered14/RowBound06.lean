import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound06
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [27674628514941831243, 27674628514941896779, 27674628523531765835, 27674628523531831371]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound06
