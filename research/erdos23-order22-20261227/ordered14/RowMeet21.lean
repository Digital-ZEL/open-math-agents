import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet21
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9250398049862353995, 9250398049988052043, 9250398050923381835, 9250398084209378379]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet21
