import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound09
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [27674628540778742859, 46117141935206500427, 46117986360136632395, 46117986635014539339]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound09
