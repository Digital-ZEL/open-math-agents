import SweepCertificate
/-! Use the actual first witness and damage its proof in three ways. -/
namespace SweepControls
open PrefixSweep
def sample := SweepRows.rows13[0]'(by rw [SweepRows.ok13.1]; decide)
example : pass 8 27 2 sample = true := by decide +kernel
example : pass 8 27 2 { sample with tree := .tip } = false := by decide +kernel
example : pass 8 27 2 { sample with right := sample.left } = false := by decide +kernel
example : pass 8 27 2 { sample with v := 0 } = false := by decide +kernel
end SweepControls
