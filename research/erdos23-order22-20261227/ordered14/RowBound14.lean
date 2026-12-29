import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound14
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [46121368199195789387, 46121368199261914187]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound14
