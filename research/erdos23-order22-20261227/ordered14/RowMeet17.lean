import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet17
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9245896634217334859, 9245896636373272651, 9245912026302186571, 9248142110224352331]
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowMeet17
