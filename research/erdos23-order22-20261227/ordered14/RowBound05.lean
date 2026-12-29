import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound05
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [27674628506825819211, 27674628507362690123, 27674628508440660043, 27674628514883110987]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound05
