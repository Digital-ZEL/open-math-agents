import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet24
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9250402465076151371, 9250402465084376139, 9250402465088734283, 9250402465206174795]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet24
