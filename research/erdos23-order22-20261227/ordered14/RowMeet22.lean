import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet22
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9250398084213572683, 9250402431261508683, 9250402432863896651, 9250402432872121419]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet22
