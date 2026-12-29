import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound01
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [27670679611351566411, 27671242286427080779, 27671242561304987723, 27672368461211829323]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound01
