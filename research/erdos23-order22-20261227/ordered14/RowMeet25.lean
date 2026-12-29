import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet25
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9250402706131027019, 9250406829299663947, 9250406829836534859, 9250406830914470987]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet25
