import KeyGroups
/-! One valid group, then duplicate, parent mismatch, empty and high-bit controls. -/
open KeyGroups
def sample : Nat := 23944350916871243
example : fits (sample,[sample,151115751396179563709515]) = true := by decide +kernel
example : fits (sample,[sample,sample]) = false := by decide +kernel
example : fits (sample+1,[sample]) = false := by decide +kernel
example : fits (sample,[]) = false := by decide +kernel
example : fits (sample,[sample+2^78]) = false := by decide +kernel
example : ¬ (([(sample,[sample]),(sample,[151115751396179563709515])] : List Group).map Prod.fst).Nodup := by decide +kernel
