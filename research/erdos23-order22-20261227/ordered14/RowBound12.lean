import OrderedBound
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowBound12
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [46121364885568817227, 46121365985080445003, 46121365991522895947, 46121368190546151499]
theorem checked : masks.all (fun m => OrderedBound.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end RowBound12
