import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet28
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9254901649481204811, 13837314270456448075, 23060686298655227979]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet28
