import BandLeaf0x0
import BandLeaf0x1
/-! An in-range missing leaf or permutation must still fail the new check. -/
set_option maxHeartbeats 900000000
example : BandStep.check 12 13822512052241483 (BandLeaf0x0.rows.tail.map Prod.fst)
    BandLeaf0x0.moves = false := by decide +kernel
example : BandStep.check 12 302052888203953227 (BandLeaf0x1.rows.map Prod.fst)
    BandLeaf0x1.moves.tail = false := by decide +kernel
