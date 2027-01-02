import AfterSeven
open Bundle64 Joined64 Remaining64
set_option maxRecDepth 32768
set_option maxHeartbeats 8000000
def emptyEvidence : Evidence := fun _ => ⟨[],[]⟩
example : ready key6_0 keys7 := row6_0
example : test key6_0 [] cert6_0 = false := by decide +kernel
example : test key6_0 keys7 (cert6_0.map fun p => (p.1,{ p.2 with inv := [] })) = false := by decide +kernel
example : check [(keys7,emptyEvidence)] = false := by decide +kernel
example : activeKey [] = false := by decide +kernel
example : check [] = true := by decide +kernel
