import AfterEight
open Bundle64 Joined64 Remaining64
set_option maxRecDepth 32768
set_option maxHeartbeats 8000000
def emptyEvidence : Evidence := fun _ => ⟨[],[]⟩
example : ready key7_0 keys8 := row7_0
example : test key7_0 [] cert7_0 = false := by decide +kernel
example : test key7_0 keys8 (cert7_0.map fun p => (p.1,{ p.2 with inv := [] })) = false := by decide +kernel
example : check [(keys8,emptyEvidence)] = false := by decide +kernel
example : activeKey [] = false := by decide +kernel
example : check [] = true := by decide +kernel
