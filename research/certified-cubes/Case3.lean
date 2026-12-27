import Packed
namespace NumberCube.Sparse

def data3 : Data where
  x := field 2 0xaa95500
  y := field 2 0xa5250a4
  z := field 2 0x4889496
  w := field 5 0x3020d64f6092130462
  partialSum := field 7 0x1d6edbb5159a4305868c0c14100
  axis := field 2 0x216061a16181a1
  u := field 2 0x2aa4a955502400
  v := field 2 0x2512809a46a540
  left := field 4 0xc2daaa099848677545023111040
  right := field 4 0xdddcba9b9c887b7655333621040
  index := field 5 0x6ad27b94718a78bb17041006cc5a5ad121

set_option maxHeartbeats 4000000 in
theorem verified3 : Exact (build (points 3 14 data3)) ∧
    support (build (points 3 14 data3)) = 14 := by
  exact certified 3 14 data3 5 (by decide +kernel) (by decide)

end NumberCube.Sparse
