import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound08
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [27674628540644726859, 27674628540645513291, 27674628540645640267, 27674628540648686667]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound08
