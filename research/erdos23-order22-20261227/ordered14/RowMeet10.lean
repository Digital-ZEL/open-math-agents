import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet10
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245892259801598027, 9245894433579402315, 9245894434116147275, 9245894434116273227]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet10
