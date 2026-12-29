import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound03
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [27672372325612848203, 27674621917813344331, 27674624109316211787, 27674624116836599883]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound03
