import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound07
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [27674628523598873675, 27674628523599857739, 27674628540644530251, 27674628540644656203]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound07
