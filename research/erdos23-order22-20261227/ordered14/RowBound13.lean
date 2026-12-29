import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound13
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [46121368190604871755, 46121368190604937291, 46121368199131890763, 46121368199136085067]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound13
