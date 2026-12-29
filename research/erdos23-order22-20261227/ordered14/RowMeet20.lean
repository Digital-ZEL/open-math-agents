import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet20
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9250394736420783179, 9250398034817385547, 9250398034955666507, 9250398049849771083]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet20
