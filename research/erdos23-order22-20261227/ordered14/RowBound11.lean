import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound11
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [46119125186885189707, 46121363921881302091, 46121364059320255563, 46121364334735033419]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound11
