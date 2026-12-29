import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet12
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245894435261188171, 9245894435328296011, 9245894437349955659, 9245894437350081611]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet12
