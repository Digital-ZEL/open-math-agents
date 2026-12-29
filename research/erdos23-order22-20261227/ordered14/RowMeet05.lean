import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet05
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9243640477159327819, 9243649231376418891, 9243649232450160715, 9245890310410798155]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet05
