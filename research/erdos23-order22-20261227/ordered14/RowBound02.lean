import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound02
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [27672370117999659083, 27672370118008113227, 27672372309502526539, 27672372325608653899]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound02
