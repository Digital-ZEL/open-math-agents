import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound00
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [23071945306379650123, 23071945306379651147, 27670397861496948811, 27670679611351565387]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound00
