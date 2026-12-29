import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet26
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9250675385551620171, 9251519810481752139, 9251520085359659083, 9252645985266500683]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet26
