import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound04
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [27674624116845054027, 27674624125422339147, 27674624125426533451, 27674624125486237771]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound04
